-- Part 4. AI와 쿼리 생성 
-- -------------------------------------------------------

-- 1. 프로모션 유형 별 주문 수와 할인액 합
-- tables: orders, promotions
-- prompt: 
/*
commerce.orders 테이블과 commerce.promotions테이블을 통해
프로모션 유형 별 주문 수와 할앤액 합을 조회할 수 있는 PostgreSQL 쿼리를 작성해줘.
출력할 컬럼: promotion_id, promotion_name, order_count, total_disc_amount

*/
-- 프로모션별 주문 수와 총 할인액 조회
SELECT
    p.promo_id,                         -- 프로모션 ID
    p.promo_name,                       -- 프로모션명
    COUNT(o.order_id) AS order_count,       -- 프로모션이 적용된 주문 수
    COALESCE(SUM(o.discount_amount), 0) AS total_disc_amount  -- 총 할인액
    -- coalesce(값1, 값2, ...): 왼쪽값 기준으로 null값이면 오른쪽 값 반환
FROM commerce.promotions AS p
LEFT JOIN commerce.orders AS o
    ON p.promo_id = o.promo_id      -- 프로모션 ID 기준으로 테이블 연결
GROUP BY
    p.promo_id,
    p.promo_name
ORDER BY
    p.promo_id;

-- Q2. 지역별(customers) 완료(orders) 주문 수 상위 5개 지역
-- prompt: 
/*
commerce.customers테이블과 commerce.orders 테이블을 통해
지역(region)별 '완료(status)' 주문 수 상위 5개 지역을 조회할 수 있는 쿼리를 작성해줘.
조회할 컬럼명: 지역, 주문수
*/
-- 지역별 완료 주문 수 상위 5개 지역 조회
SELECT
    c.region AS "지역",             -- 고객의 지역
    COUNT(o.order_id) AS "주문수"   -- 완료 주문 수
FROM commerce.customers AS c
INNER JOIN commerce.orders AS o
    ON c.customer_id = o.customer_id  -- 고객 ID 기준으로 테이블 연결
WHERE o.status = '완료'               -- 완료된 주문만 조회
GROUP BY
    c.region                          -- 지역별 그룹화
ORDER BY
    "주문수" DESC                     -- 주문 수 내림차순 정렬
LIMIT 5;                              -- 상위 5개 지역만 조회

-- Q3. 상품 카테고리별 판매 수량 합 
-- table: products, order_items
-- prompt:
/*
commerce.products와 commerce.order_items를 통해 
상품카테고리(category)별 판매수량(quantity)을 조회할 수 있는 쿼리를 생성해줘.
출력할 컬럼: 상품_카테고리, 총_판매수량
*/
-- 상품 카테고리별 총 판매수량 조회
SELECT
    p.category AS "상품_카테고리",       -- 상품 카테고리
    SUM(oi.quantity) AS "총_판매수량"    -- 카테고리별 판매수량 합계
FROM commerce.products AS p
INNER JOIN commerce.order_items AS oi
    ON p.product_id = oi.product_id      -- 상품 ID 기준으로 테이블 연결
GROUP BY
    p.category                           -- 상품 카테고리별 그룹화
ORDER BY
    "총_판매수량" DESC;                  -- 판매수량이 많은 순서대로 정렬




