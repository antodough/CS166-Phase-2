import java.sql.*;
import java.util.*;

public class PerformanceTest {
    private static void explain(Connection conn, String label, String sql, Object... values) throws Exception {
        System.out.println("\n" + label);
        double total = 0;
        for (int trial = 1; trial <= 5; trial++) {
            System.out.println("Trial " + trial);
            boolean foundTime = false;
            try (PreparedStatement statement = Database.prepare(conn, "EXPLAIN ANALYZE " + sql, values);
                    ResultSet result = statement.executeQuery()) {
                while (result.next()) {
                    String line = result.getString(1);
                    System.out.println(line);
                    // postgres versions use different capitalization for this label
                    if (line.trim().toLowerCase(Locale.ROOT).startsWith("execution time:")) {
                        total += Double.parseDouble(line.split(":", 2)[1].trim().split("\\s+")[0]);
                        foundTime = true;
                    }
                }
            }
            if (!foundTime)
                throw new SQLException("Execution time missing from EXPLAIN ANALYZE; cannot calculate an average.");
        }
        System.out.printf(Locale.US, "AVERAGE: %s = %.3f ms%n", label, total / 5);
    }

    private static void addData(Connection conn) throws Exception {
        Database.execute(conn, "INSERT INTO FoodCategory VALUES (9001, 'Benchmark category', 'Synthetic rows', NULL)");
        // use ordinary inserts and java loops to build the larger sample
        try (PreparedStatement food = conn.prepareStatement("INSERT INTO Food VALUES (?, ?, ?, 1)");
                PreparedStatement membership = conn.prepareStatement("INSERT INTO BELONGSTO VALUES (?, ?)");
                PreparedStatement measurement = conn.prepareStatement("INSERT INTO NutritionMeasurement VALUES (?, ?, ?, ?, ?, 1)")) {
            for (int g = 1; g <= 2000; g++) {
                int foodID = 10000 + g;
                food.setInt(1, foodID);
                food.setString(2, "Benchmark food " + g);
                food.setString(3, "Synthetic, not real nutrition");
                food.executeUpdate();
                membership.setInt(1, foodID);
                membership.setInt(2, 1);
                membership.executeUpdate();
                if (g % 100 == 0) {
                    membership.setInt(2, 9001);
                    membership.executeUpdate();
                }
                for (int n = 1; n <= 12; n++) {
                    measurement.setInt(1, 10000 + (g - 1) * 12 + n);
                    measurement.setFloat(2, ((g * 17 + n * 13) % 10000) / 100f);
                    measurement.setString(3, "synthetic benchmark");
                    measurement.setInt(4, foodID);
                    measurement.setInt(5, n);
                    measurement.executeUpdate();
                }
            }
        }
    }

    public static void main(String[] args) throws Exception {
        try (Connection conn = Database.getConnection(); Statement statement = conn.createStatement()) {
            System.out.println("PostgreSQL " + conn.getMetaData().getDatabaseProductVersion());
            System.out.println("Query 1: foods above their category's average nutrient value.");
            System.out.println("Query 2: foods ordered from highest to lowest nutrient value.");
            System.out.println("Each query runs 5 times before and after adding the indexes.");
            conn.setAutoCommit(false);
            try {
                // the benchmark schema and generated rows disappear when this transaction rolls back
                statement.execute("CREATE SCHEMA phase2_benchmark");
                statement.execute("SET LOCAL search_path TO phase2_benchmark");
                statement.execute(IntegrationTest.read("sql/part_c_schema.sql"));
                statement.execute(IntegrationTest.read("sql/part_d_sample_data.sql"));
                String categoryQuery = Reports.SQL[3];
                statement.execute("ANALYZE");
                explain(conn, "Query 1, small data, before indexes", categoryQuery, 5, 1);
                explain(conn, "Query 2, small data, before indexes", Reports.SQL[5], 1);
                statement.execute(IntegrationTest.read("sql/indexes.sql"));
                statement.execute("ANALYZE");
                explain(conn, "Query 1, small data, after indexes", categoryQuery, 5, 1);
                explain(conn, "Query 2, small data, after indexes", Reports.SQL[5], 1);
                statement.execute("DROP INDEX idx_belongsto_category_food");
                statement.execute("DROP INDEX idx_measurement_nutrient_value");
                addData(conn);
                statement.execute("ANALYZE");
                System.out.println("\nLARGE DATA: 2,030 foods, 2,080 memberships, 24,346 measurements.");
                explain(conn, "Query 1, large data, before indexes", categoryQuery, 9001, 1);
                explain(conn, "Query 2, large data, before indexes", Reports.SQL[5], 1);
                statement.execute(IntegrationTest.read("sql/indexes.sql"));
                statement.execute("ANALYZE");
                explain(conn, "Query 1, large data, after indexes", categoryQuery, 9001, 1);
                explain(conn, "Query 2, large data, after indexes", Reports.SQL[5], 1);
            } finally { conn.rollback(); }
            System.out.println("Benchmark rolled back; normal project tables were not changed.");
        }
    }
}
