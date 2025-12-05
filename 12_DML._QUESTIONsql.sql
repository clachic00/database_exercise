--  Q1.
-- 
-- Q1에서 생성한 TEAM_INFO 테이블과 MEMBER_INFO 테이블에 아래와 같이 데이터를 INSERT하는 쿼리를 작성하세요.
-- 
-- 단, 삽입 대상 컬럼명은 반드시 명시해야 합니다.
-- 
-- - TEAM_INFO 테이블 삽입 후 조회 결과
--     
--     ![image.png](attachment:a8e9b76d-bbd6-46f4-9fd1-ae50d53264d0:image.png)
--     
-- - MEMBER_INFO 테이블 삽입 후 조회 결과
--     
--     ![image.png](attachment:ff6a3651-bf24-4c2d-be5d-7c2825da0f5a:image.png)

INSERT INTO TEAM_INFO (TEAM_CODE,TEAM_NAME,TEAM_DETAIL,USE_YN) 
VALUES (1, '음악감상부', '클래식 및 재즈 음악을 감상하는 사람들의 모임', 'Y')
     , (2, '맛집탐방부', '맛집을 찾아다니는 사람들의 모임', 'N')
     , (3, '음악감상부', NULL, 'Y')
     
DESC MEMBER_INFO;
INSERT INTO MEMBER_INFO (MEMBER_CODE,MEMBER_NAME,BIRTH_DATE,DIVISION_CODE,DETAIL_INFO,CONTACT,TEAM_CODE,ACTIVE_STATUS) 
VALUES (NULL, '송가인', '1990-01-30', '1', '안녕하세요 송가인입니다~', '010-9494-9494', 1, 'H')
     , (NULL, '임영웅', '1992-05-03', NULL, '국민아들 임영웅입니다~', 'hero@trot.com', 1, 'H')
     , (NULL, '태진아', NULL, NULL, NULL, '(1급기밀)', 3, 'Y')