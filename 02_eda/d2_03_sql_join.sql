-- Part 3. JOIN
-- ------------------------------------------------

-- 1. INNER JOIN: 주문(orders)에 고객(customers)를 붙여보자 
select * from commerce.customers;
select count(*) from commerce.orders;
select count(*) from commerce.customers;


select grade, count(*) 고객수 
from commerce.customers
group by grade 
order by 고객수;

select c.customer_id, c.grade, o.order_id, o.paid_amount
from commerce.orders o 
join commerce.customers c 
    on c.customer_id = o.customer_id;

select count(*)
from (
    select c.customer_id, c.grade, o.order_id, o.paid_amount
    from commerce.orders o 
    join commerce.customers c 
        on c.customer_id = o.customer_id
);

-- 2. 동일한 칼럼의 합계 결과가 다른 경우 
-- join 후에 특정 컬럼의 합계(sum) 결과가 join 전의 합계 결과와 다른 이유
select * from commerce.order_items;

select count(*) from commerce.orders;
select count(*) from commerce.order_items;

-- join 후 데이터 개수 확인 
select count(*)
from commerce.orders o 
join commerce.order_items i 
on i.order_id = o.order_id;

-- join 전 결제 금액 확인 
select sum(paid_amount) from commerce.orders; -- 989,311,310

-- join 뒤 결제금액 확인 
select sum(o.paid_amount)
from commerce.orders o
join commerce.order_items i 
on i.order_id = o.order_id; -- 2,250,970,300

-- 결제금액 중복 개수 확인
select i.order_id, o.paid_amount, count(*)
from commerce.orders o
join commerce.order_items i 
on i.order_id = o.order_id
group by i.order_id, o.paid_amount
order by count(*) desc;

-- 3. LEFT JOIN: 짝이 없는 행 확인
select count(*) from commerce.customers; -- 8025
select count(*) from commerce.orders; -- 23493

-- 3.1 orders 기준 left join 후에 데이터 개수 확인
select count(*)
from commerce.orders o -- left테이블: 한 개 이상의 key가 존재 
left join commerce.customers c -- right테이블: left에 따라 데이터가 없어질 수 있음
on c.customer_id = o.customer_id; -- 23493개

-- 3.2 orders기준으로 left join 후 customers테이블의 고객id의 null수
select count(*)
from commerce.orders o  
left join commerce.customers c 
on c.customer_id = o.customer_id
where c.customer_id is null; 
-- 0개: 주문을 한 번도 안 한 고객은 해당 행이 삭제됨 
-- (orders 기준 left join이기때문)

-- 3.3 customers 기준 left join 
select count(*)
from commerce.customers c 
left join commerce.orders o 
on o.customer_id = c.customer_id; -- 24371행

-- 3.4 customers 기준으로 left join 후 orders테이블의 고객id의 null수
-- null수: 주문 안 한 고객 의 수
select *
from commerce.customers c 
left join commerce.orders o 
on o.customer_id = c.customer_id
where o.customer_id is null; -- 878행  

-- 4. LEFT JOIN에서의 조건 적용: 주문을 한 번도 안 해본 고객 조회 
-- on 다음에 조건 적용 

-- A. 조건을 ON에 달 경우
select c.customer_id, c.gender, c.grade, 
    o.order_id, o.status, o.paid_amount
from commerce.customers c
left join commerce.orders o 
    on o.customer_id = c.customer_id
    and o.status = '완료'
    -- 모든 고객 정보 + 주문을 완료한 정보
    -- 주문 안 한 고객 -> 있음 -> order_id에 null 존재
where o.order_id is null; 
-- 주문을 한 번도 안 한 고객만 남음
-- 취소 및 반려 고객은 해당 테이블에 존재하지 않음 

-- 
select c.customer_id, c.gender, c.grade, 
    o.order_id, o.status, o.paid_amount
from commerce.customers c
left join commerce.orders o 
    on o.customer_id = c.customer_id
    and o.status = '완료'
    -- 모든 고객 정보 + 주문을 완료한 정보
    -- 주문 안 한 고객 -> 있음 -> order_id에 null 존재
order by o.order_id nulls first; -- null값이 먼저 보이도록 정렬

-- B. 조건을 where에 달 경우
select c.customer_id, c.gender, c.grade, 
    o.order_id, o.status, o.paid_amount
from commerce.customers c
left join commerce.orders o 
    on o.customer_id = c.customer_id
where o.status = '완료' and o.order_id is null;
-- 두 조건이 모순이어서 해당되는 행이 없음

-- 5. 테이블 3개 join: 주문서 한 개의 상품 목록 조회
select * 
from commerce.orders o 
join commerce.order_items i on i.order_id = o.order_id
join commerce.products    p on p.product_id = i.product_id;

-- 특정 주문서의 정보만 확인
select o.order_id, p.product_name, i.quantity
from commerce.orders o 
join commerce.order_items i on i.order_id = o.order_id
join commerce.products    p on p.product_id = i.product_id
where o.order_id = 'O0000001';

-- Q1. 고객 등급별(customers) 주문 수(orders)와 결제 금액(o.paid_amount) 합
select c.grade, count(*) 주문수, sum(o.paid_amount) 주문액총합
from commerce.orders o 
join commerce.customers c
on c.customer_id = o.customer_id
group by c.grade;

-- Q2. 상품별 판매 수량 상위 5개 상품의 상품 id, name, 수량 조회
-- 판매수량: order_items, products: id, name
select p.product_id, p.product_name,
    sum(i.quantity) as 판매수량
from commerce.order_items i 
join commerce.products p 
on p.product_id = i.product_id
group by p.product_id
order by 판매수량 desc
limit 5;









