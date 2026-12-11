import java.util.Arrays;
import javax.swing.table.DefaultTableModel;

public class ProposalTest {
    private static int passed;
    private static final String[] BLANK = {"", "", "", ""};
    private interface Action { void run() throws Exception; }
    private static void check(boolean condition, String label) {
        if (!condition) throw new AssertionError(label);
        passed++;
        System.out.println("PASS: " + label);
    }
    private static void rejects(Action action, String label) throws Exception {
        try { action.run(); }
        catch (IllegalArgumentException expected) { check(true, label); return; }
        throw new AssertionError("Expected rejection: " + label);
    }
    private static int row(DefaultTableModel table, Object value, int column) {
        for (int i = 0; i < table.getRowCount(); i++)
            if (value.equals(table.getValueAt(i, column))) return i;
        return -1;
    }
    private static double number(DefaultTableModel table, int row, int column) {
        return ((Number) table.getValueAt(row, column)).doubleValue();
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 1 || !args[0].equals("--test-database-only"))
            throw new IllegalArgumentException("Use --test-database-only on a fresh sample database.");
        check(IntegrationTest.scalar("SELECT COUNT(*) FROM Food") == 30, "original sample has 30 foods");
        check(Catalog.search("", null, null, BLANK, BLANK).getRowCount() == 30, "unfiltered catalog has one row per food");
        check(Catalog.search("", 3, null, BLANK, BLANK).getRowCount() == 8, "direct Fruits category has 8 foods without duplicates");
        DefaultTableModel filtered = Catalog.search("breast", 5, 4, new String[]{"30", "", "", ""}, new String[]{"", "", "5", "170"});
        check(filtered.getRowCount() == 2 && row(filtered, 17, 0) >= 0 && row(filtered, 20, 0) >= 0,
            "name + category + preparation + three macro limits select chicken and turkey breasts");
        check(Catalog.search("", null, null, new String[]{"1000", "", "", ""}, BLANK).getRowCount() == 0, "unsatisfied range returns no foods");
        check(Catalog.search("' OR 1=1 --", null, null, BLANK, BLANK).getRowCount() == 0, "combined filter binds text safely");
        rejects(() -> Catalog.search("", null, null, new String[]{"20", "", "", ""}, new String[]{"10", "", "", ""}), "reject reversed range");
        rejects(() -> Catalog.search("", null, null, new String[]{"-1", "", "", ""}, BLANK), "reject negative macro bound");
        rejects(() -> Catalog.search("", null, null, new String[]{"NaN", "", "", ""}, BLANK), "reject nonfinite macro bound");
        DefaultTableModel ranked = Catalog.rank(5, 2);
        check(ranked.getRowCount() == 2 && number(ranked, 0, 0) == 17 && number(ranked, 1, 0) == 20,
            "category ranking with result limit 2 returns chicken then turkey");
        DefaultTableModel ties = Catalog.rank(5, 5);
        check(number(ties, 2, 0) == 19 && number(ties, 3, 0) == 21, "protein ranking breaks equal-value ties by food id");
        check(Catalog.rank(5, 99).getRowCount() == 5, "large limit does not add empty rows");
        rejects(() -> Catalog.rank(5, 0), "reject zero result limit");
        DefaultTableModel comparison = Catalog.compare(17, 17, 28, 28);
        check(comparison.getRowCount() == 12, "comparison includes all 12 nutrient definitions");
        check(Math.abs(number(comparison, 0, 2) - 31) < 0.001 && Math.abs(number(comparison, 0, 3) - 9) < 0.001,
            "comparison shows chicken and lentils protein per 100 g");
        check(Math.abs(number(comparison, 0, 6) - 26.35) < 0.001 && Math.abs(number(comparison, 0, 7) - 17.82) < 0.001,
            "chosen 85 g and 198 g portions calculate 26.35 g and 17.82 g protein");
        DefaultTableModel missingVitamin = Catalog.compare(1, 1, 28, 28);
        check(missingVitamin.getValueAt(row(missingVitamin, "Vitamin C", 0), 2) == null, "missing vitamin remains null in comparison");
        check(Catalog.compare(17, null, 28, null).getValueAt(0, 6) == null, "no chosen portion stays unavailable");
        rejects(() -> Catalog.compare(17, 28, 28, 28), "reject serving belonging to another food");
        rejects(() -> Catalog.compare(999999, null, 28, 28), "reject nonexistent comparison food");
        DefaultTableModel summary = Catalog.summary();
        check(summary.getRowCount() == 32, "summary covers eight categories and four core nutrients");
        int meatProtein = -1;
        for (int i = 0; i < summary.getRowCount(); i++)
            if (summary.getValueAt(i, 0).equals("Meat & Poultry") && summary.getValueAt(i, 1).equals("Protein")) meatProtein = i;
        check(number(summary, meatProtein, 3) == 5 && number(summary, meatProtein, 4) == 5
            && number(summary, meatProtein, 5) == 0 && Math.abs(number(summary, meatProtein, 6) - 27.82) < 0.001,
            "summary has total/available/missing counts and the correct category average");
        check(Catalog.incomplete().getRowCount() == 0, "original foods all have four core values and a serving");

