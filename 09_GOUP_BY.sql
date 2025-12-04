SELECT 
    category_code, COUNT(category_code), SUM(category_code)
FROM
    tbl_menu
GROUP BY category_code;

SELECT 
    category_code,
    COUNT(*)
FROM
    tbl_menu
GROUP BY category_code;

SELECT 
    category_code,
    SUM(menu_price)
FROM
    tbl_menu
GROUP BY category_code;

SELECT 
    category_code,
    AVG(menu_price)
FROM
    tbl_menu
GROUP BY category_code;

SELECT 
    menu_price,
    category_code
FROM
    tbl_menu
GROUP BY 
    menu_price,
    category_code;

SELECT 
    menu_price,
    category_code
FROM
    tbl_menu
GROUP BY 
    menu_price,
    category_code
HAVING 
    category_code >= 5 AND category_code <= 8;

SELECT CATEGORY_CODE 
     , SUM(MENU_PRICE)
  FROM TBL_MENU 
 GROUP BY CATEGORY_CODE 
  WITH ROLLUP;

SELECT 
    menu_price,
    category_code,
    SUM(menu_price)
FROM
    tbl_menu
GROUP BY 
    menu_price,
    category_code
WITH ROLLUP;