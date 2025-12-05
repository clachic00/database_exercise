--  Q1.
-- 
-- 단합을 위한 사내 체육대회를 위하여 팀을 꾸리는 중입니다. 
-- 기술지원부의 대리, 인사관리부의 사원, 영업부(팀명에 ‘영업’이 포함되면 영업부로 봄)의 부장을 한 팀으로 묶으려고 합니다. 이때, 이 팀의 팀원 수를 출력하세요.
-- 
-- 단, UNION과 SUBQUERY를 활용하여 출력하세요.

SELECT COUNT(*)
FROM (SELECT E.EMP_ID
  FROM EMPLOYEE E
  JOIN JOB J
    ON E.JOB_CODE = J.JOB_CODE
  JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 WHERE J.JOB_NAME = '대리' AND D.DEPT_TITLE = '기술지원부'
 UNION ALL 
 SELECT E.EMP_ID
  FROM EMPLOYEE E
  JOIN JOB J
    ON E.JOB_CODE = J.JOB_CODE
  JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 WHERE J.JOB_NAME = '사원' AND D.DEPT_TITLE = '인사관리부'
 UNION ALL 
SELECT E.EMP_ID
  FROM EMPLOYEE E
  JOIN JOB J
    ON E.JOB_CODE = J.JOB_CODE
  JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 WHERE J.JOB_NAME = '부장' AND D.DEPT_TITLE LIKE '%영업%') NEW_TEAM
;


--  Q2.
-- 
-- 1. 부서가 영업부가 아니면서(부서명에 ‘영업’이 포함되지 않음) 직급명이 ‘대리’ 혹은 ‘차장’인 직원의 목록과 급여가 200만원 이상 300만원 이하인 직원의 목록을 합쳐 출력합니다. (이때, 직원의 사원번호, 직원명, 전화번호, 부서명, 직급명, 급여를 출력하도록 하세요.)
--     - HINT
--         
--         UNION ALL을 활용하세요.
--         
-- 2. 1에서 출력한 목록에서 직원의 이름과 급여를 기준으로 묶어 해당 직원이 몇 번 나오는지 카운트합니다. (이때, 추출한 목록에는 직원명, 급여, 나온 횟수가 출력되도록 하세요.)
--     - HINT
--         
--         SUBQUERY와 GROUP BY를 활용하세요
--         
-- 3. 2에서 출력한 목록을 목록에 나온 횟수가 많은 순으로 정렬한 뒤에 급여가 많은 순으로 정렬하여 최상위 3명만 출력되도록 합니다.

