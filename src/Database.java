import java.io.FileInputStream;
import java.sql.*;
import java.time.LocalDate;
import java.util.*;
import javax.swing.table.DefaultTableModel;

public class Database {
    private static final Properties config = new Properties();

    static {
        try (FileInputStream file = new FileInputStream("db.properties")) {
            config.load(file);
        } catch (java.io.FileNotFoundException e) {
            // the lab connection works without a properties file
        } catch (java.io.IOException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private static String setting(String key, String env, String fallback) {
        String value = config.getProperty(key, System.getenv(env));
        return value == null || value.isEmpty() ? fallback : value;
    }

    public static Connection getConnection() throws Exception {
        DriverManager.setLoginTimeout(8);
        if (config.isEmpty() && System.getenv("PGHOST") == null
                && System.getenv("PGDATABASE") == null && System.getenv("PGUSER") == null
                && System.getenv("PGPASSWORD") == null
                && System.getenv("USER") != null && System.getenv("PGPORT") != null) {
            // use the connection method from the original project on the lab machine
            return javaJDBC.getConnection();
        }
        String user = setting("user", "PGUSER", setting("unused", "USER", System.getProperty("user.name")));
        String host = setting("host", "PGHOST", "localhost");
        String port = setting("port", "PGPORT", "5432");
        String database = setting("database", "PGDATABASE", user + "_phase2_DB");
        Properties options = new Properties();
        options.setProperty("user", user);
        options.setProperty("password", setting("password", "PGPASSWORD", ""));
        options.setProperty("connectTimeout", "8");
        options.setProperty("socketTimeout", "30");
        return DriverManager.getConnection("jdbc:postgresql://" + host + ":" + port + "/" + database, options);
    }

    public static PreparedStatement prepare(Connection conn, String sql, Object... values) throws SQLException {
        PreparedStatement statement = conn.prepareStatement(sql);
        statement.setQueryTimeout(25);
        for (int i = 0; i < values.length; i++) statement.setObject(i + 1, values[i]);
        return statement;
    }

    public static DefaultTableModel query(String sql, Object... values) throws Exception {
        try (Connection conn = getConnection(); PreparedStatement statement = prepare(conn, sql, values);
                ResultSet result = statement.executeQuery()) {
            ResultSetMetaData data = result.getMetaData();
            DefaultTableModel model = new DefaultTableModel() {
                public boolean isCellEditable(int row, int column) { return false; }
            };
            for (int i = 1; i <= data.getColumnCount(); i++) model.addColumn(data.getColumnLabel(i));
            while (result.next()) {
                Object[] row = new Object[data.getColumnCount()];
                for (int i = 0; i < row.length; i++) row[i] = result.getObject(i + 1);
                model.addRow(row);
            }
            return model;
        }
    }

    public static int execute(Connection conn, String sql, Object... values) throws SQLException {
        try (PreparedStatement statement = prepare(conn, sql, values)) {
            return statement.executeUpdate();
        }
    }

    public static class Field {
        final String column, label, type, lookup;
        final boolean required;
        final int length;
        Field(String column, String label, String type, boolean required, int length, String lookup) {
            this.column = column; this.label = label; this.type = type;
            this.required = required; this.length = length; this.lookup = lookup;
        }
    }

    private static Field text(String column, String label, boolean required, int length) {
        return new Field(column, label, "text", required, length, null);
    }
    private static Field id(String column, String label, boolean required, String lookup) {
        return new Field(column, label, "id", required, 0, lookup);
    }
    private static Field number(String column, String label, String type) {
        return new Field(column, label, type, true, 0, null);
    }

    public static class Entity {
        final String table, label, display;
        final Field[] fields;
        Entity(String table, String label, String display, Field... fields) {
            this.table = table; this.label = label; this.display = display; this.fields = fields;
        }
        public String toString() { return label; }
    }

    public static final Entity[] ENTITIES = {
        new Entity("Food", "Foods", "Name", id("FoodID", "Food ID", true, null),
            text("Name", "Name", true, 100), text("Description", "Description", false, 250),
            id("PreparationID", "Preparation", true, "PreparationMethod")),
        new Entity("NutritionMeasurement", "Measurements", "SourceRecordReference",
            id("MeasurementID", "Measurement ID", true, null), number("ValuePer100g", "Value per 100 g", "nonnegative"),
            text("SourceRecordReference", "Source record reference", true, 150),
            id("FoodID", "Food", true, "Food"), id("NutrientID", "Nutrient", true, "NUTRIENT"),
            id("SourceID", "Source", true, "DataSource")),
        new Entity("ServingSize", "Serving sizes", "PortionLabel", id("ServingID", "Serving ID", true, null),
            text("PortionLabel", "Portion label", true, 100), number("GramWeight", "Weight in grams", "positive"),
            text("SourceRecordReference", "Source record reference", true, 150),
            id("FoodID", "Food", true, "Food"), id("SourceID", "Source", true, "DataSource")),
        new Entity("FoodCategory", "Categories", "Name", id("CategoryID", "Category ID", true, null),
            text("Name", "Name", true, 80), text("Description", "Description", false, 250),
            id("ParentCategoryID", "Parent category", false, "FoodCategory")),
        new Entity("PreparationMethod", "Preparation methods", "Method", id("PreparationID", "Preparation ID", true, null),
            text("Method", "Method", true, 40)),
        new Entity("NUTRIENT", "Nutrients", "Name", id("NutrientID", "Nutrient ID", true, null),
            text("Name", "Name", true, 40), new Field("Unit", "Unit", "unit", true, 10, null)),
        new Entity("DataSource", "Data sources", "Title", id("SourceID", "Source ID", true, null),
            text("Title", "Title", true, 150), text("Publisher", "Publisher", true, 100),
            text("Citation", "Citation", true, 500), number("AccessDate", "Access date (yyyy-mm-dd)", "date"))
    };

    public static Entity entity(String table) {
        for (Entity entity : ENTITIES) if (entity.table.equals(table)) return entity;
        throw new IllegalArgumentException("Unknown table.");
    }

    public static Object parse(Field field, String input) {
        String value = input == null ? "" : input.trim();
        if (value.isEmpty()) {
            if (field.required) throw new IllegalArgumentException(field.label + " is required.");
            return null;
        }
        try {
            switch (field.type) {
                case "id":
                    int id = Integer.parseInt(value);
                    if (id <= 0) throw new NumberFormatException();
                    return id;
                case "positive": case "nonnegative":
                    float number = Float.parseFloat(value);
                    if (!Float.isFinite(number) || number < 0 || (field.type.equals("positive") && number == 0))
                        throw new NumberFormatException();
                    return number;
                case "date": return java.sql.Date.valueOf(LocalDate.parse(value));
                case "unit":
                    if (!Arrays.asList("g", "mg", "kcal").contains(value))
                        throw new IllegalArgumentException("Unit must be g, mg, or kcal.");
                    return value;
                default:
                    if (value.length() > field.length)
                        throw new IllegalArgumentException(field.label + " must be at most " + field.length + " characters.");
                    return value;
            }
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException(field.label + (field.type.equals("id")
                ? " must be a positive whole number." : field.type.equals("positive")
                ? " must be a finite number greater than zero." : " must be a finite number of zero or more."));
        } catch (java.time.format.DateTimeParseException e) {
            throw new IllegalArgumentException("Enter a valid date as yyyy-mm-dd.");
        }
    }

    public static void save(Entity entity, String[] inputs, boolean updating, List<Integer> categories) throws Exception {
        entity = entity(entity.table);
        Object[] values = new Object[entity.fields.length];
        for (int i = 0; i < values.length; i++) values[i] = parse(entity.fields[i], inputs[i]);
        if (entity.table.equals("Food") && (categories == null || categories.isEmpty()))
            throw new IllegalArgumentException("Choose at least one category for the food.");
        try (Connection conn = getConnection()) {
            conn.setAutoCommit(false);
            try {
                if (entity.table.equals("NUTRIENT")) {
                    for (int i = 0; i < Catalog.MACROS.length; i++) {
                        if (Catalog.MACROS[i].equals(values[1]) && !Catalog.UNITS[i].equals(values[2]))
                            throw new IllegalArgumentException(Catalog.MACROS[i] + " must use " + Catalog.UNITS[i] + ".");
                    }
                    if (updating) {
                        try (PreparedStatement statement = prepare(conn, "SELECT Name FROM NUTRIENT WHERE NutrientID = ?", values[0]);
                                ResultSet result = statement.executeQuery()) {
                            if (result.next() && Arrays.asList(Catalog.MACROS).contains(result.getString(1))
                                    && !result.getString(1).equals(values[1]))
                                throw new IllegalArgumentException("Keep the four core nutrient names so macro reports remain consistent.");
                        }
                    }
                }
                if (entity.table.equals("FoodCategory")) {
                    // serialize parent changes so two saves cannot create a cycle together
                    execute(conn, "LOCK TABLE FoodCategory IN SHARE ROW EXCLUSIVE MODE");
                    checkParent(conn, (Integer) values[0], (Integer) values[3]);
                }
                StringBuilder sql = new StringBuilder();
                List<Object> parameters = new ArrayList<>();
                if (updating) {
                    sql.append("UPDATE ").append(entity.table).append(" SET ");
                    for (int i = 1; i < values.length; i++) {
                        if (i > 1) sql.append(", ");
                        sql.append(entity.fields[i].column).append(" = ?");
                        parameters.add(values[i]);
                    }
                    sql.append(" WHERE ").append(entity.fields[0].column).append(" = ?");
                    parameters.add(values[0]);
                } else {
                    sql.append("INSERT INTO ").append(entity.table).append(" (");
                    for (int i = 0; i < values.length; i++) {
                        if (i > 0) sql.append(", ");
                        sql.append(entity.fields[i].column);
                    }
                    sql.append(") VALUES (").append(String.join(", ", Collections.nCopies(values.length, "?"))).append(")");
                    parameters.addAll(Arrays.asList(values));
                }
                if (execute(conn, sql.toString(), parameters.toArray()) != 1)
                    throw new IllegalArgumentException("This record no longer exists. Refresh the list.");
                if (entity.table.equals("Food")) {
                    // the food and its category memberships are one save
                    execute(conn, "DELETE FROM BELONGSTO WHERE FoodID = ?", values[0]);
                    for (Integer category : new LinkedHashSet<>(categories))
                        execute(conn, "INSERT INTO BELONGSTO (FoodID, CategoryID) VALUES (?, ?)", values[0], category);
                }
                conn.commit();
            } catch (Exception e) {
                conn.rollback();
                throw e;
            }
        }
    }

    private static void checkParent(Connection conn, int id, Integer parent) throws Exception {
        Set<Integer> visited = new HashSet<>();
        while (parent != null) {
            if (parent == id || !visited.add(parent))
                throw new IllegalArgumentException("A category cannot be its own ancestor. Choose a different parent.");
            try (PreparedStatement statement = prepare(conn,
                    "SELECT ParentCategoryID FROM FoodCategory WHERE CategoryID = ?", parent);
                    ResultSet result = statement.executeQuery()) {
                if (!result.next()) throw new IllegalArgumentException("The parent category does not exist.");
                parent = (Integer) result.getObject(1);
            }
        }
    }

    public static void delete(Entity entity, int id) throws Exception {
        entity = entity(entity.table);
        try (Connection conn = getConnection()) {
            if (execute(conn, "DELETE FROM " + entity.table + " WHERE " + entity.fields[0].column + " = ?", id) != 1)
                throw new IllegalArgumentException("This record no longer exists. Refresh the list.");
        }
    }

    public static DefaultTableModel list(Entity entity, String search) throws Exception {
        entity = entity(entity.table);
        return query("SELECT * FROM " + entity.table + " WHERE " + entity.display
            + " LIKE ? ORDER BY " + entity.fields[0].column, "%" + search.trim() + "%");
    }

    public static String errorMessage(Throwable error) {
        if (error instanceof SQLException) {
            String state = ((SQLException) error).getSQLState();
            if ("23505".equals(state)) return "That ID or unique combination already exists. Use a different value.";
            if ("23503".equals(state)) return "A related record is missing, or another record still uses this one. Check the linked records.";
            if ("23502".equals(state)) return "A required value is missing.";
            if ("23514".equals(state)) return "This value breaks a database rule. Check names, units, weights, and nutrient values.";
            if (state != null && state.startsWith("08")) return "Cannot connect to PostgreSQL. Check the server and connection settings.";
            if ("57014".equals(state)) return "The query took too long. Try a narrower search.";
        }
        return error.getMessage() == null ? error.toString() : error.getMessage();
    }
}
