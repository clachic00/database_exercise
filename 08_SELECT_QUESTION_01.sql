--  Q1.
-- 
-- 상위 카테고리 코드가 null이 아닌 카테고리의 카테고리 코드와 카테고리명을 출력하세요.
-- 
-- 단, 카테고리명을 기준으로 내림차순 정렬하여 출력하세요.


SELECT CATEGORY_CODE, CATEGORY_NAME 
  FROM TBL_CATEGORY  
 WHERE CATEGORY_CODE IS NOT NULL
 ORDER BY CATEGORY_NAME DESC;
 
--  Q2.
-- 
-- 메뉴명에 '밥'이 포함되고, 가격이 20,000원 이상 30,000원 이하인 메뉴의 메뉴명과 가격을 출력하세요.

SELECT MENU_NAME, MENU_PRICE 
  FROM TBL_MENU
 WHERE MENU_PRICE >= 20000
   AND MENU_PRICE <= 30000;

--  Q3.
-- 
-- 가격이 10,000원 미만이거나, 메뉴명에 김치가 포함되는 메뉴의 모든 컬럼을 출력하세요.
-- 
-- 단, 가격을 기준으로 오름차순 정렬하고, 추가로 메뉴명을 기준으로 내림차순 정렬하여 출력하세요.

SELECT *
  FROM TBL_MENU
 WHERE MENU_PRICE < 10000 OR MENU_NAME LIKE '%김치%'
 ORDER BY MENU_NAME DESC;

--  Q4.
-- 
-- Q1에서 출력한 카테고리명 결과를 참고하여, 카테고리가 기타, 쥬스, 커피에 해당하지 않는 메뉴 중 메뉴 가격이 13,000원인 메뉴의 모든 컬럼을 출력하세요.
-- 
-- 단, 주문이 불가능한 상품은 출력하지 않습니다.
-- 
-- - 참고 1. Q1 에서 출력한 결과
--     
		-- 4	한식
		-- 7	퓨전
		-- 8	커피
		-- 9	쥬스
		-- 5	중식
		-- 6	일식
		-- 2	음료
		-- 1	식사
		-- 12	서양
		-- 3	디저트
		-- 11	동양
		-- 10	기타
--     
-- - 참고 2. orderable_status의 컬럼값이 N이면 주문 불가

SELECT *
  FROM TBL_MENU TM
 WHERE TM.CATEGORY_CODE NOT IN (10, 9, 8)
   AND TM.MENU_PRICE = 13000
   AND TM.ORDERABLE_STATUS != 'N';
