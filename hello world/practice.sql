-- =====================================================
-- SQL 연습 문제 (MySQL 기준)
-- 각 문제 아래 "-- 풀이:" 자리에 쿼리를 작성하세요.
-- =====================================================

-- -----------------------------------------------------
-- 테이블 생성 & 데이터
-- -----------------------------------------------------
DROP TABLE IF EXISTS ORDERS;
DROP TABLE IF EXISTS PRODUCT;
DROP TABLE IF EXISTS MEMBER;

CREATE TABLE MEMBER (
    MEMBER_ID  VARCHAR(10) PRIMARY KEY,
    NAME       VARCHAR(20) NOT NULL,
    GENDER     CHAR(1),          -- 'M' / 'F' / NULL
    JOIN_DATE  DATE NOT NULL,
    CITY       VARCHAR(20)       -- NULL 가능
);

CREATE TABLE PRODUCT (
    PRODUCT_ID    VARCHAR(10) PRIMARY KEY,
    PRODUCT_NAME  VARCHAR(50) NOT NULL,
    CATEGORY      VARCHAR(20) NOT NULL,
    PRICE         INT NOT NULL
);

CREATE TABLE ORDERS (
    ORDER_ID    VARCHAR(10) PRIMARY KEY,
    MEMBER_ID   VARCHAR(10) NOT NULL,
    PRODUCT_ID  VARCHAR(10) NOT NULL,
    ORDER_DATE  DATETIME NOT NULL,
    AMOUNT      INT NOT NULL       -- 주문 수량 (주문 금액 = PRICE * AMOUNT)
);

INSERT INTO MEMBER VALUES
('M1', '김철수', 'M',  '2024-01-15', '서울'),
('M2', '이영희', 'F',  '2024-03-02', '부산'),
('M3', '박민수', 'M',  '2024-03-20', '서울'),
('M4', '최지은', 'F',  '2025-07-11', NULL),
('M5', '정하늘', NULL, '2025-11-30', '대구');

INSERT INTO PRODUCT VALUES
('P1', '무선 마우스',   '전자기기', 25000),
('P2', '기계식 키보드', '전자기기', 89000),
('P3', '텀블러',        '생활용품', 15000),
('P4', '노트',          '문구',      3000),
('P5', '데스크 매트',   '생활용품', 15000);

INSERT INTO ORDERS VALUES
('O1', 'M1', 'P1', '2025-01-10 14:20:00',  2),
('O2', 'M1', 'P3', '2025-02-05 09:10:00',  1),
('O3', 'M2', 'P2', '2025-02-14 20:45:00',  1),
('O4', 'M3', 'P4', '2025-03-01 11:00:00', 10),
('O5', 'M2', 'P3', '2025-03-03 18:30:00',  3),
('O6', 'M1', 'P2', '2025-03-15 21:05:00',  1);


-- -----------------------------------------------------
-- Q1. 기본 조회 (Lv.1)
-- 2024년에 가입한 회원의 NAME, JOIN_DATE를 조회하세요.
-- 가입일이 빠른 순으로 정렬하세요.
-- -----------------------------------------------------
-- 풀이:

SELECT NAME, JOIN_DATE FROM MEMBER
WHERE JOIN_DATE >= '2024-01-01' and JOIN_DATE < '2025-01-01'
ORDER BY JOIN_DATE;


-- -----------------------------------------------------
-- Q2. GROUP BY + HAVING (Lv.2)
-- 상품이 2개 이상인 카테고리에 대해
-- CATEGORY, 상품 수(PRODUCT_COUNT), 평균 가격(AVG_PRICE)을 조회하세요.
-- 평균 가격은 정수로 반올림하고, 카테고리 오름차순으로 정렬하세요.
-- -----------------------------------------------------
-- 풀이:
SELECT CATEGORY, COUNT(*) as PRODUCT_COUNT, ROUND(AVG(PRICE),0) as AVG_PRICE FROM PRODUCT
GROUP BY CATEGORY 
HAVING COUNT(*) >= 2
ORDER BY CATEGORY ASC;

-- -----------------------------------------------------
-- Q3. LEFT JOIN (Lv.2) ★
-- 한 번도 주문하지 않은 회원의 MEMBER_ID, NAME을 조회하세요.
-- 회원 ID 오름차순으로 정렬하세요.
-- -----------------------------------------------------
-- 풀이:

