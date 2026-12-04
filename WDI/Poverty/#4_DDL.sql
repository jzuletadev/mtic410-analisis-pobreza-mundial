-- #4 Erick Morales Pro_BI_Mundo
USE bi_mundo;

CREATE TABLE IF NOT EXISTS povertyHeadcount (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    poverty_ratio DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS extremePovertyRatio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    extreme_poverty_ratio DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS povertyLmicRatio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    poverty_lmic_ratio DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS giniIndex (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    gini_index DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS incomeGrowthRate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    income_growth_rate DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS povertyGap685 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    poverty_gap_685 DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);


CREATE TABLE IF NOT EXISTS incomeShareLowest10 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    income_share_lowest_10 DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS surveyMeanIncome (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    survey_mean_income DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS incomeShareHighest10 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    income_share_highest_10 DECIMAL(10, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);