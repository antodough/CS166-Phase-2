import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.Statement;

public class javaJDBC {
    static BufferedReader in = new BufferedReader(new InputStreamReader(System.in));

    public static Connection getConnection() throws Exception {
        String user = System.getenv("USER");
        String port = System.getenv("PGPORT");
        String url = "jdbc:postgresql://localhost:" + port + "/" + user + "_phase2_DB";
        return DriverManager.getConnection(url, user, "");
    }

    public static void executeQuery(String query) {
        try {
            Connection connect = getConnection();
            Statement statement = connect.createStatement();
            ResultSet result = statement.executeQuery(query);
            ResultSetMetaData data = result.getMetaData();
            int column = data.getColumnCount();

            while (result.next()) {
                for (int i = 1; i <= column; i++) {
                    if (i > 1) {
                        System.out.print(" | ");
                    }
                    System.out.print(result.getString(i));
                }
                System.out.println();
            }
            result.close();
            statement.close();
            connect.close();

        } catch (Exception e) {
            System.err.println(e.getMessage());
        }
    }

    public static void foodCount() {
        try {
            System.out.println("Total number of food items:");
            String query = "SELECT COUNT(*) FROM Food";
            executeQuery(query);
        } catch (Exception e) {
            System.err.println(e.getMessage());
        }
    }

    public static void showFoodMenu() {
        try {
            System.out.println("Food Menu:");
            String query = "SELECT foodid, name FROM Food ORDER BY foodid";
            executeQuery(query);
        } catch (Exception e) {
            System.err.println(e.getMessage());
        }
    }

    public static void chooseFood() {
        try {
            System.out.print("Enter food ID: ");
            String id = in.readLine();
            System.out.println("Food ID | Food Name | Nutrient | Value (per 100g) | Unit");
            String query = "SELECT F.foodid, F.name, N.Name, NM.ValuePer100g, N.Unit "
                         + "FROM Food F, NutritionMeasurement NM, NUTRIENT N "
                         + "WHERE F.foodid = NM.FoodID "
                         + "AND NM.NutrientID = N.NutrientID "
                         + "AND F.foodid = " + id;
            executeQuery(query);
        } catch (Exception e) {
            System.err.println(e.getMessage());
        }
    }

    public static void main(String[] args) {
        foodCount();
        showFoodMenu();
        chooseFood();
    }
}