SELECT m.MEMBER_ID, m.NAME 
FROM MEMBER m
LEFT JOIN ORDERS o on o.MEMBER_ID = m.MEMBER_ID
WHERE o.ORDER_ID IS NULL
ORDER BY MEMBER_ID;



-- -----------------------------------------------------
-- Q4. JOIN + 집계 (Lv.3)
-- 총 구매 금액이 가장 큰 회원 1명의 NAME과 총 구매 금액(TOTAL)을 조회하세요.
-- -----------------------------------------------------
-- 풀이:
SELECT m.NAME, SUM(p.PRICE*o.AMOUNT) as TOTAL FROM ORDERS o
LEFT JOIN MEMBER m on o.MEMBER_ID = m.MEMBER_ID
LEFT JOIN PRODUCT p on o.PRODUCT_ID = p.PRODUCT_ID
GROUP BY m.MEMBER_ID
ORDER BY TOTAL DESC
LIMIT 1;



-- -----------------------------------------------------
-- Q5. NULL 처리 + 날짜 형식 (Lv.2)
-- 모든 회원의 MEMBER_ID, NAME, GENDER, CITY, JOIN_MONTH를 조회하세요.
--   - GENDER, CITY가 NULL이면 '미입력'으로 출력
--   - JOIN_MONTH는 가입일을 '2024-01' 형식으로 출력
--   - 회원 ID 오름차순 정렬
-- -----------------------------------------------------
-- 풀이:
SELECT MEMBER_ID, NAME, IFNULL(GENDER, '미입력') as GENDER, IFNULL(CITY, '미입력') as CITY, DATE_FORMAT(JOIN_DATE, '%Y-%m') as JOIN_MONTH FROM MEMBER m
ORDER BY MEMBER_ID ASC;


-- -----------------------------------------------------
-- Q6. 날짜 + CASE + 집계 (Lv.3)
-- 주문 시각 기준으로 시간대를 나누고, 시간대별 주문 건수를 조회하세요.
--   - 0시 ~ 11시 59분  : '오전'
--   - 12시 ~ 17시 59분 : '오후'
--   - 18시 이후        : '저녁'
-- 출력 컬럼은 TIME_SLOT, ORDER_COUNT
-- 주문 건수가 많은 순으로 정렬하세요.
-- -----------------------------------------------------
-- 풀이:


SELECT
    CASE
        WHEN HOUR(ORDER_DATE) >= 0 and HOUR(ORDER_DATE) < 12 THEN '오전'
        WHEN HOUR(ORDER_DATE) >= 12 and HOUR(ORDER_DATE) < 18 THEN '오후'
        ELSE '저녁'
    END AS TIME_SLOT,
    COUNT(*) as ORDER_COUNT
FROM ORDERS
GROUP BY TIME_SLOT
ORDER BY ORDER_COUNT DESC;


-- =====================================================
-- 문자열 / 정규식 심화 (MySQL 8 기준)
-- =====================================================
DROP TABLE IF EXISTS COUPON_LOG;
DROP TABLE IF EXISTS CUSTOMER;

CREATE TABLE CUSTOMER (
    CUSTOMER_ID  VARCHAR(10) PRIMARY KEY,
    NAME         VARCHAR(20) NOT NULL,
    EMAIL        VARCHAR(50) NOT NULL,   -- 대소문자 섞임, 잘못된 값 있음
    PHONE        VARCHAR(20) NOT NULL,   -- 형식 제각각
    ADDRESS      VARCHAR(100)            -- '시도 구 동', NULL 가능
);

CREATE TABLE COUPON_LOG (
    LOG_ID       VARCHAR(10) PRIMARY KEY,
    CUSTOMER_ID  VARCHAR(10) NOT NULL,
    CODE         VARCHAR(30) NOT NULL,   -- '종류-연도-할인율P', 잘못된 값 있음
    STATUS       VARCHAR(10) NOT NULL    -- 'USED' / 'UNUSED'
);

INSERT INTO CUSTOMER VALUES
('C1', '김하나', 'hana.kim@gmail.com', '01012345678',   '서울특별시 강남구 역삼동'),
('C2', '이두리', 'DURI99@Naver.com',   '010-2345-6789', '부산광역시 해운대구 우동'),
('C3', '박세찬', 'sechan_park@gmail',  '01034567890',   '서울특별시 마포구 합정동'),
('C4', '최네모', 'nemo@naver.com',     '010 4567 8901', '대구광역시 수성구 범어동'),
('C5', '정다섯', '5jung@gmail.com',    '0212345678',    '서울특별시 강남구 삼성동'),
('C6', '한여섯', 'six@@daum.net',      '01067890123',   NULL),
('C7', '윤일곱', 'lucky7@naver.com',   '010-7890-1234', '서울특별시 송파구 잠실동'),
('C8', '오여덟', 'eight.8@daum.net',   '010-890-1234',  '부산광역시 해운대구 중동');

