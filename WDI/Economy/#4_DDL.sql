-- #4 Erick Morales Pro_BI_Mundo
USE bi_mundo;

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