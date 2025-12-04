use menudb;

-- tbl_menu에서 menu_name만 가져와 보기
SELECT menu_name FROM tbl_menu;


SELECT menu_name 
	 , menu_code 
	 , menu_price
  FROM tbl_menu;

SELECT * 
  FROM tbl_menu tm ;
  

SELECT 
    menu_name, 
    menu_price, 
    orderable_status
FROM
    tbl_menu
WHERE
    orderable_status = 'Y';

SELECT 
    menu_name, 
    menu_price, 
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price = 13000;


SELECT 
    menu_name, 
    menu_price, 
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price <= 10000;


SELECT 
    menu_code,
    menu_name, 
    orderable_status
FROM
    tbl_menu
WHERE
--     orderable_status <> 'Y';
    orderable_status != 'Y';

SELECT 
    menu_code, 
    menu_name, 
    menu_price
FROM
    tbl_menu
WHERE 
    menu_price > 20000;

SELECT 
    menu_code, 
    menu_name, 
    menu_price
FROM
    tbl_menu
WHERE 
    menu_price <= 20000;


SELECT 1 AND 1;
SELECT 1 AND 0, 0 AND 1, 0 AND 0, 0 AND NULL;
SELECT 1 AND NULL, NULL AND NULL;

SELECT 
    menu_name, 
    menu_price, 
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    orderable_status = 'Y' AND
    category_code = 10;


SELECT 
    menu_code, 
    menu_name, 
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price > 5000 AND 
    category_code = 10;


SELECT 1 OR 1, 1 OR 0, 0 OR 1;
SELECT 0 OR 0;
SELECT 1 OR NULL, 0 OR NULL, NULL or NULL;


SELECT 
    menu_name, 
    menu_price, 
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    orderable_status = 'Y' OR
    category_code = 10
ORDER BY 
    category_code;


SELECT 
    menu_code, 
    menu_name, 
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price > 5000 OR
    category_code = 10;


SELECT 1 OR 0 AND 0;
SELECT (1 OR 0) AND 0;

SELECT 
    menu_code, 
    menu_name, 
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 4 OR
    menu_price = 9000 AND
    menu_code > 10;


SELECT 
    menu_name, 
    menu_price, 
    category_code
FROM
    tbl_menu
WHERE
    menu_price >= 10000 AND 
    menu_price <= 25000
ORDER BY 
    menu_price;


SELECT 
    menu_name, 
    menu_price, 
    category_code
FROM
    tbl_menu
WHERE
    menu_price BETWEEN 10000 AND 25000
ORDER BY 
    menu_price;

SELECT 
    menu_name, 
    menu_price, 
    category_code
FROM
    tbl_menu
WHERE
    menu_price NOT BETWEEN 10000 AND 25000
ORDER BY 
    menu_price;


SELECT 
    menu_name, 
    menu_price
FROM
    tbl_menu
WHERE
    menu_name LIKE '%마늘%'
ORDER BY 
    menu_name;


SELECT 
    menu_code, 
    menu_name, 
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price > 5000 AND 
    category_code = 10 AND
    menu_name LIKE '%갈치%';


SELECT 
    menu_name, 
    menu_price
FROM
    tbl_menu
WHERE
    menu_name NOT LIKE '%마늘%'
ORDER BY 
    menu_name;


SELECT 
    menu_name, 
    menu_price
FROM
    tbl_menu
WHERE
    menu_name LIKE '%빵'
ORDER BY 
    menu_name;


select * 
  from tbl_menu tm
 where menu_price >= 5000 
   and category_code = 10 
   and menu_name like '%갈치%'



SELECT 
    menu_name,
    category_code
FROM
    tbl_menu
WHERE
    category_code = 4 OR
    category_code = 5 OR
    category_code = 6
ORDER BY 
    category_code;

SELECT 
    menu_name,
    category_code
FROM
    tbl_menu
WHERE
    category_code IN (4, 5, 6)
ORDER BY 
    category_code;

SELECT 
    category_code, 
    category_name, 
    ref_category_code
FROM
    tbl_category
WHERE
    ref_category_code IS NULL;

SELECT 
    category_code, 
    category_name, 
    ref_category_code
FROM
    tbl_category
WHERE
    ref_category_code IS NOT NULL;

SELECT
    menu_code,
    menu_name,
    menu_price
FROM
    tbl_menu
ORDER BY
--     menu_price ASC;    -- ASC는 오름차순
    menu_price;

SELECT
    menu_code,
    menu_name,
    menu_price
FROM
    tbl_menu
ORDER BY
    menu_price DESC;    -- DESC는 내림차순
    
SELECT 
    menu_code,
    menu_name,
    menu_price
FROM
    tbl_menu
ORDER BY 
    menu_price DESC,
    menu_name ASC;


SELECT 
    menu_code, 
    menu_price, 
    menu_code * menu_price
FROM
    tbl_menu
ORDER BY 
    menu_code * menu_price DESC;

SELECT 
    menu_code, 
    menu_price, 
    menu_code * menu_price
FROM
    tbl_menu
ORDER BY 
    menu_code * menu_price DESC;

SELECT FIELD('A', 'A', 'B', 'C');
SELECT FIELD('B', 'A', 'B', 'C');

SELECT 
    FIELD(orderable_status, 'N', 'Y')
FROM 
    tbl_menu;

SELECT 
    menu_name, 
    orderable_status
FROM
    tbl_menu
ORDER BY FIELD(orderable_status, 'N', 'Y');

SELECT 
    category_code,
    category_name,
    ref_category_code
FROM
    tbl_category
ORDER BY 
--     ref_category_code ASC;
    ref_category_code;    -- ASC 생략 가능
    
    
SELECT 
    category_code,
    category_name,
    ref_category_code
FROM
    tbl_category
ORDER BY 
--     ref_category_code IS NULL ASC;
    ref_category_code IS NULL;    -- ASC 생략 가능
    
    
    
SELECT 
    category_code,
    category_name,
    ref_category_code
FROM
    tbl_category
ORDER BY 
    ref_category_code DESC;    -- DESC 생략 불가능
    
    

SELECT 
    category_code,
    category_name,
    ref_category_code
FROM
    tbl_category
ORDER BY 
    ref_category_code IS NULL DESC, ref_category_code DESC;    -- DESC 생략 불가능
    
    
    
SELECT 
    category_code
FROM
    tbl_menu
ORDER BY 
    category_code;    

SELECT 
    DISTINCT category_code
FROM
    tbl_menu
ORDER BY 
    category_code;



SELECT
	ref_category_code
FROM 
	tbl_category;

SELECT
	DISTINCT ref_category_code
FROM 
	tbl_category;



SELECT 
    category_code, 
    orderable_status
FROM
    tbl_menu;

SELECT DISTINCT
    category_code, 
    orderable_status
FROM
    tbl_menu;

SELECT DISTINCT
    category_code, 
    orderable_status
FROM
    tbl_menu;