INSERT INTO COUPON_LOG VALUES
('L1', 'C1', 'SALE-2025-10P', 'USED'),
('L2', 'C2', 'SALE-2025-5P',  'UNUSED'),
('L3', 'C1', 'VIP-2025-50P',  'USED'),
('L4', 'C4', 'vip-2025-30P',  'UNUSED'),
('L5', 'C5', 'SALE-2024-15P', 'USED'),
('L6', 'C3', 'VIP-24-20P',    'USED'),
('L7', 'C2', 'SALE-2025-100', 'UNUSED'),
('L8', 'C4', 'SALE-2025-20P', 'USED');


-- -----------------------------------------------------
-- Q7. 전화번호 정리 + 마스킹 (Lv.3)
-- 하이픈(-)과 공백을 제거했을 때 '010'으로 시작하는 11자리 숫자인 고객만
-- CUSTOMER_ID, NAME, MASKED_PHONE을 조회하세요.
--   - MASKED_PHONE은 가운데 4자리를 가려 '010-****-5678' 형식으로 출력
--   - 고객 ID 오름차순 정렬
--
-- [원본 데이터] CUSTOMER
--   +-------------+--------+---------------+
--   | CUSTOMER_ID | NAME   | PHONE         |
--   +-------------+--------+---------------+
--   | C1          | 김하나 | 01012345678   |
--   | C2          | 이두리 | 010-2345-6789 |
--   | C3          | 박세찬 | 01034567890   |
--   | C4          | 최네모 | 010 4567 8901 |
--   | C5          | 정다섯 | 0212345678    |
--   | C6          | 한여섯 | 01067890123   |
--   | C7          | 윤일곱 | 010-7890-1234 |
--   | C8          | 오여덟 | 010-890-1234  |
--   +-------------+--------+---------------+
--
-- [예상 결과]
--   +-------------+--------+---------------+
--   | CUSTOMER_ID | NAME   | MASKED_PHONE  |
--   +-------------+--------+---------------+
--   | C1          | 김하나 | 010-****-5678 |
--   | C2          | 이두리 | 010-****-6789 |
--   | C3          | 박세찬 | 010-****-7890 |
--   | C4          | 최네모 | 010-****-8901 |
--   | C6          | 한여섯 | 010-****-0123 |
--   | C7          | 윤일곱 | 010-****-1234 |
--   +-------------+--------+---------------+
-- -----------------------------------------------------
-- 풀이:
SELECT CUSTOMER_ID, NAME, CONCAT('010-****-', RIGHT(CLEAN_PHONE,4)) as MASKED_PHONE
FROM (
    SELECT CUSTOMER_ID, NAME,
           REPLACE(REPLACE(PHONE, '-', ''), ' ', '') as CLEAN_PHONE
    FROM CUSTOMER
) t
WHERE LEFT(CLEAN_PHONE, 3) = '010'
  AND CHAR_LENGTH(CLEAN_PHONE) = 11
ORDER BY CUSTOMER_ID ASC;


-- -----------------------------------------------------
-- Q8. 이메일 검증 + 비율 % (Lv.4)
-- 올바른 이메일만 대상으로 도메인별 고객 수와 비율을 조회하세요.
--   - 올바른 이메일: 아이디@도메인
--       아이디 = 영문, 숫자, 점(.), 밑줄(_)만 1글자 이상
--       도메인 = 영문.영문  (예: gmail.com)
--   - DOMAIN은 소문자로 출력
--   - RATIO = 도메인별 고객 수 / 올바른 이메일 전체 수,
--     정수로 반올림해 '50%' 형식으로 출력
-- 출력 컬럼은 DOMAIN, USER_COUNT, RATIO
-- 고객 수가 많은 순으로 정렬하세요.
--
-- [원본 데이터] CUSTOMER
--   +-------------+--------------------+
--   | CUSTOMER_ID | EMAIL              |
--   +-------------+--------------------+
--   | C1          | hana.kim@gmail.com |
--   | C2          | DURI99@Naver.com   |
--   | C3          | sechan_park@gmail  |
--   | C4          | nemo@naver.com     |
--   | C5          | 5jung@gmail.com    |
--   | C6          | six@@daum.net      |
--   | C7          | lucky7@naver.com   |
--   | C8          | eight.8@daum.net   |
--   +-------------+--------------------+
--
-- [예상 결과]
--   +-----------+------------+-------+
--   | DOMAIN    | USER_COUNT | RATIO |
--   +-----------+------------+-------+
--   | naver.com | 3          | 50%   |
--   | gmail.com | 2          | 33%   |
--   | daum.net  | 1          | 17%   |
--   +-----------+------------+-------+
-- -----------------------------------------------------
-- 풀이:
SELECT 
    LOWER(SUBSTRING_INDEX(EMAIL, '@', -1)) as DOMAIN, 
    COUNT(*) AS USER_COUNT, 
    CONCAT(
        ROUND(
            COUNT(*) / (
                SELECT COUNT(*)
                FROM CUSTOMER
                WHERE EMAIL REGEXP '^[a-zA-Z0-9._]+@[a-zA-Z]+[.][a-zA-Z]+$'
            ) * 100
        , 0),
    '%')AS RATIO
