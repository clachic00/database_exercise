-- 유저 생성
create user 'lion'@'%' IDENTIFIED by 'lion';

-- 사용할 데이터베이스(스키마) 변경
use mysql;

-- user 목록 확인
select * from user;

-- 스키마 생성
create database menudb;

-- 권한 변경 명령어
grant all privileges on menudb.* to 'lion'@'%';

-- 해당 사용자 권한 확인
show grants for 'lion'@'%';

-- 스키마 menudb로 이동
use menudb;

select * from menudb.tb1;

insert into menudb.tb1 values (1,10,'Y');

CREATE TABLE IF NOT EXISTS tb2 (
    pk INT AUTO_INCREMENT PRIMARY KEY,
    fk INT,
    col1 VARCHAR(255),
    CHECK(col1 IN ('Y', 'N'))
) ENGINE=INNODB;

describe menudb.tb2;

INSERT INTO tb2 VALUES (null, 10, 'Y');
INSERT INTO tb2 VALUES (null, 20, 'Y');

SELECT * FROM tb2;

ALTER TABLE tb2
ADD col2 INT NOT NULL;

DESCRIBE tb2;

alter table tb2 drop column col2;

alter table tb2 change column fk change_fk int not null;

alter table tb2 drop primary key;

alter table tb2 modify pk int;

alter table tb2 add PRIMARY key(pk);

alter table tb2 
add col3 date not null,
add col4 tinyint not null;

select @@GLOBAL.sql_mode

use menudb;

commit;

-- tb3 테이블 생성
CREATE TABLE IF NOT EXISTS tb3 (
  pk INT AUTO_INCREMENT PRIMARY KEY,
  fk INT,
  col1 VARCHAR(255),
  CHECK(col1 IN ('Y', 'N'))
) ENGINE=INNODB;

-- tb3 테이블 삭제
DROP TABLE IF EXISTS tb3;


-- tb4 테이블 생성
CREATE TABLE IF NOT EXISTS tb4 (
  pk INT AUTO_INCREMENT PRIMARY KEY,
  fk INT,
  col1 VARCHAR(255),
  CHECK(col1 IN ('Y', 'N'))
) ENGINE=INNODB;

-- tb5 테이블 생성
CREATE TABLE IF NOT EXISTS tb5 (
  pk INT AUTO_INCREMENT PRIMARY KEY,
  fk INT,
  col1 VARCHAR(255),
  CHECK(col1 IN ('Y', 'N'))
) ENGINE=INNODB;

-- 한번에 2개의 테이 삭제
DROP TABLE IF EXISTS tb4, tb5;

-- tb6 테이블 생성
CREATE TABLE IF NOT EXISTS tb6 (
  pk INT AUTO_INCREMENT PRIMARY KEY,
  fk INT,
  col1 VARCHAR(255),
  CHECK(col1 IN ('Y', 'N'))
) ENGINE=INNODB;

-- 4개 행 데이터 INSERT
INSERT INTO tb6 VALUES (null, 10, 'Y');
INSERT INTO tb6 VALUES (null, 20, 'Y');
INSERT INTO tb6 VALUES (null, 30, 'Y');
INSERT INTO tb6 VALUES (null, 40, 'Y');

-- 제대로 INSERT 되었는지 확인
SELECT * FROM tb6;

-- 테이블 초기화 하기
-- TRUNCATE TABLE tb6;
TRUNCATE tb6;    -- TABLE 키워드 생략 가능
