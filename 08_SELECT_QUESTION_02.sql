--  Q1.
-- 
-- 재직 중이고 휴대폰 마지막 자리가 2인 직원 중 입사일이 가장 최근인 직원 3명의 사원번호, 직원명, 전화번호, 입사일, 퇴직여부를 출력하세요.
-- 
-- - 참고. 퇴사한 직원은 퇴직여부 컬럼값이 ‘Y’이고, 재직 중인 직원의 퇴직여부 컬럼값은 ‘N’

SELECT EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN
  FROM EMPLOYEE
 WHERE ENT_YN = 'N'
   AND PHONE LIKE '%2'
 ORDER BY HIRE_DATE DESC
 LIMIT 3;

--  Q2.
-- 
-- 재직 중인 ‘대리’들의 직원명, 직급명, 급여, 사원번호, 이메일, 전화번호, 입사일을 출력하세요.
-- 
-- 단, 급여를 기준으로 내림차순 출력하세요.

SELECT EMP_NAME, J.JOB_NAME, E.SALARY, E.EMP_ID, E.EMAIL, E.PHONE, E.HIRE_DATE
  FROM EMPLOYEE E, JOB J
 WHERE E.JOB_CODE = J.JOB_CODE
   AND E.ENT_YN = 'N'
   AND J.JOB_NAME = '대리'
 ORDER BY E.SALARY DESC;

--  Q3.
-- 
-- 재직 중인 직원들을 대상으로 부서별 인원, 급여 합계, 급여 평균을 출력하고, 마지막에는 전체 인원과 전체 직원의 급여 합계 및 평균이 출력되도록 하세요.
-- 
-- 단, 출력되는 데이터의 헤더는 컬럼명이 아닌 ‘부서명’, ‘인원’, ‘급여합계’, ‘급여평균’으로 출력되도록 하세요.

-- 1)
SELECT DEPT_TITLE AS '부서명'
     , COUNT(*) AS '인원'
     , SUM(SALARY) AS '급여합계'
     , AVG(SALARY) AS '급여평균'
  FROM EMPLOYEE E
  LEFT JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 WHERE E.ENT_YN = 'N'
 GROUP BY D.DEPT_TITLE 
  WITH ROLLUP;

-- 2)
SELECT DEPT_TITLE
	 , COUNT(*)
	 , SUM(SALARY)
	 , AVG(SALARY)
  FROM EMPLOYEE E
  LEFT JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 WHERE E.ENT_YN = 'N'
 GROUP BY D.DEPT_TITLE
 UNION ALL
SELECT '합계' AS '부서명',  COUNT(EMP_ID) AS '인원', SUM(SALARY) AS '급여합계', AVG(SALARY) AS '급여평균'
  FROM EMPLOYEE E
  LEFT JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 WHERE E.ENT_YN = 'N';
--  Q4.
-- 
-- 전체 직원의 직원명, 주민등록번호, 전화번호, 부서명, 직급명을 출력하세요.
-- 
-- 단, 입사일을 기준으로 오름차순 정렬되도록 출력하세요.


SELECT E.EMP_NAME
     , E.EMP_NO
     , E.PHONE
     , D.DEPT_TITLE
     , J.JOB_NAME
  FROM EMPLOYEE E 
  JOIN JOB J 
    ON E.JOB_CODE = J.JOB_CODE
  LEFT JOIN DEPARTMENT D
    ON E.DEPT_CODE = D.DEPT_ID
 ORDER BY E.HIRE_DATE;

--  Q5.
-- 
-- <1단계> 전체 직원 중 연결된 관리자가 있는 직원의 인원을 출력하세요.
-- 
-- 참고. 연결된 관리자가 있다는 것은 관리자사번이 NULL이 아님을 의미함
-- 
-- <2단계> 1단계에서 조회한 내용에는 문제가 조금 있습니다. 관리자사번이 존재하여 연결된 관리자가 있기는 하나, 해당 관리자가 직원 목록에 존재하지 않는 직원이 있습니다.
-- 
-- 따라서 1단계를 디벨롭하여 직원 목록에 관리자사번이 존재하는 직원의 인원을 출력하세요.
-- 
-- <3단계> 모든 직원의 직원명과 관리자의 직원명을 출력하세요.
-- 
-- 참고. ‘모든 직원’이므로 관리자가 존재하지 않는 직원도 출력되어야 합니다.
-- 
-- <4단계> 관리자가 존재하는 직원의 직원명, 부서명, 관리자의 직원명, 관리자의 부서명을 출력하세요.

-- <1단계> 
SELECT count(*)
  FROM EMPLOYEE
 WHERE MANAGER_ID IS NOT NULL
 
-- <2단계> 서브쿼리
SELECT COUNT(*)
  FROM EMPLOYEE
 WHERE MANAGER_ID IS NOT NULL
   AND MANAGER_ID IN (SELECT EMP_ID FROM EMPLOYEE)

 -- <2단계> JOIN
SELECT COUNT(*)
  FROM EMPLOYEE E1
  JOIN EMPLOYEE E2
    ON E1.MANAGER_ID = E2.EMP_ID;
   
-- <3단계>
SELECT E1.EMP_NAME
	 , E2.EMP_NAME
  FROM EMPLOYEE E1
  LEFT JOIN EMPLOYEE E2
    ON E1.MANAGER_ID = E2.EMP_ID;

SELECT * FROM EMPLOYEE;
 
-- <4단계>

SELECT E1.EMP_NAME
     , D1.DEPT_TITLE
	 , E2.EMP_NAME
     , D2.DEPT_TITLE
  FROM EMPLOYEE E1
  JOIN EMPLOYEE E2
    ON E1.MANAGER_ID = E2.EMP_ID
  JOIN DEPARTMENT D1
    ON E1.DEPT_CODE = D1.DEPT_ID
  JOIN DEPARTMENT D2
    ON E2.DEPT_CODE = D2.DEPT_ID