        Database.Entity food = Database.entity("Food"), category = Database.entity("FoodCategory");
        check(IntegrationTest.scalar("SELECT COUNT(*) FROM Food WHERE FoodID=900030") == 0
            && IntegrationTest.scalar("SELECT COUNT(*) FROM FoodCategory WHERE CategoryID=900030") == 0, "fixture ids are unused");
        boolean categoryAdded = false, foodAdded = false;
        try {
            Database.save(category, new String[]{"900030", "Proposal test category", "", ""}, false, null);
            categoryAdded = true;
            DefaultTableModel empty = Catalog.summary();
            int emptyRow = row(empty, "Proposal test category", 0);
            check(number(empty, emptyRow, 3) == 0 && number(empty, emptyRow, 4) == 0 && empty.getValueAt(emptyRow, 6) == null,
                "empty category has count zero and unavailable average");
            Database.save(food, new String[]{"900030", "Proposal test food", "synthetic", "1"}, false, Arrays.asList(900030));
            foodAdded = true;
            check(Catalog.incomplete().getRowCount() == 1, "food with no measurements or serving is incomplete");
            check(Catalog.search("Proposal test food", null, null, BLANK, BLANK).getRowCount() == 1, "missing macro can appear when no bound is selected");
            check(Catalog.search("Proposal test food", null, null, new String[]{"0", "", "", ""}, BLANK).getRowCount() == 0,
                "missing required protein does not pass a zero minimum");
            for (int nutrient = 1; nutrient <= 4; nutrient++)
                Database.save(Database.entity("NutritionMeasurement"), new String[]{Integer.toString(900030 + nutrient), "0", "synthetic",
                    "900030", Integer.toString(nutrient), "1"}, false, null);
            check(Catalog.search("Proposal test food", null, null, new String[]{"0", "0", "0", "0"}, new String[]{"0", "0", "0", "0"}).getRowCount() == 1,
                "recorded zeros satisfy every selected range");
            check(Catalog.incomplete().getRowCount() == 1, "missing serving alone marks a food incomplete");
            Database.save(Database.entity("ServingSize"), new String[]{"900030", "test portion", "50", "synthetic", "900030", "2"}, false, null);
            check(Catalog.incomplete().getRowCount() == 0, "four recorded values and a serving complete the entry");
            Database.delete(Database.entity("NutritionMeasurement"), 900032);
            check(Catalog.incomplete().getRowCount() == 1, "one missing core nutrient marks a food incomplete");
            DefaultTableModel partial = Catalog.summary();
            int carb = -1;
            for (int i = 0; i < partial.getRowCount(); i++)
                if (partial.getValueAt(i, 0).equals("Proposal test category") && partial.getValueAt(i, 1).equals("Carbohydrates")) carb = i;
            check(number(partial, carb, 3) == 1 && number(partial, carb, 4) == 0 && number(partial, carb, 5) == 1
                && partial.getValueAt(carb, 6) == null, "summary discloses missing core measurements without averaging them as zero");
            rejects(() -> Database.save(Database.entity("NUTRIENT"), new String[]{"1", "Protein", "mg"}, true, null), "core protein stays in grams");
            rejects(() -> Database.save(Database.entity("NUTRIENT"), new String[]{"4", "Energy", "g"}, true, null), "core energy stays in kcal");
            rejects(() -> Database.save(Database.entity("NUTRIENT"), new String[]{"1", "Changed protein", "g"}, true, null), "core nutrient name remains stable for reports");
        } finally {
            if (foodAdded) Database.delete(food, 900030);
            if (categoryAdded) Database.delete(category, 900030);
        }
        check(IntegrationTest.scalar("SELECT COUNT(*) FROM Food") == 30
            && IntegrationTest.scalar("SELECT COUNT(*) FROM NutritionMeasurement") == 346, "fixture cleaned up and original sample restored");
        System.out.println("Passed " + passed + " proposal-alignment checks.");
    }
}
