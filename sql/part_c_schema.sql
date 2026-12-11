-- part c: table setup
-- empty database first, run once
-- ids listed directly, same as lecture examples

CREATE TABLE FoodCategory (
    CategoryID INTEGER,
    Name VARCHAR(80) NOT NULL,
    Description VARCHAR(250),
    ParentCategoryID INTEGER,
    PRIMARY KEY (CategoryID),
    UNIQUE (Name),
    FOREIGN KEY (ParentCategoryID) REFERENCES FoodCategory(CategoryID),
    CHECK (Name <> ''),
    CHECK (ParentCategoryID <> CategoryID)
);

CREATE TABLE PreparationMethod (
    PreparationID INTEGER,
    Method VARCHAR(40) NOT NULL,
    PRIMARY KEY (PreparationID),
    UNIQUE (Method),
    CHECK (Method <> '')
);

CREATE TABLE NUTRIENT (
    NutrientID INTEGER,
    Name VARCHAR(40) NOT NULL,
    Unit VARCHAR(10) NOT NULL,
    PRIMARY KEY (NutrientID),
    UNIQUE (Name),
    CHECK (Name <> ''),
    CHECK (Unit IN ('g', 'mg', 'kcal'))
);

CREATE TABLE DataSource (
    SourceID INTEGER,
    Title VARCHAR(150) NOT NULL,
    Publisher VARCHAR(100) NOT NULL,
    Citation VARCHAR(500) NOT NULL,
    AccessDate DATE NOT NULL,
    PRIMARY KEY (SourceID),
    CHECK (Title <> ''),
    CHECK (Publisher <> ''),
    CHECK (Citation <> '')
);

-- food name includes variation, preparation kept separate

CREATE TABLE Food (
    FoodID INTEGER,
    Name VARCHAR(100) NOT NULL,
    Description VARCHAR(250),
    PreparationID INTEGER NOT NULL,
    PRIMARY KEY (FoodID),
    UNIQUE (Name, PreparationID),
    FOREIGN KEY (PreparationID) REFERENCES PreparationMethod(PreparationID),
    CHECK (Name <> '')
);

-- both ids together, one pair only

CREATE TABLE BELONGSTO (
    FoodID INTEGER,
    CategoryID INTEGER,
    PRIMARY KEY (FoodID, CategoryID),
    FOREIGN KEY (FoodID) REFERENCES Food(FoodID) ON DELETE CASCADE,
    FOREIGN KEY (CategoryID) REFERENCES FoodCategory(CategoryID)
);

-- values per 100 grams, one value for each food and nutrient
-- missing value: no measurement row, not zero

CREATE TABLE NutritionMeasurement (
    MeasurementID INTEGER,
    ValuePer100g REAL NOT NULL,
    SourceRecordReference VARCHAR(150) NOT NULL,
    FoodID INTEGER NOT NULL,
    NutrientID INTEGER NOT NULL,
    SourceID INTEGER NOT NULL,
    PRIMARY KEY (MeasurementID),
    UNIQUE (FoodID, NutrientID),
    FOREIGN KEY (FoodID) REFERENCES Food(FoodID) ON DELETE CASCADE,
    FOREIGN KEY (NutrientID) REFERENCES NUTRIENT(NutrientID),
    FOREIGN KEY (SourceID) REFERENCES DataSource(SourceID),
    CHECK (ValuePer100g >= 0),
    CHECK (SourceRecordReference <> '')
);

-- serving weight from source, nutrition calculated later

CREATE TABLE ServingSize (
    ServingID INTEGER,
    PortionLabel VARCHAR(100) NOT NULL,
    GramWeight REAL NOT NULL,
    SourceRecordReference VARCHAR(150) NOT NULL,
    FoodID INTEGER NOT NULL,
    SourceID INTEGER NOT NULL,
    PRIMARY KEY (ServingID),
    UNIQUE (FoodID, PortionLabel),
    FOREIGN KEY (FoodID) REFERENCES Food(FoodID) ON DELETE CASCADE,
    FOREIGN KEY (SourceID) REFERENCES DataSource(SourceID),
    CHECK (GramWeight > 0),
    CHECK (PortionLabel <> ''),
    CHECK (SourceRecordReference <> '')
);

-- primary keys and unique keys already indexed
-- small sample now, extra indexes later if needed
-- category needed for every food, check when food added or changed
-- longer category cycles: check parent chain before change
