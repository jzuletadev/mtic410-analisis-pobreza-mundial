-- #4 Erick Morales Pro_BI_Mundo

CREATE DATABASE IF NOT EXISTS bi_mundo;

USE bi_mundo;

CREATE TABLE IF NOT EXISTS country (
    country_code CHAR(3) PRIMARY KEY,
    country_name VARCHAR(255) NOT NULL,
    region VARCHAR(255),
    income_group VARCHAR(50)
);

-- POVERTY AND INEQUALITY --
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

-- PEOPLE --
CREATE TABLE IF NOT EXISTS birthRate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    birth_rate DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS deathRate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    death_rate DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS fertilityRate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    fertility_rate DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS lifeExpectancyFemale (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    life_expectancy_female DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS lifeExpectancyMale (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    life_expectancy_male DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS populationGrowth (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    population_growth DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS trafficMortality (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    traffic_mortality DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS schoolEnrollmentParity (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    school_enrollment_parity DECIMAL(10, 5),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS tertiaryEnrollment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    tertiary_enrollment DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS youngDependencyRatio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    young_dependency_ratio DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS industryEmployment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    industry_employment DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS agricultureEmployment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    agriculture_employment DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS youthLiteracyRate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    youth_literacy_rate DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

-- ECONOMY --
CREATE TABLE IF NOT EXISTS importsGrowth (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    imports_growth DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS gdpCurrentUSD (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    gdp_current_usd DECIMAL(20, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS gdpGrowth (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    gdp_growth DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS exportsGrowth (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    exports_growth DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);


CREATE TABLE IF NOT EXISTS agricultureGrowth (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    agriculture_growth DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS industryValueAdded (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    industry_value_added DECIMAL(15, 2),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS totalPopulation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    total_population BIGINT,
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);

CREATE TABLE IF NOT EXISTS grossSavings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_code CHAR(3),
    year YEAR,
    gross_savings DECIMAL(10, 3),
    FOREIGN KEY (country_code) REFERENCES country(country_code)
);