import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.EOFException;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;
import javax.swing.table.DefaultTableModel;

public class Phase2Console {
    private static final BufferedReader in = new BufferedReader(new InputStreamReader(System.in));

    private static String read(String prompt) throws Exception {
        System.out.print(prompt);
        String value = in.readLine();
        if (value == null) throw new EOFException();
        return value.trim();
    }

    private static int readID(String prompt) throws Exception {
        return (Integer) Database.parse(Database.entity("Food").fields[0], read(prompt));
    }

    private static void print(DefaultTableModel table) {
        DecimalFormat format = new DecimalFormat("0.###");
        for (int column = 0; column < table.getColumnCount(); column++) {
            if (column > 0) System.out.print(" | ");
            System.out.print(table.getColumnName(column));
        }
        System.out.println();
        for (int row = 0; row < table.getRowCount(); row++) {
            for (int column = 0; column < table.getColumnCount(); column++) {
                if (column > 0) System.out.print(" | ");
                Object value = table.getValueAt(row, column);
                if (value instanceof Float || value instanceof Double || value instanceof java.math.BigDecimal)
                    System.out.print(format.format(value));
                else System.out.print(value == null ? "Unavailable" : value);
            }
            System.out.println();
        }
        System.out.println(table.getRowCount() + " row(s).");
    }

    private static void report() throws Exception {
        for (String name : Reports.NAMES) System.out.println(name);
        int report = readID("Report number: ") - 1;
        if (report < 0 || report >= Reports.SQL.length)
            throw new IllegalArgumentException("Choose a report from 1 to 8.");
        System.out.println(Reports.HELP[report]);
        Object[] parameters;
        switch (report) {
            case 0: case 1:
                parameters = new Object[]{readID("Food ID: ")}; break;
            case 2: case 5: case 7:
                parameters = new Object[]{readID("Nutrient ID: ")}; break;
            case 3:
                parameters = new Object[]{readID("Category ID: "), readID("Nutrient ID: ")}; break;
            case 6:
                Database.Field field = Database.entity("NutritionMeasurement").fields[1];
                parameters = new Object[]{Database.parse(field, read("Minimum protein: ")),
                    Database.parse(field, read("Maximum fat: "))}; break;
            default: parameters = new Object[0];
        }
        print(Database.query(Reports.SQL[report], parameters));
    }

    private static void manage() throws Exception {
        for (int i = 0; i < Database.ENTITIES.length; i++)
            System.out.println((i + 1) + ". " + Database.ENTITIES[i].label);
        int choice = readID("Table number: ") - 1;
        if (choice < 0 || choice >= Database.ENTITIES.length)
            throw new IllegalArgumentException("Choose a table from 1 to 7.");
        Database.Entity entity = Database.ENTITIES[choice];
        System.out.println("1. Search/list  2. Insert  3. Update  4. Delete  0. Back");
        String action = read("Action: ");
        if (action.equals("0")) return;
        if (action.equals("1")) {
            print(Database.list(entity, read("Search text (blank for all, case-sensitive): ")));
            return;
        }
        if (action.equals("4")) {
            int id = readID("Record ID: ");
            System.out.println("Deleting a food also deletes its memberships, measurements, and servings.");
            if (read("Type yes to delete: ").equals("yes")) {
                Database.delete(entity, id);
                System.out.println("Record deleted.");
            } else System.out.println("Cancelled.");
            return;
        }
        if (!action.equals("2") && !action.equals("3"))
            throw new IllegalArgumentException("Choose an action from 0 to 4.");
        boolean updating = action.equals("3");
        String[] values = new String[entity.fields.length];
        Object[] old = new Object[values.length];
        if (updating) {
            int id = readID("Record ID to update: ");
            // the table and key names come from the fixed entity list
            DefaultTableModel row = Database.query("SELECT * FROM " + entity.table
                + " WHERE " + entity.fields[0].column + " = ?", id);
            if (row.getRowCount() == 0) throw new IllegalArgumentException("Record not found.");
            print(row);
            for (int i = 0; i < values.length; i++) old[i] = row.getValueAt(0, i);
            values[0] = Integer.toString(id);
            System.out.println("Press Enter to keep a value. Type /clear for an optional blank field.");
        }
        for (int i = updating ? 1 : 0; i < values.length; i++) {
            Database.Field field = entity.fields[i];
            String label = field.label + (field.lookup == null ? "" : " ID") + (field.required ? " *" : "");
            values[i] = read(label + ": ");
            if (updating && values[i].isEmpty()) values[i] = old[i] == null ? "" : old[i].toString();
            if (values[i].equals("/clear")) values[i] = "";
        }
        List<Integer> categories = null;
        if (entity.table.equals("Food")) {
            print(Database.query("SELECT CategoryID, Name FROM FoodCategory ORDER BY CategoryID"));
            if (updating) {
                System.out.println("Current categories:");
                print(Database.query("SELECT CategoryID FROM BELONGSTO WHERE FoodID = ?", Integer.parseInt(values[0])));
            }
            categories = new ArrayList<>();
            String selection = read("Category IDs, separated by commas (enter the complete selection): ");
            if (!selection.isEmpty()) {
                for (String id : selection.split(",", -1))
                    categories.add((Integer) Database.parse(Database.entity("FoodCategory").fields[0], id));
            }
        }
        if (!read("Type yes to save: ").equals("yes")) {
            System.out.println("Cancelled.");
            return;
        }
        Database.save(entity, values, updating, categories);
        System.out.println("Record saved.");
    }

