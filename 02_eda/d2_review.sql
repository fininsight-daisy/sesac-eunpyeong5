-- 1. select: 컬럼을 선택, from: 테이블 선택
select * from commerce.orders;
select customer_id, status, promo_id, paid_amount
from commerce.orders;
select customer_id 고객_아이디,
    status 주문상태,
    promo_id 프로모션_종류,
    paid_amount 결제금액
from commerce.orders o;

select count(*) from commerce.orders; 
select count(promo_id) from commerce.orders; -- null제외
select distinct promo_id from commerce.orders; -- 고유한 범주값 확인
select count(distinct promo_id) from commerce.orders; -- 서로다른 값 수(null 제외)

-- 2. order by: 정렬 (기본: 오름차순, 내림차순 변겅 시 desc 추가)
select product_name, price
from commerce.products
order by price; -- 오름차순 

select product_name, price
from commerce.products
order by price desc; -- 내림차순

select product_name, price
from commerce.products
order by price desc, product_name desc;

-- 3. where: 조건에 부합하는 행만 조회 
-- 주문 상태가 '완료'이면서 결제 금액이 100000원 이상인 데이터를 내림차순 정렬하여 조회 
select * from commerce.orders;
select customer_id, status, paid_amount, channel 
from commerce.orders 
where status = '완료'
    and paid_amount >= 100000
order by paid_amount desc;

select customer_id, order_ts, status, paid_amount, channel 
from commerce.orders 
where status = '완료'
    and paid_amount >= 100000
    and order_ts >= '2026-01-01'
    and order_ts < '2026-02-01'
order by order_ts, paid_amount desc;

-- 4. 집계함수: sum, avg, 중앙값, 최솟값, 최댓값 
select sum(paid_amount) 총합,
    round(avg(paid_amount), 1) 평균,
    percentile_cont(0.5) within group (order by paid_amount) 중앙값,
    min(paid_amount),
    max(paid_amount)
from commerce.orders 
where status = '완료'
    and order_ts >= '2026-01-01'
    and order_ts < '2026-02-01';

-- 5. group by: 그룹별로 집계 (범주형 컬럼만 그룹핑 가능)
-- 고객별로 결제금액 총합, 평균, 중앙값 
select customer_id,
    sum(paid_amount) 총합,
    round(avg(paid_amount), 1) 평균,
    percentile_cont(0.5) within group (order by paid_amount) 중앙값
from commerce.orders 
group by customer_id
order by 총합 desc; 

select distinct channel
from commerce.orders;

select distinct status
from commerce.orders;

select channel, status, count(*) as 주문수
from commerce.orders
group by channel, status
order by channel, 주문수;

select channel, status, 
    count(*) as 주문수,
    round(avg(paid_amount), 1) 결제금액_평균
from commerce.orders
group by channel, status
order by channel, 주문수; 

-- 6. having: group by 후 조건걸기 
select promo_id, count(*) as 주문수
from commerce.orders
where order_ts >= '2026-01-01'
    and order_ts < '2026-02-01'
group by promo_id
having count(*) >= 100
order by 주문수;








