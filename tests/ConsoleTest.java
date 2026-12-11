import java.io.*;
import java.nio.charset.StandardCharsets;

public class ConsoleTest {
    public static void main(String[] args) throws Exception {
        if (args.length != 1 || !args[0].equals("--test-database-only"))
            throw new IllegalArgumentException("Use --test-database-only on a fresh sample database.");
        if (IntegrationTest.scalar("SELECT COUNT(*) FROM Food WHERE FoodID=900020") != 0)
            throw new IllegalArgumentException("Test ID 900020 is already used.");
        // feed the same prompts used in the ssh walkthrough to the actual console
        String input = String.join("\n",
            "1", "2", "Lentils", "3", "1", "28", "3", "3", "1", "3", "5", "3", "6", "1", "3", "8", "12",
            "4", "1", "2", "900020", "Demo food", "class demo", "1", "1,3", "yes",
            "4", "1", "1", "Demo food",
            "4", "1", "3", "900020", "", "updated in demo", "", "1,3", "yes",
            "4", "1", "1", "Demo food",
            "4", "2", "2", "900020", "10", "synthetic demo", "900020", "1", "1", "yes",
            "4", "3", "2", "900020", "demo portion", "50", "synthetic demo", "900020", "2", "yes",
            "3", "2", "900020",
            "4", "6", "4", "1", "yes",
            "4", "1", "4", "900020", "yes", "1",
            "5", "1", "breast", "5", "4", "30", "", "", "", "", "5", "", "170",
            "5", "2", "17", "17", "28", "28",
            "5", "3", "5", "4", "5", "2", "5", "5", "0", "");
        InputStream oldIn = System.in;
        PrintStream oldOut = System.out;
        ByteArrayOutputStream capture = new ByteArrayOutputStream();
        try {
            System.setIn(new ByteArrayInputStream(input.getBytes(StandardCharsets.UTF_8)));
            System.setOut(new PrintStream(capture, true, "UTF-8"));
            Phase2Console.main(new String[0]);
        } finally {
            System.setIn(oldIn);
            System.setOut(oldOut);
        }
        String output = capture.toString("UTF-8");
        System.out.print(output);
        if (!output.contains("900020 | Demo food | updated in demo | 1"))
            throw new AssertionError("Console insert, search, or update failed");
        if (!output.contains("Demo food | demo portion | 50 | Protein | 5 | g"))
            throw new AssertionError("Console measurement, serving, or report failed");
        if (!output.contains("Error: A related record is missing, or another record still uses this one."))
            throw new AssertionError("Console restriction message missing");
        int errors = output.split("Error:", -1).length - 1;
        if (errors != 1) throw new AssertionError("Unexpected console error count: " + errors);
        if (!output.contains("26.35 | 17.82") || !output.contains("0 row(s)."))
            throw new AssertionError("Console proposal workflows missing");
        for (String table : new String[]{"Food", "BELONGSTO", "NutritionMeasurement", "ServingSize"})
            if (IntegrationTest.scalar("SELECT COUNT(*) FROM " + table + " WHERE FoodID=900020") != 0)
                throw new AssertionError("Console cleanup failed for " + table);
        if (IntegrationTest.scalar("SELECT COUNT(*) FROM Food") != 30)
            throw new AssertionError("Original food count changed");
        System.out.println("PASS: actual terminal prompts, reports, insert/search/update/delete, per-serving calculation, and restricted deletion.");
        System.out.println("PASS: demonstration rows removed; original 30 foods remain.");
        System.out.println("PASS: console combined macro filter, comparison, category summary, category ranking/limit, and incomplete-entry actions.");
    }
}
