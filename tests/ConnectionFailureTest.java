import java.sql.*;

public class ConnectionFailureTest {
    public static void main(String[] args) throws Exception {
        if (args.length != 1 || !args[0].equals("--unreachable-test-server"))
            throw new IllegalArgumentException("Point the PG variables at an unreachable local test port, then use --unreachable-test-server.");
        try (Connection conn = Database.getConnection()) {
            throw new AssertionError("Expected the configured test connection to fail.");
        } catch (SQLException e) {
            String feedback = Database.errorMessage(e);
            if (!feedback.startsWith("Cannot connect to PostgreSQL")) throw e;
            System.out.println("PASS: unreachable server produces a readable connection error.");
            System.out.println(feedback);
        }
    }
}