    private static Integer optionalID(String prompt) throws Exception {
        String value = read(prompt);
        return value.isEmpty() ? null : (Integer) Database.parse(Database.entity("Food").fields[0], value);
    }

    private static void explore() throws Exception {
        System.out.println("1. Filter foods\n2. Compare two foods\n3. Category macro summary\n4. Rank protein in a category\n5. Incomplete entries");
        String choice = read("Operation: ");
        switch (choice) {
            case "1":
                String name = read("Food name (blank for all): ");
                Integer category = optionalID("Category ID (blank for all): ");
                Integer preparation = optionalID("Preparation ID (blank for all): ");
                String[] min = new String[4], max = new String[4];
                for (int i = 0; i < 4; i++) {
                    min[i] = read(Catalog.MACROS[i] + " minimum (" + Catalog.UNITS[i] + ", blank to skip): ");
                    max[i] = read(Catalog.MACROS[i] + " maximum (" + Catalog.UNITS[i] + ", blank to skip): ");
                }
                print(Catalog.search(name, category, preparation, min, max)); break;
            case "2":
                int first = readID("Food 1 ID: ");
                print(Database.query("SELECT ServingID, PortionLabel, GramWeight FROM ServingSize WHERE FoodID = ? ORDER BY ServingID", first));
                Integer serving1 = optionalID("Serving 1 ID (blank for per-100g only): ");
                int second = readID("Food 2 ID: ");
                print(Database.query("SELECT ServingID, PortionLabel, GramWeight FROM ServingSize WHERE FoodID = ? ORDER BY ServingID", second));
                Integer serving2 = optionalID("Serving 2 ID (blank for per-100g only): ");
                System.out.println("Food 1 ID: " + first + "; Food 2 ID: " + second);
                print(Catalog.compare(first, serving1, second, serving2)); break;
            case "3": print(Catalog.summary()); break;
            case "4": print(Catalog.rank(readID("Category ID: "), readID("Result limit: "))); break;
            case "5": print(Catalog.incomplete()); break;
            default: throw new IllegalArgumentException("Choose an operation from 1 to 5.");
        }
    }

    public static void main(String[] args) {
        System.out.println("Food & Nutrition - terminal demo");
        while (true) {
            try {
                System.out.println("\n1. Food count\n2. Food list/search\n3. Reports\n4. Manage records\n5. Explore and compare\n0. Exit");
                String choice = read("Choice: ");
                switch (choice) {
                    case "0": return;
                    case "1": print(Database.query("SELECT COUNT(*) AS Food_count FROM Food")); break;
                    case "2":
                        print(Database.query("SELECT FoodID, Name FROM Food WHERE Name LIKE ? ORDER BY FoodID",
                            "%" + read("Food name (blank for all, case-sensitive): ") + "%")); break;
                    case "3": report(); break;
                    case "4": manage(); break;
                    case "5": explore(); break;
                    default: System.out.println("Choose an option from 0 to 5.");
                }
            } catch (EOFException e) { return; }
            catch (Exception e) { System.out.println("Error: " + Database.errorMessage(e)); }
        }
    }
}
