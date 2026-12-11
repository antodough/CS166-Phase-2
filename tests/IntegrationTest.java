import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.sql.*;
import java.util.*;
import javax.swing.table.DefaultTableModel;

public class IntegrationTest {
    private static int passed;
    private interface Action { void run() throws Exception; }

    static void check(boolean condition, String label) {
        if (!condition) throw new AssertionError(label);
        passed++;
        System.out.println("PASS: " + label);
    }

    static long scalar(String sql, Object... parameters) throws Exception {
        return ((Number) Database.query(sql, parameters).getValueAt(0, 0)).longValue();
    }

    private static void rejects(String label, String state, Action action) throws Exception {
        try { action.run(); }
        catch (Exception e) {
            if (state != null && (!(e instanceof SQLException) || !state.equals(((SQLException) e).getSQLState()))) throw e;
            check(true, label + (state == null ? "" : " (SQLSTATE " + state + ")"));
            return;
        }
        throw new AssertionError("Expected rejection: " + label);
    }

    static String read(String path) throws Exception {
        return new String(Files.readAllBytes(Paths.get(path)), StandardCharsets.UTF_8);
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 1 || !args[0].equals("--test-database-only"))
            throw new IllegalArgumentException("Use --test-database-only with a fresh copy of the supplied sample database.");
        Database.Entity food = Database.entity("Food");
        Database.Entity category = Database.entity("FoodCategory");
        check(scalar("SELECT COUNT(*) FROM Food") == 30, "baseline has 30 foods");
        check(scalar("SELECT COUNT(*) FROM NutritionMeasurement") == 346, "baseline has 346 measurements");
        Object[][] parameters = {{28}, {17}, {1}, {5, 1}, {}, {1}, {20f, 5f}, {12}};
        for (int i = 0; i < Reports.SQL.length; i++) {
            DefaultTableModel result = Database.query(Reports.SQL[i], parameters[i]);
            check(result.getRowCount() > 0, "report " + (i + 1) + " returns rows (" + result.getRowCount() + ")");
        }
        check(scalar("SELECT COUNT(*) FROM (" + Reports.SQL[0] + ") q", 28) == 12, "lentils have 12 nutrient rows");
        DefaultTableModel serving = Database.query(Reports.SQL[1], 17);
        double protein = ((Number) serving.getValueAt(0, 4)).doubleValue();
        check(Math.abs(protein - 26.35) < 0.001, "chicken serving protein equals 31 * 85 / 100");
        check(Database.list(food, "' OR 1=1 --").getRowCount() == 0, "SQL-like search input stays literal");
        check(Database.list(food, "%").getRowCount() == 30, "percent is a LIKE wildcard");
        check(Database.list(food, "_").getRowCount() == 30, "underscore is a LIKE wildcard");
        rejects("blank name", null, () -> Database.save(food, new String[]{"900001", " ", "", "1"}, false, Arrays.asList(3)));
        rejects("no categories", null, () -> Database.save(food, new String[]{"900001", "Test", "", "1"}, false, Collections.emptyList()));
        rejects("non-numeric ID", null, () -> Database.save(food, new String[]{"1 OR 1=1", "Test", "", "1"}, false, Arrays.asList(3)));
        rejects("duplicate food ID", "23505", () -> Database.save(food, new String[]{"1", "Test", "", "1"}, false, Arrays.asList(3)));
        rejects("duplicate food and preparation", "23505", () -> Database.save(food, new String[]{"900001", "Banana", "", "1"}, false, Arrays.asList(3)));
        rejects("nonexistent preparation", "23503", () -> Database.save(food, new String[]{"900001", "Test", "", "999999"}, false, Arrays.asList(3)));
        rejects("invalid category rolls back whole insert", "23503", () -> Database.save(food, new String[]{"900001", "Test", "", "1"}, false, Arrays.asList(3, 999999)));
        check(scalar("SELECT COUNT(*) FROM Food WHERE FoodID=900001") == 0, "failed food insert leaves no food");
        check(scalar("SELECT COUNT(*) FROM BELONGSTO WHERE FoodID=900001") == 0, "failed food insert leaves no memberships");
        Database.save(category, new String[]{"900002", "Test category", "", "1"}, false, null);
        Database.save(food, new String[]{"900001", "Test food", "original", "1"}, false, Arrays.asList(3, 900002));
        check(scalar("SELECT COUNT(*) FROM BELONGSTO WHERE FoodID=900001") == 2, "insert saves both category memberships");
        rejects("failed update restores original name and categories", "23503", () -> Database.save(food,
            new String[]{"900001", "Wrong name", "", "1"}, true, Arrays.asList(999999)));
        check(scalar("SELECT COUNT(*) FROM Food WHERE FoodID=900001 AND Name='Test food'") == 1, "rollback restores food name");
        check(scalar("SELECT COUNT(*) FROM BELONGSTO WHERE FoodID=900001") == 2, "rollback restores both categories");
        Database.save(food, new String[]{"900001", "Updated test food", "changed", "1"}, true, Arrays.asList(900002));
        check(scalar("SELECT COUNT(*) FROM BELONGSTO WHERE FoodID=900001") == 1, "update replaces categories atomically");
        rejects("cannot delete a referenced category", "23503", () -> Database.delete(category, 900002));
        rejects("category cycle of length two", null, () -> Database.save(category, new String[]{"1", "Plant foods", "", "900002"}, true, null));
        rejects("category cannot parent itself", null, () -> Database.save(category, new String[]{"900002", "Test category", "", "900002"}, true, null));
        Database.save(category, new String[]{"900003", "Nested test", "", "900002"}, false, null);
        rejects("category cycle of length three", null, () -> Database.save(category, new String[]{"1", "Plant foods", "", "900003"}, true, null));
        Database.delete(category, 900003);
        Database.Entity measurement = Database.entity("NutritionMeasurement");
        Database.Entity servingSize = Database.entity("ServingSize");
        rejects("negative nutrient value", null, () -> Database.save(measurement,
            new String[]{"900001", "-1", "test", "900001", "1", "1"}, false, null));
        rejects("nonfinite nutrient value", null, () -> Database.save(measurement,
            new String[]{"900001", "NaN", "test", "900001", "1", "1"}, false, null));
        rejects("zero serving weight", null, () -> Database.save(servingSize,
            new String[]{"900001", "test portion", "0", "test", "900001", "2"}, false, null));
        Database.save(measurement, new String[]{"900001", "12", "test", "900001", "1", "1"}, false, null);
        Database.save(measurement, new String[]{"900001", "13", "test", "900001", "1", "1"}, true, null);
        Database.save(servingSize, new String[]{"900001", "test portion", "100", "test", "900001", "2"}, false, null);
        Database.save(servingSize, new String[]{"900001", "test portion", "50", "test", "900001", "2"}, true, null);
        check(scalar("SELECT ValuePer100g FROM NutritionMeasurement WHERE MeasurementID=900001") == 13, "update measurement");
        check(scalar("SELECT GramWeight FROM ServingSize WHERE ServingID=900001") == 50, "update serving size");
        rejects("cannot delete referenced data source", "23503", () -> Database.delete(Database.entity("DataSource"), 1));
        rejects("cannot delete referenced nutrient", "23503", () -> Database.delete(Database.entity("NUTRIENT"), 1));
        rejects("cannot delete referenced preparation", "23503", () -> Database.delete(Database.entity("PreparationMethod"), 1));
        rejects("invalid date", null, () -> Database.save(Database.entity("DataSource"),
            new String[]{"900001", "Test source", "Test", "Test", "2026-02-30"}, false, null));
        rejects("unsupported unit", null, () -> Database.save(Database.entity("NUTRIENT"),
            new String[]{"900001", "Test nutrient", "kg"}, false, null));
        for (String table : new String[]{"PreparationMethod", "NUTRIENT", "DataSource"}) {
            Database.Entity entity = Database.entity(table);
            String[] values = table.equals("PreparationMethod") ? new String[]{"900001", "Test preparation"}
                : table.equals("NUTRIENT") ? new String[]{"900001", "Test nutrient", "mg"}
                : new String[]{"900001", "Test source", "Project team", "Synthetic test", "2026-12-10"};
            Database.save(entity, values, false, null);
            values[1] += " updated";
            Database.save(entity, values, true, null);
            check(Database.list(entity, "updated").getRowCount() > 0, "insert, search and update " + table);
            Database.delete(entity, 900001);
        }
        // the original constraint examples must still fail at the database layer
        String sql = read("sql/constraint_examples.sql").replaceAll("(?m)^--.*$", "");
        try (Connection conn = Database.getConnection()) {
            conn.setAutoCommit(false);
            for (String statement : sql.split(";")) {
                if (statement.trim().isEmpty()) continue;
                Savepoint point = conn.setSavepoint();
                try {
                    Database.execute(conn, statement);
                    throw new AssertionError("Constraint example unexpectedly succeeded: " + statement);
                } catch (SQLException expected) {
                    check(expected.getSQLState().startsWith("23"), "original constraint example rejected: " + expected.getSQLState());
                } finally { conn.rollback(point); }
            }
            conn.rollback();
        }
        Database.delete(food, 900001);
        check(scalar("SELECT COUNT(*) FROM BELONGSTO WHERE FoodID=900001") == 0, "food deletion cascades to memberships");
        check(scalar("SELECT COUNT(*) FROM NutritionMeasurement WHERE FoodID=900001") == 0, "food deletion cascades to measurements");
        check(scalar("SELECT COUNT(*) FROM ServingSize WHERE FoodID=900001") == 0, "food deletion cascades to servings");
        Database.delete(category, 900002);
        check(scalar("SELECT COUNT(*) FROM Food") == 30, "test records removed; original 30 foods remain");
        check(scalar("SELECT COUNT(*) FROM NutritionMeasurement") == 346, "original measurements remain");
        System.out.println("Passed " + passed + " checks.");
    }
}
