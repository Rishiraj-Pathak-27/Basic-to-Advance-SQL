-- World Layoffs Data Cleaning

CREATE DATABASE IF NOT EXISTS world_layoffs;
USE world_layoffs;

SELECT *
FROM layoffs_raw;

SELECT COUNT(*) 
FROM layoffs_raw;

ALTER TABLE layoffs
RENAME TO layoffs_raw;

-- Steps to Clean the Data
# 1. Remove Duplicates
# 2. Standardize Data
# 3. Null or blank Values
# 4. Remove Any Columns
# 5. 

-- while cleaning the dataset we must need to create staging schemas to store the data that is cleaned
-- we will create layoffs_staging table to copy all the layoffs_raw data

-- empty table creation with same columns as that in the layoffs_raw
CREATE TABLE layoffs_staging
LIKE layoffs_raw;

SELECT *
FROM layoffs_staging;

-- data copying from layoffs_raw to layoffs_staging
INSERT INTO layoffs_staging
SELECT *
FROM layoffs_raw;

-- ------------------------------------------------------------------------------------

# Step 1) Remove Duplicates

-- 1st we have provided a no. by partitioning it by all the attributes 
SELECT ls.*,
	   ROW_NUMBER() OVER(
					PARTITION BY ls.company, ls.location, ls.industry, ls.total_laid_off, ls.percentage_laid_off, `date`, ls.stage, ls.country, ls.funds_raised_millions
                    ) AS Srno
FROM layoffs_staging ls;


-- using a cte we will check how many srnos > 1.
WITH duplicate_cte
AS
(SELECT ls.*,
	   ROW_NUMBER() OVER(
					PARTITION BY ls.company, ls.location, ls.industry, ls.total_laid_off, ls.percentage_laid_off, `date`, ls.stage, ls.country, ls.funds_raised_millions
                    ) AS Srno
FROM layoffs_staging ls)
SELECT *
FROM duplicate_cte
WHERE Srno > 1;

-- now we will add this current table into layoffs_staging2 and then from there delete the duplicates

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `Srno` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging2
SELECT ls.*,
	   ROW_NUMBER() OVER(
					PARTITION BY ls.company, ls.location, ls.industry, ls.total_laid_off, ls.percentage_laid_off, `date`, ls.stage, ls.country, ls.funds_raised_millions
                    ) AS Srno
FROM layoffs_staging ls;

SELECT *
FROM layoffs_staging2;

WITH duplicate_cte
AS
(SELECT ls.*,
	   ROW_NUMBER() OVER(
					PARTITION BY ls.company, ls.location, ls.industry, ls.total_laid_off, ls.percentage_laid_off, `date`, ls.stage, ls.country, ls.funds_raised_millions
                    ) AS Srno
FROM layoffs_staging ls)
SELECT *
FROM duplicate_cte
WHERE Srno > 1;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM layoffs_staging2
WHERE Srno > 1;

SET SQL_SAFE_UPDATES = 1;

-- all the duplicates are deleted
SELECT *
FROM layoffs_staging2
WHERE Srno > 1;

-- -----------------------------------------------------------------------------------------------------

# Step 2) Standardizig the Data

-- trimming the whitespaces from company attribute
SELECT DISTINCT(company)
FROM layoffs_staging2;

SELECT company, TRIM(company)
FROM layoffs_staging2;

SET SQL_SAFE_UPDATES = 0;

UPDATE layoffs_staging2
SET company = TRIM(company);

SET SQL_SAFE_UPDATES = 1;

SELECT DISTINCT(company)
FROM layoffs_staging2; 

-- making labels same

SELECT DISTINCT industry
FROM layoffs_staging2
ORDER BY industry;

SELECT *
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';

-- making different 'Crypto%' to 'Crypto' in industry
SET SQL_SAFE_UPDATES = 0;

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- country analysis
-- got '.' after 'United States'

SELECT country
FROM layoffs_staging2
WHERE country LIKE '%.';

-- using TRIM(TRAILING '.' FROM country) we can fix this

SELECT DISTINCT country, 
	   TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY country;

UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE '%.';

SELECT country
FROM layoffs_staging2
WHERE country = 'United States';

-- date column is in text so we will convert that into the date format
SELECT `date`
FROM layoffs_staging2;

-- we will use STR_TO_DATE() function to convert text to DATE where syntax => STR_TO_DATE(attribute, '%m/%d/%Y')

SELECT date,
       STR_TO_DATE(date, '%m/%d/%Y')
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET date = STR_TO_DATE(date, '%m/%d/%Y');

SELECT date
FROM layoffs_staging2;

ALTER TABLE layoffs_staging2
MODIFY date DATE;

# Step 3) Handling Nulls

SELECT *
FROM layoffs_staging2;

-- seeing for industry

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
OR industry = '';

SELECT *
FROM layoffs_staging2
WHERE company = 'Airbnb';

-- as airbnb has one row having unknown industry and one having Travel so we can fill it

SELECT ls1.industry,
	   ls2.industry
FROM layoffs_staging2 ls1
JOIN layoffs_staging2 ls2
ON ls1.company = ls2.company
AND ls1.location = ls2.location
WHERE (ls1.industry IS NULL OR ls1.industry = '') 
AND ls2.industry IS NOT NULL;

-- we will fist make the '' to NULLS

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- now we will replace NULL with the industry having the values

UPDATE layoffs_staging2 ls1
JOIN layoffs_staging2 ls2
ON ls1.company = ls2.company
SET ls1.industry = ls2.industry
WHERE ls1.industry IS NULL
AND ls2.industry IS NOT NULL;

-- for the Bally company remaining

SELECT *
FROM layoffs_staging2
WHERE company LIKE 'Bally%';

-- as there is not row to fill the Bally with null so we will ignore

SELECT *
FROM layoffs_staging2;

-- seeing first total_laid_off and percentage_laid_off we can see there are 361 total nulls in both the attributes that are not useful

SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT COUNT(*) null_count
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- we will remove them

DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT *
FROM layoffs_staging2;

-- removing unncessary Columns

ALTER TABLE layoffs_staging2
DROP COLUMN Srno;

SELECT *
FROM layoffs_staging2;