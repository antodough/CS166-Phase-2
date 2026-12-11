public class Reports {
    public static final String[] NAMES = {
        "1. Nutrients for a food", "2. Nutrition per serving", "3. Average nutrient by category",
        "4. Foods above their category average", "5. Foods with every nutrient recorded",
        "6. Nutrient values, highest first", "7. High protein and low fat", "8. Foods missing a nutrient"
    };
    public static final String[] HELP = {
        "Choose a food. Values are per 100 g; missing measurements are not treated as zero.",
        "Choose a food. Each value is scaled by the stored serving weight / 100.",
        "Choose a nutrient. Averages use only measured values; foods can belong to several categories.",
        "Choose a category and nutrient. Compare each food with that category's measured average.",
        "Find foods with a measurement for every nutrient currently in the nutrient table.",
        "Choose a nutrient. Show all measured foods from highest to lowest; ties use food ID.",
        "Enter minimum protein and maximum total fat, in grams per 100 g.",
        "Choose a nutrient. A missing measurement means unknown, not zero."
    };
    public static final String[] SQL = {
        "SELECT f.FoodID, f.Name AS Food, n.Name AS Nutrient, "
            + "m.ValuePer100g AS Value_per_100g, n.Unit "
            + "FROM Food f JOIN NutritionMeasurement m ON f.FoodID = m.FoodID "
            + "JOIN NUTRIENT n ON m.NutrientID = n.NutrientID WHERE f.FoodID = ? ORDER BY n.NutrientID",
        "SELECT f.Name AS Food, s.PortionLabel AS Portion, s.GramWeight AS Grams, "
            + "n.Name AS Nutrient, (m.ValuePer100g * s.GramWeight / 100) AS Value_per_serving, n.Unit "
            + "FROM Food f JOIN ServingSize s ON f.FoodID = s.FoodID "
            + "JOIN NutritionMeasurement m ON f.FoodID = m.FoodID JOIN NUTRIENT n ON m.NutrientID = n.NutrientID "
            + "WHERE f.FoodID = ? ORDER BY s.ServingID, n.NutrientID",
        "SELECT c.Name AS Category, n.Name AS Nutrient, COUNT(m.MeasurementID) AS Measured_foods, "
            + "AVG(m.ValuePer100g) AS Average_per_100g, n.Unit "
            + "FROM FoodCategory c JOIN BELONGSTO b ON c.CategoryID = b.CategoryID "
            + "JOIN NutritionMeasurement m ON b.FoodID = m.FoodID JOIN NUTRIENT n ON m.NutrientID = n.NutrientID "
            + "WHERE n.NutrientID = ? GROUP BY c.CategoryID, c.Name, n.Name, n.Unit ORDER BY c.Name",
        "SELECT f.FoodID, f.Name AS Food, m.ValuePer100g AS Value_per_100g, n.Unit "
            + "FROM Food f JOIN BELONGSTO b ON f.FoodID = b.FoodID "
            + "JOIN NutritionMeasurement m ON f.FoodID = m.FoodID JOIN NUTRIENT n ON m.NutrientID = n.NutrientID "
            + "WHERE b.CategoryID = ? AND n.NutrientID = ? AND m.ValuePer100g > "
            + "(SELECT AVG(m2.ValuePer100g) FROM NutritionMeasurement m2 JOIN BELONGSTO b2 ON m2.FoodID = b2.FoodID "
            + "WHERE b2.CategoryID = b.CategoryID AND m2.NutrientID = m.NutrientID) ORDER BY m.ValuePer100g DESC, f.FoodID",
        "SELECT f.FoodID, f.Name AS Food FROM Food f JOIN NutritionMeasurement m ON f.FoodID = m.FoodID "
            + "GROUP BY f.FoodID, f.Name HAVING COUNT(m.NutrientID) = (SELECT COUNT(*) FROM NUTRIENT) ORDER BY f.FoodID",
        "SELECT f.FoodID, f.Name AS Food, p.Method AS Preparation, m.ValuePer100g AS Value_per_100g, n.Unit "
            + "FROM NutritionMeasurement m JOIN Food f ON f.FoodID = m.FoodID "
            + "JOIN PreparationMethod p ON p.PreparationID = f.PreparationID JOIN NUTRIENT n ON n.NutrientID = m.NutrientID "
            + "WHERE m.NutrientID = ? ORDER BY m.ValuePer100g DESC, m.FoodID",
        "SELECT f.FoodID, f.Name AS Food, protein.ValuePer100g AS Protein_g, "
            + "fat.ValuePer100g AS Fat_g FROM Food f "
            + "JOIN NutritionMeasurement protein ON f.FoodID = protein.FoodID "
            + "JOIN NUTRIENT pn ON pn.NutrientID = protein.NutrientID "
            + "JOIN NutritionMeasurement fat ON f.FoodID = fat.FoodID JOIN NUTRIENT fn ON fn.NutrientID = fat.NutrientID "
            + "WHERE pn.Name = 'Protein' AND fn.Name = 'Total fat' AND protein.ValuePer100g >= ? AND fat.ValuePer100g <= ? "
            + "ORDER BY protein.ValuePer100g DESC, f.FoodID",
        "SELECT f.FoodID, f.Name AS Food FROM Food f WHERE NOT EXISTS "
            + "(SELECT 1 FROM NutritionMeasurement m WHERE m.FoodID = f.FoodID AND m.NutrientID = ?) ORDER BY f.FoodID"
    };
}
