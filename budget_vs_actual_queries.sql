WITH jan_driver AS (
    SELECT
        a.Account,
        a.Category,
        a.Department,
        a.Jan - b.Jan AS Variance_Jan,
        CASE
            WHEN a.Category = 'Revenue' THEN a.Jan - b.Jan
            ELSE -1 * (a.Jan - b.Jan)
        END AS Profit_Impact_Jan
    FROM actuals_variance a
    INNER JOIN budget_variance b
        ON a.Account = b.Account
)
SELECT TOP 1
    Account,
    Category,
    Department,
    Variance_Jan,
    Profit_Impact_Jan
FROM jan_driver
ORDER BY Profit_Impact_Jan ASC;

WITH jan_driver AS (
    SELECT
        a.Account,
        a.Category,
        a.Department,
        a.Jan - b.Jan AS Variance_Jan,
        CASE
            WHEN a.Category = 'Revenue' THEN a.Jan - b.Jan
            ELSE -1 * (a.Jan - b.Jan)
        END AS Profit_Impact_Jan
    FROM actuals_variance a
    INNER JOIN budget_variance b
        ON a.Account = b.Account
)
SELECT TOP 1
    Account,
    Category,
    Department,
    Variance_Jan,
    Profit_Impact_Jan
FROM jan_driver
ORDER BY Profit_Impact_Jan DESC;

SELECT
    a.Account,
    a.Category,
    a.Department,
    a.Jan - b.Jan AS Variance_Jan,
    CASE
        WHEN a.Category = 'Revenue' THEN a.Jan - b.Jan
        ELSE -1 * (a.Jan - b.Jan)
    END AS Profit_Impact_Jan
FROM actuals_variance a
INNER JOIN budget_variance b
    ON a.Account = b.Account
ORDER BY a.Account;

SELECT
    a.Department,
    SUM(b.Jan) AS Budget_Jan,
    SUM(a.Jan) AS Actual_Jan,
    SUM(a.Jan - b.Jan) AS Variance_Jan
FROM actuals_variance a
INNER JOIN budget_variance b
    ON a.Account = b.Account
GROUP BY a.Department
ORDER BY a.Department;

SELECT
    a.Category,
    SUM(b.Jan) AS Budget_Jan,
    SUM(a.Jan) AS Actual_Jan,
    SUM(a.Jan - b.Jan) AS Variance_Jan
FROM actuals_variance a
INNER JOIN budget_variance b
    ON a.Account = b.Account
GROUP BY a.Category
ORDER BY a.Category;

SELECT
    a.Account,
    a.Category,
    a.Department,

    b.Jan AS Budget_Jan,
    a.Jan AS Actual_Jan,
    a.Jan - b.Jan AS Variance_Jan,

    b.Feb AS Budget_Feb,
    a.Feb AS Actual_Feb,
    a.Feb - b.Feb AS Variance_Feb,

    b.Mar AS Budget_Mar,
    a.Mar AS Actual_Mar,
    a.Mar - b.Mar AS Variance_Mar,

    b.Apr AS Budget_Apr,
    a.Apr AS Actual_Apr,
    a.Apr - b.Apr AS Variance_Apr,

    b.May AS Budget_May,
    a.May AS Actual_May,
    a.May - b.May AS Variance_May,

    b.Jun AS Budget_Jun,
    a.Jun AS Actual_Jun,
    a.Jun - b.Jun AS Variance_Jun,

    b.Jul AS Budget_Jul,
    a.Jul AS Actual_Jul,
    a.Jul - b.Jul AS Variance_Jul,

    b.Aug AS Budget_Aug,
    a.Aug AS Actual_Aug,
    a.Aug - b.Aug AS Variance_Aug,

    b.Sep AS Budget_Sep,
    a.Sep AS Actual_Sep,
    a.Sep - b.Sep AS Variance_Sep,

    b.Oct AS Budget_Oct,
    a.Oct AS Actual_Oct,
    a.Oct - b.Oct AS Variance_Oct,

    b.Nov AS Budget_Nov,
    a.Nov AS Actual_Nov,
    a.Nov - b.Nov AS Variance_Nov,

    b.Dec AS Budget_Dec,
    a.Dec AS Actual_Dec,
    a.Dec - b.Dec AS Variance_Dec
FROM actuals_variance a
INNER JOIN budget_variance b
    ON a.Account = b.Account
ORDER BY a.Account;

SELECT
    a.Account,
    a.Category,
    a.Department,
    b.Jan AS Budget_Jan,
    a.Jan AS Actual_Jan,
    a.Jan - b.Jan AS Variance_Jan
FROM actuals_variance a
INNER JOIN budget_variance b
    ON a.Account = b.Account
ORDER BY a.Account;
