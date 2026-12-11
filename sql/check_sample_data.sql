-- run after parts c and d
-- select queries only, no changes

-- query 1: row counts

SELECT 'FoodCategory' AS TableName, COUNT(*) AS RowCount FROM FoodCategory
UNION
SELECT 'PreparationMethod', COUNT(*) FROM PreparationMethod
UNION
SELECT 'NUTRIENT', COUNT(*) FROM NUTRIENT
UNION
SELECT 'DataSource', COUNT(*) FROM DataSource
UNION
SELECT 'Food', COUNT(*) FROM Food
UNION
SELECT 'BELONGSTO', COUNT(*) FROM BELONGSTO
UNION
SELECT 'NutritionMeasurement', COUNT(*) FROM NutritionMeasurement
UNION
SELECT 'ServingSize', COUNT(*) FROM ServingSize
ORDER BY TableName;

-- query 2: meat and poultry protein, tables joined

SELECT F.FoodID, F.Name, P.Method, M.ValuePer100g, N.Unit
FROM Food F, PreparationMethod P, BELONGSTO B, FoodCategory C,
     NutritionMeasurement M, NUTRIENT N
WHERE F.PreparationID = P.PreparationID
  AND F.FoodID = B.FoodID
  AND B.CategoryID = C.CategoryID
  AND F.FoodID = M.FoodID
  AND M.NutrientID = N.NutrientID
  AND C.Name = 'Meat & Poultry'
  AND N.Name = 'Protein'
ORDER BY F.FoodID;

-- query 3: chicken breast serving, units kept separate

SELECT N.Name, N.Unit, S.PortionLabel, S.GramWeight,
       M.ValuePer100g * S.GramWeight / 100 AS ServingValue
FROM ServingSize S, NutritionMeasurement M, NUTRIENT N
WHERE S.FoodID = M.FoodID
  AND M.NutrientID = N.NutrientID
  AND S.FoodID = 17
ORDER BY N.NutrientID;

-- query 4: average protein by category, known values only

SELECT C.Name, COUNT(*) AS KnownProteinCount,
       AVG(M.ValuePer100g) AS AverageProtein
FROM FoodCategory C, BELONGSTO B, NutritionMeasurement M, NUTRIENT N
WHERE C.CategoryID = B.CategoryID
  AND B.FoodID = M.FoodID
  AND M.NutrientID = N.NutrientID
  AND N.Name = 'Protein'
GROUP BY C.CategoryID, C.Name
ORDER BY C.Name;

-- query 5: meat and poultry above category average protein

SELECT F.FoodID, F.Name, P.Method, M.ValuePer100g
FROM Food F, PreparationMethod P, BELONGSTO B, FoodCategory C,
     NutritionMeasurement M, NUTRIENT N
WHERE F.PreparationID = P.PreparationID
  AND F.FoodID = B.FoodID
  AND B.CategoryID = C.CategoryID
  AND F.FoodID = M.FoodID
  AND M.NutrientID = N.NutrientID
  AND C.Name = 'Meat & Poultry'
  AND N.Name = 'Protein'
  AND M.ValuePer100g > (
      SELECT AVG(M2.ValuePer100g)
      FROM NutritionMeasurement M2, NUTRIENT N2, BELONGSTO B2, FoodCategory C2
      WHERE M2.NutrientID = N2.NutrientID
        AND M2.FoodID = B2.FoodID
        AND B2.CategoryID = C2.CategoryID
        AND C2.Name = 'Meat & Poultry'
        AND N2.Name = 'Protein'
  )
ORDER BY F.FoodID;

-- query 6: protein at least 20, fat at most 5

SELECT F.FoodID, F.Name, P.Method,
       MP.ValuePer100g AS Protein, MF.ValuePer100g AS Fat
FROM Food F, PreparationMethod P,
     NutritionMeasurement MP, NutritionMeasurement MF,
     NUTRIENT NP, NUTRIENT NF
WHERE F.PreparationID = P.PreparationID
  AND F.FoodID = MP.FoodID
  AND F.FoodID = MF.FoodID
  AND MP.NutrientID = NP.NutrientID
  AND MF.NutrientID = NF.NutrientID
  AND NP.Name = 'Protein'
  AND NF.Name = 'Total fat'
  AND MP.ValuePer100g >= 20
  AND MF.ValuePer100g <= 5
ORDER BY F.FoodID;

-- query 7: protein highest first

SELECT F.FoodID, F.Name, P.Method, M.ValuePer100g
FROM Food F, PreparationMethod P, NutritionMeasurement M, NUTRIENT N
WHERE F.PreparationID = P.PreparationID
  AND F.FoodID = M.FoodID
  AND M.NutrientID = N.NutrientID
  AND N.Name = 'Protein'
ORDER BY M.ValuePer100g DESC, F.FoodID;

-- query 8: missing some values, compare with all 12 metrics

SELECT F.FoodID, F.Name, COUNT(M.NutrientID) AS ValuesEntered
FROM Food F LEFT JOIN NutritionMeasurement M ON F.FoodID = M.FoodID
GROUP BY F.FoodID, F.Name
HAVING COUNT(M.NutrientID) < (SELECT COUNT(*) FROM NUTRIENT)
ORDER BY F.FoodID;

-- query 9: missing serving, supplied data should give no rows

SELECT F.FoodID, F.Name
FROM Food F
WHERE NOT EXISTS (
    SELECT * FROM ServingSize S WHERE S.FoodID = F.FoodID
);

-- query 10: empty categories, supplied data should give no rows

SELECT C.Name
FROM FoodCategory C LEFT JOIN BELONGSTO B ON C.CategoryID = B.CategoryID
WHERE B.FoodID IS NULL;

-- query 11: child and parent categories

SELECT Child.Name AS ChildCategory, Parent.Name AS ParentCategory
FROM FoodCategory Child, FoodCategory Parent
WHERE Child.ParentCategoryID = Parent.CategoryID
ORDER BY Child.CategoryID;

-- query 12: food without category, should be empty

SELECT F.FoodID, F.Name
FROM Food F
WHERE NOT EXISTS (
    SELECT * FROM BELONGSTO B WHERE B.FoodID = F.FoodID
);
