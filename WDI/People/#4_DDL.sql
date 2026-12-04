-- #4 Erick Morales Pro_BI_Mundo
USE bi_mundo;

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