FROM (
    SELECT EMAIL FROM CUSTOMER
    WHERE EMAIL REGEXP '^[a-zA-Z0-9._]+@[a-zA-Z]+[.][a-zA-Z]+$'
) t
GROUP BY DOMAIN
ORDER BY USER_COUNT DESC;



-- -----------------------------------------------------
-- Q9. 쿠폰 코드 해부 (Lv.4) ★
-- 올바른 쿠폰 코드만 대상으로 종류별 최대 할인율과 사용률을 조회하세요.
--   - 올바른 코드: (SALE 또는 VIP)-(숫자 4자리)-(숫자 1~2자리)P
--     대소문자는 구분하지 않음
--   - COUPON_TYPE은 대문자로 출력 ('SALE' / 'VIP')
--   - MAX_DISCOUNT는 가장 큰 할인율, '20%' 형식 (5와 20 중 20이 더 큼!)
--   - USED_RATE는 STATUS가 'USED'인 비율, 정수로 반올림해 '75%' 형식
--   - COUPON_TYPE 오름차순 정렬
-- ('L1', 'C1', 'SALE-2025-10P', 'USED'),
--
-- [원본 데이터] COUPON_LOG
--   +--------+-------------+---------------+--------+
--   | LOG_ID | CUSTOMER_ID | CODE          | STATUS |
--   +--------+-------------+---------------+--------+
--   | L1     | C1          | SALE-2025-10P | USED   |
--   | L2     | C2          | SALE-2025-5P  | UNUSED |
--   | L3     | C1          | VIP-2025-50P  | USED   |
--   | L4     | C4          | vip-2025-30P  | UNUSED |
--   | L5     | C5          | SALE-2024-15P | USED   |
--   | L6     | C3          | VIP-24-20P    | USED   |
--   | L7     | C2          | SALE-2025-100 | UNUSED |
--   | L8     | C4          | SALE-2025-20P | USED   |
--   +--------+-------------+---------------+--------+
--
-- [예상 결과]
--   +-------------+--------------+-----------+
--   | COUPON_TYPE | MAX_DISCOUNT | USED_RATE |
--   +-------------+--------------+-----------+
--   | SALE        | 20%          | 75%       |
--   | VIP         | 50%          | 50%       |
--   +-------------+--------------+-----------+
-- -----------------------------------------------------
-- 풀이:
SELECT
    COUPON_TYPE,
    CONCAT(MAX(DISCOUNT), '%') AS MAX_DISCOUNT,
    CONCAT(
        ROUND(SUM(CASE WHEN STATUS = 'USED' THEN 1 ELSE 0 END) / COUNT(*) * 100),
        '%') AS USED_RATE
FROM (
    SELECT
        UPPER(SUBSTRING_INDEX(CODE, '-', 1)) AS COUPON_TYPE,
        CAST(REPLACE(SUBSTRING_INDEX(CODE, '-', -1), 'P', '') AS UNSIGNED) AS DISCOUNT,
        STATUS
    FROM COUPON_LOG
    WHERE CODE REGEXP '^(SALE|VIP)-[0-9]{4}-[0-9]{1,2}P$'
) t
GROUP BY COUPON_TYPE
ORDER BY COUPON_TYPE;


