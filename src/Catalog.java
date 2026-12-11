import java.util.ArrayList;
import java.util.List;
import javax.swing.table.DefaultTableModel;

public class Catalog {
    static final String[] MACROS = {"Protein", "Carbohydrates", "Total fat", "Energy"};
    static final String[] UNITS = {"g", "g", "g", "kcal"};

    private static String foodColumns() {
        return "SELECT f.FoodID, f.Name AS Food, p.Method AS Preparation, "
            + "m0.ValuePer100g AS Protein_g, m1.ValuePer100g AS Carbohydrates_g, "
            + "m2.ValuePer100g AS Fat_g, m3.ValuePer100g AS Energy_kcal ";
    }

    private static String foodJoins() {
        String sql = "FROM Food f JOIN PreparationMethod p ON p.PreparationID = f.PreparationID ";
        // the names and units here are fixed project definitions, not typed sql
        for (int i = 0; i < MACROS.length; i++) {
            sql += "LEFT JOIN NUTRIENT n" + i + " ON n" + i + ".Name = '" + MACROS[i]
                + "' AND n" + i + ".Unit = '" + UNITS[i] + "' "
                + "LEFT JOIN NutritionMeasurement m" + i + " ON m" + i + ".FoodID = f.FoodID "
                + "AND m" + i + ".NutrientID = n" + i + ".NutrientID ";
        }
        return sql;
    }

    public static DefaultTableModel search(String name, Integer category, Integer preparation,
            String[] minimum, String[] maximum) throws Exception {
        String sql = foodColumns() + foodJoins() + "WHERE f.Name LIKE ? ";
        List<Object> values = new ArrayList<>();
        values.add("%" + name.trim() + "%");
        if (category != null) {
            sql += "AND EXISTS (SELECT 1 FROM BELONGSTO b WHERE b.FoodID = f.FoodID AND b.CategoryID = ?) ";
            values.add(category);
        }
        if (preparation != null) {
            sql += "AND f.PreparationID = ? ";
            values.add(preparation);
        }
        Database.Field field = Database.entity("NutritionMeasurement").fields[1];
        for (int i = 0; i < MACROS.length; i++) {
            Float min = minimum[i].trim().isEmpty() ? null : (Float) Database.parse(field, minimum[i]);
            Float max = maximum[i].trim().isEmpty() ? null : (Float) Database.parse(field, maximum[i]);
            if (min != null && max != null && min > max)
                throw new IllegalArgumentException(MACROS[i] + " minimum cannot exceed its maximum.");
            if (min != null) { sql += "AND m" + i + ".ValuePer100g >= ? "; values.add(min); }
            if (max != null) { sql += "AND m" + i + ".ValuePer100g <= ? "; values.add(max); }
        }
        // a null measurement cannot pass a selected numeric condition
        return Database.query(sql + "ORDER BY f.FoodID", values.toArray());
    }

    public static DefaultTableModel summary() throws Exception {
        return Database.query("SELECT c.Name AS Category, n.Name AS Nutrient, n.Unit, "
            + "COUNT(b.FoodID) AS Total_foods, COUNT(m.MeasurementID) AS Available_values, "
            + "COUNT(b.FoodID) - COUNT(m.MeasurementID) AS Missing_values, AVG(m.ValuePer100g) AS Average_per_100g "
            + "FROM FoodCategory c CROSS JOIN NUTRIENT n "
            + "LEFT JOIN BELONGSTO b ON b.CategoryID = c.CategoryID "
            + "LEFT JOIN NutritionMeasurement m ON m.FoodID = b.FoodID AND m.NutrientID = n.NutrientID "
            + "WHERE n.Name IN ('Protein', 'Carbohydrates', 'Total fat', 'Energy') "
            + "GROUP BY c.CategoryID, c.Name, n.NutrientID, n.Name, n.Unit ORDER BY c.Name, n.NutrientID");
    }

    public static DefaultTableModel rank(int category, int limit) throws Exception {
        if (category <= 0 || limit <= 0)
            throw new IllegalArgumentException("Choose a category and a positive result limit.");
        DefaultTableModel result = Database.query("SELECT f.FoodID, f.Name AS Food, p.Method AS Preparation, "
            + "m.ValuePer100g AS Protein_g FROM Food f JOIN PreparationMethod p ON p.PreparationID = f.PreparationID "
            + "JOIN NutritionMeasurement m ON m.FoodID = f.FoodID JOIN NUTRIENT n ON n.NutrientID = m.NutrientID "
            + "WHERE n.Name = 'Protein' AND n.Unit = 'g' AND EXISTS "
            + "(SELECT 1 FROM BELONGSTO b WHERE b.FoodID = f.FoodID AND b.CategoryID = ?) "
            + "ORDER BY m.ValuePer100g DESC, f.FoodID", category);
        // keep the lecture's order by query and apply the requested display limit in java
        result.setRowCount(Math.min(limit, result.getRowCount()));
        return result;
    }

    public static DefaultTableModel incomplete() throws Exception {
        return Database.query(foodColumns() + ", (SELECT COUNT(*) FROM ServingSize s WHERE s.FoodID = f.FoodID) AS Serving_count "
            + foodJoins() + "WHERE m0.ValuePer100g IS NULL OR m1.ValuePer100g IS NULL "
            + "OR m2.ValuePer100g IS NULL OR m3.ValuePer100g IS NULL "
            + "OR NOT EXISTS (SELECT 1 FROM ServingSize s WHERE s.FoodID = f.FoodID) ORDER BY f.FoodID");
    }

    private static void checkSelection(int food, Integer serving) throws Exception {
        if (Database.query("SELECT FoodID FROM Food WHERE FoodID = ?", food).getRowCount() == 0)
            throw new IllegalArgumentException("Selected food no longer exists. Reload choices.");
        if (serving != null && Database.query("SELECT ServingID FROM ServingSize WHERE ServingID = ? AND FoodID = ?",
                serving, food).getRowCount() == 0)
            throw new IllegalArgumentException("The selected serving does not belong to that food. Reload choices.");
    }

    public static DefaultTableModel compare(int food1, Integer serving1, int food2, Integer serving2) throws Exception {
        checkSelection(food1, serving1);
        checkSelection(food2, serving2);
        return Database.query("SELECT n.Name AS Nutrient, n.Unit, a.ValuePer100g AS Food_1_per_100g, "
            + "b.ValuePer100g AS Food_2_per_100g, sa.PortionLabel AS Portion_1, sb.PortionLabel AS Portion_2, "
            + "a.ValuePer100g * sa.GramWeight / 100 AS Food_1_per_portion, "
            + "b.ValuePer100g * sb.GramWeight / 100 AS Food_2_per_portion "
            + "FROM NUTRIENT n LEFT JOIN NutritionMeasurement a ON a.NutrientID = n.NutrientID AND a.FoodID = ? "
            + "LEFT JOIN NutritionMeasurement b ON b.NutrientID = n.NutrientID AND b.FoodID = ? "
            + "LEFT JOIN ServingSize sa ON sa.ServingID = ? AND sa.FoodID = ? "
            + "LEFT JOIN ServingSize sb ON sb.ServingID = ? AND sb.FoodID = ? ORDER BY n.NutrientID",
            food1, food2, serving1, food1, serving2, food2);
    }
}
