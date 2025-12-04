-- 다음 논리ERD와 물리ERD를 참고하여, 아래 조건을 만족하는 테이블을 생성하는 DDL 구문을 작성하세요.
-- 
-- - 논리 ERD
--     
--     ![image.png](attachment:45478800-f2dc-4c21-a72c-198573d26440:image.png)
--     
-- - 물리 ERD
--     
--     ![image.png](attachment:c3b4e93d-dcff-4cd8-86aa-3b23df8ca835:image.png)
--     
-- 
-- **- 조건 -**
-- 
-- - TEAM_INFO 테이블의 PRIMARY KEY와 MEMBER_INFO 테이블의 PRIMARY KEY는 AUTO_INCREMENT 설정을 해 값이 자동 채번되도록 한다.
-- - TEAM_INFO 테이블의 USE_YN 컬럼의 기본값은 ‘Y’이며, ‘Y’또는 ‘N’의 데이터만 삽입할 수 있다.
-- - MEMBER_INFO 테이블의 ACTIVE_STATUS 컬럼의 기본값은 ‘Y’이며, 활동 중을 의미하는 ‘Y’, 휴식 중을 의미하는 ‘N’, 잠정적 활동 상태인 ‘H’만 삽입할 수 있다.

use employeedb;
drop table if EXISTS TEAM_INFO;
CREATE TABLE `TEAM_INFO`(
	TEAM_CODE INT auto_increment COMMENT '소속코드',
	`TEAM_NAME` VARCHAR(100) not null COMMENT '소속팀',
	`TEAM_DETAIL` VARCHAR(500) COMMENT '소속상세정보',
	`USE_YN` CHAR(2) not null default 'Y' COMMENT '사용여부',
	PRIMARY key (`TEAM_CODE`),
	check (USE_YN in ('Y','N'))
)engine=InnoDB COMMENT='소속정보';

drop table if EXISTS MEMBER_INFO;

CREATE TABLE `MEMBER_INFO`(
	`MEMBER_CODE` INT auto_increment COMMENT '회원코드',
	`MEMBER_NAME` VARCHAR(70) not null COMMENT '회원팀',
	`BIRTH` DATE COMMENT '생년월일',
	`DIVISION_CODE` CHAR(2) COMMENT '구분코드',
	`DETAIL_INFO` VARCHAR(500) COMMENT '상세정보',
	`CONTACT` VARCHAR(50) not null COMMENT '연락처',
	`TEAM_CODE` INT NOT NULL COMMENT '소속코드',
	`ACTIVE_STATUS` CHAR(2) not null default 'Y' COMMENT '활동상태',	
	PRIMARY key (`MEMBER_CODE`),
	foreign key (`TEAM_CODE`) references `TEAM_INFO`(TEAM_CODE),
	check (ACTIVE_STATUS in ('Y','N','H'))
)engine=InnoDB COMMENT='멤버정보';