-- -----------------------------------------------------
-- Q10. 주소 쪼개기 + 이름 합치기 (Lv.4)
-- 고객이 2명 이상 사는 지역(시도 + 구)을 조회하세요.
--   - REGION은 시도 앞 2글자와 구를 합쳐 '서울 강남구' 형식으로 출력
--   - NAMES는 고객 이름을 고객 ID 순으로 '김하나, 정다섯'처럼 이어서 출력
--   - 주소가 NULL인 고객은 제외
-- 출력 컬럼은 REGION, USER_COUNT, NAMES
-- REGION 오름차순으로 정렬하세요.
--
-- [원본 데이터] CUSTOMER
--   +-------------+--------+--------------------------+
--   | CUSTOMER_ID | NAME   | ADDRESS                  |
--   +-------------+--------+--------------------------+
--   | C1          | 김하나 | 서울특별시 강남구 역삼동 |
--   | C2          | 이두리 | 부산광역시 해운대구 우동 |
--   | C3          | 박세찬 | 서울특별시 마포구 합정동 |
--   | C4          | 최네모 | 대구광역시 수성구 범어동 |
--   | C5          | 정다섯 | 서울특별시 강남구 삼성동 |
--   | C6          | 한여섯 | NULL                     |
--   | C7          | 윤일곱 | 서울특별시 송파구 잠실동 |
--   | C8          | 오여덟 | 부산광역시 해운대구 중동 |
--   +-------------+--------+--------------------------+
--
-- [예상 결과]
--   +---------------+------------+----------------+
--   | REGION        | USER_COUNT | NAMES          |
--   +---------------+------------+----------------+
--   | 부산 해운대구 | 2          | 이두리, 오여덟 |
--   | 서울 강남구   | 2          | 김하나, 정다섯 |
--   +---------------+------------+----------------+
-- -----------------------------------------------------
-- 풀이:
SELECT 
    CONCAT(LEFT(POS,2),' ', SUBSTRING_INDEX(POS,' ',-1)) AS REGION,
    COUNT(*) AS USER_COUNT,
    GROUP_CONCAT(NAME ORDER BY CUSTOMER_ID SEPARATOR ', ') AS NAMES
FROM (
    SELECT CUSTOMER_ID, NAME, SUBSTRING_INDEX(ADDRESS,' ',2) AS POS
    FROM CUSTOMER
    WHERE ADDRESS IS NOT NULL
) t
GROUP BY REGION
HAVING COUNT(*) >= 2
ORDER BY REGION;



-- =====================================================
-- 윈도우 함수 (MySQL 8 기준)
-- =====================================================
DROP TABLE IF EXISTS EMP_SALES;

CREATE TABLE EMP_SALES (
    EMP_ID  VARCHAR(10) PRIMARY KEY,
    NAME    VARCHAR(20) NOT NULL,
    DEPT    VARCHAR(20) NOT NULL,
    SALES   INT NOT NULL            -- 매출 (만원)
);

INSERT INTO EMP_SALES VALUES
('E1', '강민준', '영업1팀', 500),
('E2', '서지우', '영업1팀', 800),
('E3', '윤서연', '영업1팀', 650),
('E4', '임도윤', '영업2팀', 900),
('E5', '한지민', '영업2팀', 300),
('E6', '오시우', '영업2팀', 700),
('E7', '신하은', '영업3팀', 400);


-- -----------------------------------------------------
-- Q11. 그룹별 상위 N개 (Lv.3) ★
-- 팀별로 매출이 높은 직원을 2명씩 조회하세요.
--   - RN은 팀 안에서 매출이 높은 순서대로 붙인 번호 (1, 2)
--   - 직원이 1명뿐인 팀은 1명만 출력
-- 출력 컬럼은 DEPT, RN, NAME, SALES
-- DEPT 오름차순, 같은 팀 안에서는 RN 오름차순으로 정렬하세요.
--
-- [원본 데이터] EMP_SALES
--   +--------+--------+---------+-------+
--   | EMP_ID | NAME   | DEPT    | SALES |
--   +--------+--------+---------+-------+
--   | E1     | 강민준 | 영업1팀 | 500   |
--   | E2     | 서지우 | 영업1팀 | 800   |
--   | E3     | 윤서연 | 영업1팀 | 650   |
--   | E4     | 임도윤 | 영업2팀 | 900   |
--   | E5     | 한지민 | 영업2팀 | 300   |
--   | E6     | 오시우 | 영업2팀 | 700   |
--   | E7     | 신하은 | 영업3팀 | 400   |
--   +--------+--------+---------+-------+
--
-- [예상 결과]
--   +---------+----+--------+-------+
--   | DEPT    | RN | NAME   | SALES |
--   +---------+----+--------+-------+
--   | 영업1팀 | 1  | 서지우 | 800   |
--   | 영업1팀 | 2  | 윤서연 | 650   |
--   | 영업2팀 | 1  | 임도윤 | 900   |
--   | 영업2팀 | 2  | 오시우 | 700   |
--   | 영업3팀 | 1  | 신하은 | 400   |
--   +---------+----+--------+-------+
-- -----------------------------------------------------
-- 풀이:

