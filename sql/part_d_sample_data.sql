-- part d: supplied 30 food dataset, Source: usda fooddata central. Values kept as supplied, original pages not checked here. Blanks: no measurement row, reported zero kept. Values per 100 grams, serving weights from supplied table. Schema first, sample file once

INSERT INTO PreparationMethod (PreparationID, Method)
VALUES (1, 'Raw');
INSERT INTO PreparationMethod (PreparationID, Method)
VALUES (2, 'Cooked (unspecified)');
INSERT INTO PreparationMethod (PreparationID, Method)
VALUES (3, 'Baked');
INSERT INTO PreparationMethod (PreparationID, Method)
VALUES (4, 'Roasted');
INSERT INTO PreparationMethod (PreparationID, Method)
VALUES (5, 'Canned in water');
INSERT INTO PreparationMethod (PreparationID, Method)
VALUES (6, 'Unspecified');

INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (1, 'Protein', 'g');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (2, 'Carbohydrates', 'g');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (3, 'Total fat', 'g');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (4, 'Energy', 'kcal');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (5, 'Fiber', 'g');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (6, 'Sugar', 'g');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (7, 'Saturated fat', 'g');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (8, 'Sodium', 'mg');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (9, 'Potassium', 'mg');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (10, 'Calcium', 'mg');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (11, 'Magnesium', 'mg');
INSERT INTO NUTRIENT (NutrientID, Name, Unit)
VALUES (12, 'Vitamin C', 'mg');

-- source access date: supplied dataset received, not original website visit

INSERT INTO DataSource (SourceID, Title, Publisher, Citation, AccessDate)
VALUES (1, 'USDA FoodData Central', 'U.S. Department of Agriculture', 'USDA FoodData Central. https://fdc.nal.usda.gov/ . Food record: https://fdc.nal.usda.gov/food-details/{SourceRecordReference}/nutrients . Values supplied by the project team, original records not independently checked during SQL conversion.', '2026-11-14');
INSERT INTO DataSource (SourceID, Title, Publisher, Citation, AccessDate)
VALUES (2, 'Supplied example serving weights', 'Project team supplied dataset', 'Serving and ServingGrams columns in the user supplied 30 food dataset. FDC IDs retained for traceability, not a claim that these portion weights were verified in USDA records.', '2026-11-14');

-- two broad groups added, food values unchanged

INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (1, 'Plant foods', 'Added broad group for category hierarchy', NULL);
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (2, 'Animal foods', 'Added broad group for category hierarchy', NULL);

INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (3, 'Fruits', 'Supplied food category', 1);
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (4, 'Vegetables', 'Supplied food category', 1);
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (5, 'Meat & Poultry', 'Supplied food category', 2);
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (6, 'Seafood', 'Supplied food category', 2);
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (7, 'Legumes', 'Supplied food category', 1);
INSERT INTO FoodCategory (CategoryID, Name, Description, ParentCategoryID)
VALUES (8, 'Nuts & Seeds', 'Supplied food category', 1);

-- original food ids and names, preparation wording unchanged

INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (1, 'Apple (with skin)', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (2, 'Banana', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (3, 'Orange', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (4, 'Blueberries', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (5, 'Mango', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (6, 'Pineapple', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (7, 'Strawberries', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (8, 'Avocado', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (9, 'Broccoli', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (10, 'Carrot', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (11, 'Spinach', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (12, 'Tomato', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (13, 'Zucchini', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (14, 'Cauliflower', NULL, 1);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (15, 'Potato (skin on)', NULL, 3);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (16, 'Sweet potato', NULL, 3);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (17, 'Chicken breast', NULL, 4);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (18, 'Chicken thigh', NULL, 4);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (19, 'Ground beef (90% lean)', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (20, 'Turkey breast', NULL, 4);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (21, 'Pork chop', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (22, 'Salmon', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (23, 'Shrimp', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (24, 'Cod', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (25, 'Tuna (canned in water)', NULL, 5);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (26, 'Black beans', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (27, 'Chickpeas', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (28, 'Lentils', NULL, 2);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (29, 'Almonds', NULL, 6);
INSERT INTO Food (FoodID, Name, Description, PreparationID)
VALUES (30, 'Walnuts', NULL, 6);

-- supplied category and broad group, two memberships per food

INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (1, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (1, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (2, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (2, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (3, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (3, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (4, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (4, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (5, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (5, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (6, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (6, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (7, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (7, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (8, 3);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (8, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (9, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (9, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (10, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (10, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (11, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (11, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (12, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (12, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (13, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (13, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (14, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (14, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (15, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (15, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (16, 4);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (16, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (17, 5);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (17, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (18, 5);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (18, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (19, 5);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (19, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (20, 5);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (20, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (21, 5);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (21, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (22, 6);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (22, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (23, 6);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (23, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (24, 6);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (24, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (25, 6);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (25, 2);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (26, 7);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (26, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (27, 7);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (27, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (28, 7);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (28, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (29, 8);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (29, 1);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (30, 8);
INSERT INTO BELONGSTO (FoodID, CategoryID)
VALUES (30, 1);

-- supplied fdc ids kept in source record reference
-- carbohydrates include sugar and fiber, no adding them again

INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (1, 0.1, '1750341', 1, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (2, 14.8, '1750341', 1, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (3, 0.1, '1750341', 1, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (4, 52, '1750341', 1, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (5, 2.1, '1750341', 1, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (6, 11.8, '1750341', 1, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (7, 0, '1750341', 1, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (8, 106, '1750341', 1, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (9, 7, '1750341', 1, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (10, 5, '1750341', 1, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (11, 1.1, '173944', 2, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (12, 22.8, '173944', 2, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (13, 0.3, '173944', 2, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (14, 89, '173944', 2, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (15, 2.6, '173944', 2, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (16, 12.2, '173944', 2, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (17, 0.1, '173944', 2, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (18, 1, '173944', 2, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (19, 358, '173944', 2, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (20, 5, '173944', 2, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (21, 27, '173944', 2, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (22, 8.7, '173944', 2, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (23, 0.9, '169097', 3, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (24, 11.8, '169097', 3, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (25, 0.1, '169097', 3, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (26, 47, '169097', 3, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (27, 2.4, '169097', 3, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (28, 9.3, '169097', 3, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (29, 0.0, '169097', 3, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (30, 0, '169097', 3, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (31, 181, '169097', 3, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (32, 40, '169097', 3, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (33, 10, '169097', 3, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (34, 53.2, '169097', 3, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (35, 0.7, '2346411', 4, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (36, 14.6, '2346411', 4, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (37, 0.3, '2346411', 4, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (38, 57, '2346411', 4, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (39, 2.4, '2346411', 4, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (40, 0, '2346411', 4, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (41, 86, '2346411', 4, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (42, 12, '2346411', 4, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (43, 6, '2346411', 4, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (44, 8.1, '2346411', 4, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (45, 0.8, '169910', 5, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (46, 15.0, '169910', 5, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (47, 0.4, '169910', 5, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (48, 60, '169910', 5, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (49, 1.6, '169910', 5, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (50, 13.7, '169910', 5, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (51, 0.1, '169910', 5, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (52, 1, '169910', 5, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (53, 168, '169910', 5, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (54, 11, '169910', 5, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (55, 10, '169910', 5, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (56, 36.4, '169910', 5, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (57, 0.5, '2346398', 6, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (58, 14.1, '2346398', 6, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (59, 0.2, '2346398', 6, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (60, 50, '2346398', 6, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (61, 0.9, '2346398', 6, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (62, 0, '2346398', 6, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (63, 137, '2346398', 6, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (64, 12, '2346398', 6, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (65, 13, '2346398', 6, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (66, 58.6, '2346398', 6, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (67, 0.6, '2346409', 7, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (68, 8.0, '2346409', 7, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (69, 0.2, '2346409', 7, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (70, 32, '2346409', 7, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (71, 2.0, '2346409', 7, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (72, 0, '2346409', 7, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (73, 161, '2346409', 7, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (74, 17, '2346409', 7, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (75, 13, '2346409', 7, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (76, 59.6, '2346409', 7, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (77, 2.0, '171705', 8, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (78, 8.5, '171705', 8, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (79, 14.7, '171705', 8, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (80, 160, '171705', 8, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (81, 6.7, '171705', 8, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (82, 0.7, '171705', 8, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (83, 2.1, '171705', 8, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (84, 7, '171705', 8, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (85, 485, '171705', 8, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (86, 12, '171705', 8, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (87, 29, '171705', 8, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (88, 10.0, '171705', 8, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (89, 2.4, '169967', 9, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (90, 7.2, '169967', 9, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (91, 0.4, '169967', 9, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (92, 35, '169967', 9, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (93, 3.3, '169967', 9, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (94, 1.4, '169967', 9, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (95, 0.1, '169967', 9, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (96, 41, '169967', 9, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (97, 293, '169967', 9, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (98, 40, '169967', 9, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (99, 21, '169967', 9, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (100, 64.9, '169967', 9, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (101, 0.9, '170393', 10, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (102, 9.6, '170393', 10, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (103, 0.2, '170393', 10, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (104, 41, '170393', 10, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (105, 2.8, '170393', 10, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (106, 4.7, '170393', 10, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (107, 0.0, '170393', 10, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (108, 69, '170393', 10, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (109, 320, '170393', 10, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (110, 33, '170393', 10, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (111, 12, '170393', 10, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (112, 5.9, '170393', 10, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (113, 2.9, '168462', 11, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (114, 3.6, '168462', 11, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (115, 0.4, '168462', 11, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (116, 23, '168462', 11, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (117, 2.2, '168462', 11, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (118, 0.4, '168462', 11, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (119, 0.1, '168462', 11, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (120, 79, '168462', 11, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (121, 558, '168462', 11, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (122, 99, '168462', 11, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (123, 79, '168462', 11, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (124, 28.1, '168462', 11, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (125, 0.9, '170457', 12, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (126, 3.9, '170457', 12, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (127, 0.2, '170457', 12, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (128, 18, '170457', 12, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (129, 1.2, '170457', 12, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (130, 2.6, '170457', 12, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (131, 0.0, '170457', 12, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (132, 5, '170457', 12, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (133, 237, '170457', 12, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (134, 10, '170457', 12, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (135, 11, '170457', 12, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (136, 13.7, '170457', 12, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (137, 1.2, '169291', 13, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (138, 3.1, '169291', 13, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (139, 0.3, '169291', 13, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (140, 17, '169291', 13, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (141, 1.0, '169291', 13, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (142, 2.5, '169291', 13, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (143, 0.1, '169291', 13, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (144, 8, '169291', 13, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (145, 261, '169291', 13, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (146, 16, '169291', 13, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (147, 18, '169291', 13, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (148, 17.9, '169291', 13, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (149, 1.6, '2685573', 14, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (150, 4.7, '2685573', 14, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (151, 0.2, '2685573', 14, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (152, 25, '2685573', 14, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (153, 1.9, '2685573', 14, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (154, 20, '2685573', 14, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (155, 274, '2685573', 14, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (156, 20, '2685573', 14, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (157, 14, '2685573', 14, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (158, 67.1, '2685573', 14, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (159, 2.5, '170093', 15, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (160, 21.1, '170093', 15, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (161, 0.1, '170093', 15, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (162, 93, '170093', 15, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (163, 2.2, '170093', 15, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (164, 1.2, '170093', 15, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (165, 0.0, '170093', 15, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (166, 10, '170093', 15, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (167, 535, '170093', 15, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (168, 15, '170093', 15, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (169, 28, '170093', 15, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (170, 9.6, '170093', 15, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (171, 2.0, '170134', 16, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (172, 20.7, '170134', 16, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (173, 0.1, '170134', 16, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (174, 90, '170134', 16, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (175, 3.3, '170134', 16, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (176, 6.5, '170134', 16, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (177, 0.1, '170134', 16, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (178, 246, '170134', 16, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (179, 475, '170134', 16, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (180, 38, '170134', 16, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (181, 27, '170134', 16, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (182, 19.6, '170134', 16, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (183, 31.0, '171477', 17, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (184, 0.0, '171477', 17, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (185, 3.6, '171477', 17, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (186, 165, '171477', 17, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (187, 0.0, '171477', 17, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (188, 0.0, '171477', 17, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (189, 1.0, '171477', 17, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (190, 74, '171477', 17, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (191, 256, '171477', 17, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (192, 15, '171477', 17, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (193, 29, '171477', 17, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (194, 0.0, '171477', 17, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (195, 24.8, '172388', 18, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (196, 0.0, '172388', 18, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (197, 8.2, '172388', 18, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (198, 179, '172388', 18, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (199, 0.0, '172388', 18, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (200, 0.0, '172388', 18, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (201, 2.3, '172388', 18, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (202, 106, '172388', 18, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (203, 269, '172388', 18, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (204, 9, '172388', 18, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (205, 24, '172388', 18, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (206, 0.0, '172388', 18, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (207, 26.6, '171795', 19, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (208, 0.0, '171795', 19, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (209, 11.1, '171795', 19, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (210, 214, '171795', 19, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (211, 0.0, '171795', 19, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (212, 0.0, '171795', 19, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (213, 4.4, '171795', 19, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (214, 61, '171795', 19, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (215, 300, '171795', 19, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (216, 13, '171795', 19, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (217, 21, '171795', 19, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (218, 0.0, '171795', 19, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (219, 30.1, '171496', 20, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (220, 0.0, '171496', 20, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (221, 2.1, '171496', 20, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (222, 147, '171496', 20, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (223, 0.0, '171496', 20, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (224, 0.0, '171496', 20, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (225, 0.6, '171496', 20, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (226, 99, '171496', 20, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (227, 249, '171496', 20, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (228, 9, '171496', 20, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (229, 32, '171496', 20, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (230, 0.0, '171496', 20, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (231, 26.6, '167841', 21, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (232, 0.0, '167841', 21, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (233, 9.1, '167841', 21, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (234, 196, '167841', 21, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (235, 0.0, '167841', 21, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (236, 0.0, '167841', 21, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (237, 3.2, '167841', 21, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (238, 44, '167841', 21, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (239, 357, '167841', 21, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (240, 7, '167841', 21, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (241, 26, '167841', 21, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (242, 0.0, '167841', 21, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (243, 22.1, '175168', 22, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (244, 0.0, '175168', 22, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (245, 12.3, '175168', 22, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (246, 206, '175168', 22, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (247, 0.0, '175168', 22, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (248, 0.0, '175168', 22, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (249, 2.4, '175168', 22, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (250, 61, '175168', 22, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (251, 384, '175168', 22, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (252, 15, '175168', 22, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (253, 30, '175168', 22, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (254, 3.7, '175168', 22, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (255, 24.0, '175180', 23, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (256, 0.2, '175180', 23, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (257, 0.3, '175180', 23, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (258, 99, '175180', 23, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (259, 0.0, '175180', 23, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (260, 0.1, '175180', 23, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (261, 111, '175180', 23, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (262, 259, '175180', 23, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (263, 70, '175180', 23, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (264, 39, '175180', 23, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (265, 20.4, '175178', 24, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (266, 0.0, '175178', 24, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (267, 0.2, '175178', 24, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (268, 84, '175178', 24, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (269, 0.0, '175178', 24, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (270, 0.1, '175178', 24, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (271, 134, '175178', 24, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (272, 372, '175178', 24, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (273, 17, '175178', 24, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (274, 35, '175178', 24, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (275, 25.5, '171986', 25, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (276, 0.0, '171986', 25, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (277, 0.8, '171986', 25, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (278, 116, '171986', 25, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (279, 0.0, '171986', 25, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (280, 0.0, '171986', 25, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (281, 0.2, '171986', 25, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (282, 50, '171986', 25, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (283, 237, '171986', 25, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (284, 11, '171986', 25, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (285, 27, '171986', 25, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (286, 0.0, '171986', 25, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (287, 8.9, '173735', 26, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (288, 23.7, '173735', 26, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (289, 0.5, '173735', 26, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (290, 132, '173735', 26, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (291, 8.7, '173735', 26, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (292, 0.3, '173735', 26, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (293, 0.1, '173735', 26, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (294, 1, '173735', 26, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (295, 355, '173735', 26, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (296, 27, '173735', 26, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (297, 70, '173735', 26, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (298, 0.0, '173735', 26, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (299, 8.9, '173757', 27, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (300, 27.4, '173757', 27, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (301, 2.6, '173757', 27, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (302, 164, '173757', 27, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (303, 7.6, '173757', 27, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (304, 4.8, '173757', 27, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (305, 0.3, '173757', 27, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (306, 7, '173757', 27, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (307, 291, '173757', 27, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (308, 49, '173757', 27, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (309, 48, '173757', 27, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (310, 1.3, '173757', 27, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (311, 9.0, '172421', 28, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (312, 20.1, '172421', 28, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (313, 0.4, '172421', 28, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (314, 116, '172421', 28, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (315, 7.9, '172421', 28, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (316, 1.8, '172421', 28, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (317, 0.1, '172421', 28, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (318, 2, '172421', 28, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (319, 369, '172421', 28, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (320, 19, '172421', 28, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (321, 36, '172421', 28, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (322, 1.5, '172421', 28, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (323, 21.1, '170567', 29, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (324, 21.6, '170567', 29, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (325, 49.9, '170567', 29, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (326, 579, '170567', 29, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (327, 12.5, '170567', 29, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (328, 4.3, '170567', 29, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (329, 3.8, '170567', 29, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (330, 1, '170567', 29, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (331, 733, '170567', 29, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (332, 269, '170567', 29, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (333, 270, '170567', 29, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (334, 0.0, '170567', 29, 12, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (335, 15.2, '170187', 30, 1, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (336, 13.7, '170187', 30, 2, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (337, 65.2, '170187', 30, 3, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (338, 654, '170187', 30, 4, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (339, 6.7, '170187', 30, 5, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (340, 2.6, '170187', 30, 6, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (341, 6.1, '170187', 30, 7, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (342, 2, '170187', 30, 8, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (343, 441, '170187', 30, 9, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (344, 98, '170187', 30, 10, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (345, 158, '170187', 30, 11, 1);
INSERT INTO NutritionMeasurement (MeasurementID, ValuePer100g, SourceRecordReference, FoodID, NutrientID, SourceID)
VALUES (346, 1.3, '170187', 30, 12, 1);

-- one example serving per supplied food, no extra portions invented

INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (1, '1 medium apple', 182, '1750341', 1, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (2, '1 medium banana', 118, '173944', 2, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (3, '1 medium orange', 131, '169097', 3, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (4, '1 cup', 148, '2346411', 4, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (5, '1 cup', 165, '169910', 5, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (6, '1 cup', 165, '2346398', 6, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (7, '1 cup', 152, '2346409', 7, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (8, '1/2 avocado', 100, '171705', 8, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (9, '1 cup', 91, '169967', 9, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (10, '1 medium carrot', 61, '170393', 10, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (11, '1 cup', 30, '168462', 11, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (12, '1 medium tomato', 123, '170457', 12, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (13, '1 medium zucchini', 196, '169291', 13, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (14, '1 cup', 107, '2685573', 14, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (15, '1 medium potato', 173, '170093', 15, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (16, '1 medium sweet potato', 150, '170134', 16, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (17, '3 oz', 85, '171477', 17, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (18, '1 thigh', 111, '172388', 18, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (19, '3 oz', 85, '171795', 19, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (20, '3 oz', 85, '171496', 20, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (21, '1 chop', 145, '167841', 21, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (22, '3 oz', 85, '175168', 22, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (23, '3 oz', 85, '175180', 23, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (24, '3 oz', 85, '175178', 24, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (25, '1 can', 142, '171986', 25, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (26, '1 cup', 172, '173735', 26, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (27, '1 cup', 164, '173757', 27, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (28, '1 cup', 198, '172421', 28, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (29, '1 oz', 28, '170567', 29, 2);
INSERT INTO ServingSize (ServingID, PortionLabel, GramWeight, SourceRecordReference, FoodID, SourceID)
VALUES (30, '1 oz', 28, '170187', 30, 2);
