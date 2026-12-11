-- supports filtering memberships by category instead of by food
CREATE INDEX IF NOT EXISTS idx_belongsto_category_food ON BELONGSTO (CategoryID, FoodID);

-- supports a nutrient filter followed by highest values and a stable tie order
CREATE INDEX IF NOT EXISTS idx_measurement_nutrient_value
    ON NutritionMeasurement (NutrientID, ValuePer100g DESC, FoodID);