SELECT DEPT, RN, NAME, SALES
FROM (
    SELECT ROW_NUMBER() OVER (PARTITION BY DEPT ORDER BY SALES DESC) AS RN, DEPT, NAME, SALES
    FROM EMP_SALES
) t
WHERE RN <= 2
ORDER BY DEPT, RN;





-- =====================================================
-- 중복 제거하고 세기
-- =====================================================
DROP TABLE IF EXISTS PURCHASE;

CREATE TABLE PURCHASE (
    PURCHASE_ID    VARCHAR(10) PRIMARY KEY,
    MEMBER_ID      VARCHAR(10) NOT NULL,
    PRODUCT_NAME   VARCHAR(20) NOT NULL,
    PURCHASE_DATE  DATE NOT NULL
);

INSERT INTO PURCHASE VALUES
('B1', 'M1', '텀블러', '2025-01-05'),
('B2', 'M1', '노트',   '2025-01-12'),
('B3', 'M2', '텀블러', '2025-01-20'),
('B4', 'M1', '마우스', '2025-02-03'),
('B5', 'M2', '노트',   '2025-02-10'),
('B6', 'M3', '노트',   '2025-02-10'),
('B7', 'M2', '텀블러', '2025-02-25'),
('B8', 'M3', '마우스', '2025-03-08'),
('B9', 'M3', '마우스', '2025-03-30');


-- -----------------------------------------------------
-- Q12. COUNT(DISTINCT) (Lv.2)
-- 월별 구매 건수와 구매한 회원 수를 조회하세요.
--   - PURCHASE_MONTH는 '2025-01' 형식으로 출력
--   - PURCHASE_COUNT는 그 달의 구매 건수
--   - MEMBER_COUNT는 그 달에 구매한 회원 수 (같은 회원은 한 번만 셈)
-- 출력 컬럼은 PURCHASE_MONTH, PURCHASE_COUNT, MEMBER_COUNT
-- PURCHASE_MONTH 오름차순으로 정렬하세요.
--
-- [원본 데이터] PURCHASE
--   +-------------+-----------+--------------+---------------+
--   | PURCHASE_ID | MEMBER_ID | PRODUCT_NAME | PURCHASE_DATE |
--   +-------------+-----------+--------------+---------------+
--   | B1          | M1        | 텀블러       | 2025-01-05    |
--   | B2          | M1        | 노트         | 2025-01-12    |
--   | B3          | M2        | 텀블러       | 2025-01-20    |
--   | B4          | M1        | 마우스       | 2025-02-03    |
--   | B5          | M2        | 노트         | 2025-02-10    |
--   | B6          | M3        | 노트         | 2025-02-10    |
--   | B7          | M2        | 텀블러       | 2025-02-25    |
--   | B8          | M3        | 마우스       | 2025-03-08    |
--   | B9          | M3        | 마우스       | 2025-03-30    |
--   +-------------+-----------+--------------+---------------+
--
-- [예상 결과]
--   +----------------+----------------+--------------+
--   | PURCHASE_MONTH | PURCHASE_COUNT | MEMBER_COUNT |
--   +----------------+----------------+--------------+
--   | 2025-01        | 3              | 2            |
--   | 2025-02        | 4              | 3            |
--   | 2025-03        | 2              | 1            |
--   +----------------+----------------+--------------+
-- -----------------------------------------------------
-- 풀이:

SELECT PURCHASE_MONTH, 
COUNT(DISTINCT PURCHASE_ID) AS PURCHASE_COUNT, 
COUNT(DISTINCT MEMBER_ID) AS MEMBER_COUNT
FROM (
    SELECT 
        SUBSTRING_INDEX(PURCHASE_DATE, '-',2) AS PURCHASE_MONTH,
        PURCHASE_ID,
        MEMBER_ID
    FROM PURCHASE
) t
GROUP BY PURCHASE_MONTH
ORDER BY PURCHASE_MONTH;



