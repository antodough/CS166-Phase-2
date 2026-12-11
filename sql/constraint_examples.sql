-- separate checks, not part of sample loading
-- each statement should fail, run one at a time
-- supplied sample needed first

-- test 1: duplicate food id
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (1, 'Test food', 'Duplicate id test', 1);

-- test 2: duplicate food and preparation
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (9001, 'Apple (with skin)', 'Duplicate food test', 1);

-- test 3: missing preparation
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (9001, 'Test food', 'Missing preparation test', 999);

-- test 4: null preparation
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (9001, 'Test food', 'Null preparation test', NULL);

-- test 5: empty food name
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (9001, '', 'Empty name test', 1);

-- test 6: duplicate category name
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (9001, 'Fruits', 'Duplicate category test', 1);

-- test 7: duplicate food category pair
INSERT INTO BELONGSTO (FoodID, CategoryID) VALUES (1, 3);

-- test 8: food not exists
INSERT INTO BELONGSTO (FoodID, CategoryID) VALUES (999, 3);

-- test 9: duplicate food nutrient pair
INSERT INTO NutritionMeasurement
    (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (9001, 1, 'test measurement', 1, 1, 1);

-- test 10: negative nutrition
INSERT INTO NutritionMeasurement
    (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (9001, -1, 'test measurement', 1, 7, 1);

-- test 11: null nutrition
INSERT INTO NutritionMeasurement
    (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (9001, NULL, 'test measurement', 1, 7, 1);

-- test 12: nutrient not exists
INSERT INTO NutritionMeasurement
    (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (9001, 1, 'test measurement', 1, 999, 1);

-- test 13: measurement source not exists
INSERT INTO NutritionMeasurement
    (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (9001, 1, 'test measurement', 1, 7, 999);

-- test 14: unit outside allowed list
UPDATE NUTRIENT SET Unit = 'kg' WHERE NutrientID = 1;

-- test 15: zero serving weight
INSERT INTO ServingSize
    (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9001, 'test portion', 0, 'test serving', 1, 2);

-- test 16: negative serving weight
INSERT INTO ServingSize
    (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9001, 'test portion', -1, 'test serving', 1, 2);

-- test 17: null serving weight
INSERT INTO ServingSize
    (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9001, 'test portion', NULL, 'test serving', 1, 2);

-- test 18: serving source not exists
INSERT INTO ServingSize
    (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9001, 'test portion', 100, 'test serving', 1, 999);

-- test 19: serving food not exists
INSERT INTO ServingSize
    (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9001, 'test portion', 100, 'test serving', 999, 2);

-- test 20: same food and portion label
INSERT INTO ServingSize
    (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9001, '1 medium apple', 182, 'test serving', 1, 2);

-- test 21: category own parent
UPDATE FoodCategory SET ParentCategoryID = 3 WHERE CategoryID = 3;

-- test 22: parent not exists
UPDATE FoodCategory SET ParentCategoryID = 999 WHERE CategoryID = 3;

-- test 23: source still used
DELETE FROM DataSource WHERE SourceID = 1;

-- test 24: category still used
DELETE FROM FoodCategory WHERE CategoryID = 3;

-- test 25: preparation still used
DELETE FROM PreparationMethod WHERE PreparationID = 1;

-- test 26: nutrient still used
DELETE FROM NUTRIENT WHERE NutrientID = 1;

-- test 27: parent category still used
DELETE FROM FoodCategory WHERE CategoryID = 1;
