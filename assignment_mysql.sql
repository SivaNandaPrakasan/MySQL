-- PART A
-- 1)
CREATE DATABASE food_delivery_analytics;
USE food_delivery_analytics;
-- 2)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    signup_date DATE,
    customer_segment VARCHAR(30)
);
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(50),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1),
    average_prep_time_mins INT,
    is_active VARCHAR(5)
);
CREATE TABLE delivery_agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100),
    city VARCHAR(50),
    join_date DATE,
    vehicle_type VARCHAR(30),
    agent_rating DECIMAL(2,1)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    agent_id INT,
    order_date DATE,
    order_time TIME,
    order_status VARCHAR(30),
    item_count INT,
    subtotal DECIMAL(10,2),
    discount DECIMAL(10,2),
    delivery_fee DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    delivered_at DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents (agent_id)
);

-- 6)
select* from customers limit 10;
select* from restaurants limit 10;
select* from delivery_agents limit 10;
select* from orders limit 10;
-- 7)
select count(*) from customers;
select count(*) from restaurants;
select count(*) from delivery_agents;
select count(*) from orders;

-- PART B 

-- 9)
select sum( customer_name is null),sum(email is null),sum(phone is null),sum(city is null),
                               sum(signup_date is null),sum(customer_segment is null) from customers;
select sum( restaurant_name is null),sum(city is null),sum(cuisine is null),sum(rating is null),
                                sum(average_prep_time_mins is null),sum(is_active is null) from restaurants;
select sum(agent_name is null),sum( city is null),sum(join_date is null),sum(vehicle_type is null),
								sum(agent_rating is null) from delivery_agents;
select sum(order_date is null),sum(order_time is null),sum(order_status is null),sum(item_count is null),sum(subtotal is null),
                      sum(discount is null),sum(total_amount is null),sum(payment_method is null),sum(delivered_at is null) from orders;
                      
-- 10)
select email, count(email) as duplicates from customers group by email having duplicates>1;
-- 11)
select customer_id, count(*) as duplicates from customers group by customer_id having duplicates>1;
select restaurant_id, count(*) as duplicates from restaurants group by restaurant_id having duplicates>1;
select agent_id, count(*) as duplicates from delivery_agents group by agent_id having duplicates>1;
select order_id, count(*) as duplicates from orders group by order_id having duplicates>1;
-- 12)
select* from orders where total_amount<=0;
-- 13)
select* from orders where discount>subtotal;
-- 14)
select order_id, item_count from orders where item_count<=0;
-- 15)
select order_id, order_status, delivered_at from orders where order_status='delivered' and delivered_at is null;
-- 16) 
select order_id, order_status, delivered_at from orders where order_status='cancelled' and delivered_at is not null;
-- 17)
select order_id,subtotal,discount,delivery_fee,total_amount,(subtotal - discount + delivery_fee) AS calculated_amount from orders
	                where total_amount<>(subtotal - discount + delivery_fee);
-- 18) 
select* from orders where customer_id is null or restaurant_id is null or agent_id is null;

-- PART C 
-- 19)
select* from orders where order_status='delivered';
-- 20)
select* from orders where payment_method='upi';
-- 21)
select* from orders where total_amount>1000;
-- 22) 
select* from customers where city='kochi';
-- 23)
select* from restaurants where rating>=4.5;
-- 24)
select count(*) as total_orders from orders;
-- 25)
select sum(total_amount) as total_revenue from orders where order_status='delivered';
-- 26)
select avg(total_amount) as aov from orders where order_status='delivered';
-- 27)
select min(total_amount) as lowest_amount, max(total_amount) as highest_amount, avg(total_amount) as avg_order_amount from orders;
-- 28)
select sum(discount) as total_discounts from orders;

-- PART D 
-- 29) 
select customer_id ,count(*) as total_orders from orders group by customer_id;
-- 30)
select customer_id ,sum(total_amount) as delivered_spending from orders where order_status='delivered' group by customer_id;
-- 31)
select customer_id ,sum(total_amount) as delivered_spending from orders where order_status='delivered' 
                                                   group by customer_id order by delivered_spending desc limit 10;
-- 32)
select restaurant_id, count(*) as order_count, sum(total_amount) as revenue from orders group by restaurant_id;
-- 33)
select restaurant_id, sum(total_amount) as revenue from orders where order_status='delivered' group by restaurant_id 
                                                                                              order by revenue desc limit 5;
-- 34)
select restaurant_id, avg(total_amount) as avg_order_value from orders where order_status='delivered' group by restaurant_id;
-- 35)
select city,count(*) as order_count, sum(case when order_status='delivered' then total_amount else 0 end) as revenue 
                                     from restaurants r join orders o on r.restaurant_id=o.restaurant_id group by city;
-- 36)
select c.city, count(distinct c.customer_id) as customer_count, count(o.order_id) as orders_count
                           from orders o left join customers c on o.customer_id=c.customer_id group by c.city;
-- 37)
select agent_id, count(*) as orders_count from orders group by agent_id;
-- 38)
select city, avg(agent_rating) as avg_rating from delivery_agents group by city;
-- 39)
select r.cuisine, count(o.order_id) AS total_orders from restaurants r join orders o on r.restaurant_id = o.restaurant_id
                                        group by r.cuisine order by total_orders desc;
-- 40)
select payment_method, sum(total_amount) as revenue from orders where order_status='delivered' group by payment_method;
-- 41)
select customer_id,count(*) as total_orders from orders group by customer_id having total_orders>5;
-- 42)
select r.restaurant_id,r.restaurant_name , count(o.order_id) as total_orders from restaurants r left join orders o on r.restaurant_id=o.restaurant_id
                                                                                    group by r.restaurant_id having total_orders=0;
-- 43)
select a.agent_id,a.agent_name , count(o.order_id) as total_orders from delivery_agents a left join orders o on a.agent_id=o.agent_id
																	group by a.agent_id, a.agent_name having total_orders=0;
                                                                    
-- PART E 
-- 44)
select order_date,count(order_id) AS total_orders,sum(case when order_status='delivered' then total_amount else 0 end) as daily_revenue
                               from orders group by order_date order by order_date;
-- 45)
select year(order_date) as order_year,month(order_date) as order_month,sum(total_amount) as monthly_revenue from orders
                     where order_status='delivered' group by year(order_date), month(order_date) order by order_year, order_month;
-- 46)
select year(order_date) as order_year,sum(total_amount) as yearly_revenue from orders
                                      where order_status = 'delivered' group by year(order_date) order by order_year;
-- 47)
select case when dayofweek(order_date) in (1, 7) then 'weekend' else 'weekday' end as day_type,count(order_id) as total_orders,
    sum(case when order_status='delivered' then total_amount else 0 end) as total_revenue from orders group by day_type;
-- 48)
select dayname(order_date) as weekday,count(order_id) as total_orders from orders
                                                         group by dayname(order_date) order by total_orders desc limit 1;
-- 49)
select year(order_date) as order_year, monthname(order_date) as order_month, sum(total_amount) as monthly_revenue from orders
                           where order_status = 'delivered' group by year(order_date), monthname(order_date) order by monthly_revenue desc limit 1;
-- 50)
select year(order_date) as order_year,month(order_date) as order_month,count(order_id) as delivered_orders,avg(total_amount) as monthly_aov
                   from orders where order_status = 'delivered' group by year(order_date), month(order_date) order by order_year, order_month;
-- 51)
select year(order_date) as order_year, sum(total_amount) as revenue from orders where order_status='delivered' group by order_year;
-- 52)
select case when order_time>='12:00:00' and order_time<'15:00:00' then 'lunch' when order_time>='19:00:00' and order_time<'22:00:00' then 'dinner'
             end as meal_period, count(order_id) as total_orders from orders 
             where order_time >= '12:00:00' and order_time < '15:00:00' or order_time >= '19:00:00' and order_time < '22:00:00'
             group by meal_period;
-- 53)
with monthly_revenue as (select year(order_date) as year,month(order_date) as month,sum(total_amount) as revenue from orders
    where order_status = 'delivered' group by year(order_date),month(order_date))
select year,month,revenue,round((revenue - lag(revenue) over (order by year, month))/ lag(revenue) over (order by year,month) * 100,2
    ) as monthly_growth_percentage from monthly_revenue;
    
-- PART F 
-- 54)
select order_id,customer_name,restaurant_name,total_amount from orders o join customers c on o.customer_id = c.customer_id
       join restaurants r on o.restaurant_id = r.restaurant_id order by order_id;
-- 55)
select o.order_id,c.city as customer_city,r.city as restaurant_city,a.agent_name from orders o join customers c on o.customer_id = c.customer_id
	 join restaurants r on o.restaurant_id = r.restaurant_id join delivery_agents a on o.agent_id = a.agent_id order by order_id;
-- 56)
select c.customer_id,c.customer_name,sum(o.total_amount) as total_revenue from customers c join orders o on c.customer_id = o.customer_id
      where o.order_status = 'Delivered' group by c.customer_id, c.customer_name order by customer_id;
-- 57)
select c.customer_id,c.customer_name,count(o.order_id) as total_orders from customers c left join orders o on c.customer_id = o.customer_id
     group by c.customer_id, c.customer_name order by c.customer_id;
-- 58)
select r.restaurant_id,r.restaurant_name,count(o.order_id) as total_orders from restaurants r left join orders o on r.restaurant_id = o.restaurant_id
            group by r.restaurant_id, r.restaurant_name order by r.restaurant_id;
-- 59)
select a.agent_id,a.agent_name,count(o.order_id) as completed_orders,round(avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)),2
    ) as avg_delivery_duration from delivery_agents a left join orders o on a.agent_id = o.agent_id where o.order_status = 'Delivered'
    group by a.agent_id, a.agent_name order by a.agent_id;
    
-- 60)
select
    o.order_id,c.customer_id,c.customer_name,c.city as customer_city,r.restaurant_id,r.restaurant_name,r.cuisine,
    r.city as restaurant_city,a.agent_id,a.agent_name,a.city as agent_city,o.order_date,o.order_time,
    o.order_status,o.item_count,o.subtotal,o.discount,o.delivery_fee,o.total_amount,o.payment_method,o.delivered_at
from orders o join customers c on o.customer_id = c.customer_id join restaurants r on o.restaurant_id = r.restaurant_id
    join delivery_agents a on o.agent_id = a.agent_id order by o.order_id;
    
-- 61)
select
    o.order_id,r.restaurant_name,r.city as restaurant_city,a.agent_name,a.city as agent_city,
    case when r.city = a.city then 'same city' else 'different city' end as city_comparison
from 
    orders o join restaurants r on o.restaurant_id = r.restaurant_id join delivery_agents a on o.agent_id = a.agent_id order by o.order_id;
    
-- PART G 
-- 62)
with customer_spending as (
    select c.customer_id,c.customer_name,sum(o.total_amount) as total_spending
    from customers c left join orders o on c.customer_id = o.customer_id
	where o.order_status = 'Delivered'
    group by c.customer_id, c.customer_name
)
select customer_id, customer_name,total_spending from customer_spending where total_spending > (select avg(total_spending) from customer_spending)
order by customer_id ;

-- 63)
with restaurant_revenue as (
   select r.restaurant_id,r.restaurant_name, sum(total_amount) as revenue
   from restaurants r left join orders o on r.restaurant_id=o.restaurant_id
   where order_status='delivered'
   group by r.restaurant_id,r.restaurant_name)
select restaurant_id,restaurant_name,revenue from restaurant_revenue where revenue>(select avg(revenue) from restaurant_revenue)
order by restaurant_id;

-- 64)
select* from orders where total_amount> (select avg(total_amount) from orders) order by order_id;
-- 65)
with restaurant_revenue as(
select 
r.restaurant_id, r.restaurant_name , sum(o.total_amount) as total_revenue from restaurants r left join orders o on r.restaurant_id=o.restaurant_id
   where o.order_status='delivered' group by r.restaurant_id, r.restaurant_name)
select * from restaurant_revenue order by total_revenue desc limit 1 offset 1;

-- 66)
with monthly_revenue as(
select year(order_date) as year,month(order_date) as month , sum(total_amount) as monthly_revenue from orders where order_status='delivered' 
group by year(order_date),month(order_date) )
select* from monthly_revenue order by year,month;

-- 67)
with customer_spending as (
    select c.customer_id,c.customer_name,sum(o.total_amount) as total_spending
    from customers c join orders o on c.customer_id = o.customer_id
    where o.order_status ='delivered'
    group by c.customer_id, c.customer_name)
select* from customer_spending where total_spending > 10000 order by customer_id;

-- 68)
with restaurant_revenue as (
    select r.restaurant_id,r.restaurant_name,sum(o.total_amount) as revenue from restaurants r join orders o on r.restaurant_id=o.restaurant_id where order_status ='delivered' group by r.restaurant_id),
restaurant_orders as (
    select r.restaurant_id,count(o.order_id) as total_orders from restaurants r join orders o on r.restaurant_id=o.restaurant_id group by r.restaurant_id)
select a.restaurant_id,a.restaurant_name, revenue, total_orders from restaurant_revenue a left join restaurant_orders b on a.restaurant_id=b.restaurant_id order by a.restaurant_id;

-- 69)
with customer_restaurants as (
    select c.customer_id,c.customer_name,count(distinct o.restaurant_id) as total_restaurants
    from customers c join orders o on c.customer_id = o.customer_id
    group by c.customer_id, c.customer_name)
select * from customer_restaurants where total_restaurants > 3 order by customer_id;

-- 70)
select c.customer_id,c.customer_name from customers c where not exists (select * from orders o where o.customer_id = c.customer_id and o.order_status = 'delivered');

-- PART H 
-- 71)
select r.restaurant_id,r.restaurant_name, sum(total_amount) as revenue, rank() over (order by sum(o.total_amount) desc) as revenue_rank
       from restaurants r left join orders o on r.restaurant_id = o.restaurant_id
       where order_status='delivered'
       group by r.restaurant_id,r.restaurant_name;
       
-- 72)
select
    c.customer_id,c.customer_name,sum(o.total_amount) as total_spending,dense_rank() over (order by sum(o.total_amount) desc) as spending_rank
from customers c join orders o on c.customer_id = o.customer_id
where o.order_status ='delivered'
group by c.customer_id, c.customer_name;

-- 73)
select
    a.agent_id,a.agent_name,count(o.order_id) as completed_deliveries,rank() over (order by count(o.order_id) desc) as delivery_rank
from delivery_agents a left join orders o on a.agent_id = o.agent_id
where o.order_status = 'delivered'
group by a.agent_id, a.agent_name;

-- 74)
select
    order_date,sum(total_amount) as daily_revenue,sum(sum(total_amount)) over (order by order_date) as running_total
from orders where order_status = 'delivered' group by order_date;

-- 75)
select
    date_format(order_date, '%Y-%m') as month,sum(total_amount) as monthly_revenue,round(avg(sum(total_amount)) over (order by date_format(order_date, '%Y-%m')
    rows 2 preceding), 2) as moving_average
from orders
where order_status = 'delivered'
group by month
order by month;

-- 76)
select year(order_date) as year,month(order_date) as month, sum(total_amount) as revenue,
          lag(sum(total_amount)) over(order by year(order_date),month(order_date)) as previous_revenue
from orders where order_status='delivered'
group by year(order_date),month(order_date) ;

-- 77)
select year(order_date) as year,month(order_date) as month, sum(total_amount) as revenue,
          lead(sum(total_amount)) over(order by year(order_date),month(order_date)) as next_month_revenue
from orders where order_status='delivered'
group by year(order_date),month(order_date) ;

-- 78)
select
    r.restaurant_id,r.restaurant_name,sum(o.total_amount) as revenue,round(sum(o.total_amount) * 100 /sum(sum(o.total_amount)) over (),2) as revenue_percentage
from restaurants r join orders o on r.restaurant_id = o.restaurant_id
where o.order_status='delivered'
group by r.restaurant_id, r.restaurant_name
order by r.restaurant_id;

-- 79)
select
    c.customer_id,c.customer_name,min(o.order_date) as first_order,max(o.order_date) as latest_order
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
order by c.customer_id;

-- 80)
with restaurant_ranking as (
    select r.city,r.restaurant_id,r.restaurant_name,sum(o.total_amount) as revenue,
             dense_rank() over (partition by r.city order by sum(o.total_amount) desc) as restaurant_rank
    from restaurants r join orders o on r.restaurant_id = o.restaurant_id
    where o.order_status='delivered'
    group by r.city, r.restaurant_id, r.restaurant_name)
select* from restaurant_ranking where restaurant_rank<= 3;

-- PART I 
-- 81)
select c.customer_id,c.customer_name,sum(o.total_amount) as revenue from customers c join orders o on c.customer_id = o.customer_id
   where o.order_status='delivered' group by c.customer_id, c.customer_name order by revenue desc limit 5;

-- 82)
select
    r.city,sum(o.total_amount) as revenue,round(sum(o.total_amount)*100/sum(sum(total_amount)) over() ,2)  as revenue_percentage
from restaurants r join orders o on r.restaurant_id = o.restaurant_id
where o.order_status='delivered'
group by r.city;

-- 83)
select city from customers
union
select city from restaurants;

-- 84) & 85)
select distinct c.city from customers c join restaurants r on c.city=r.city;
-- 86)
select c.customer_id,c.customer_name from customers c where not exists (select 1 from orders o where o.customer_id = c.customer_id);
-- 87)
select
    r.restaurant_id,r.restaurant_name,sum(o.total_amount) as revenue,round(sum(o.total_amount)*100/sum(sum(total_amount)) over() ,2) as revenue_share
from restaurants r left join orders o on r.restaurant_id = o.restaurant_id and o.order_status='delivered'
group by r.restaurant_id, r.restaurant_name order by restaurant_id;

-- PART J 
-- 88)
select order_id,order_date,order_time,delivered_at,timestampdiff(minute,timestamp(order_date, order_time),delivered_at) as delivery_duration_minutes
from orders where order_status='delivered';

-- 89)
select a.agent_id,a.agent_name,round(avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)),2) as avg_delivery_duration
from delivery_agents a join orders o on a.agent_id = o.agent_id where o.order_status='delivered'
group by a.agent_id, a.agent_name order by agent_id;

-- 90)
select
    a.agent_id,a.agent_name,round(avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)),2) as avg_delivery_duration
from delivery_agents a join orders o on a.agent_id = o.agent_id
where o.order_status='delivered' group by a.agent_id, a.agent_name order by avg_delivery_duration limit 5;

-- 91)
select order_id,agent_id,timestampdiff(minute,timestamp(order_date, order_time),delivered_at) as delivery_duration_minutes
from orders
where order_status='delivered' and timestampdiff(minute,timestamp(order_date, order_time),delivered_at)>45;

-- 92)
select
    r.restaurant_id,r.restaurant_name,round(avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)),2) as avg_delivery_duration
from restaurants r join orders o on r.restaurant_id = o.restaurant_id
where o.order_status='delivered'
group by r.restaurant_id, r.restaurant_name order by restaurant_id;

-- 93)
select count(*) as total_orders, round(sum(case when order_status = 'cancelled' then 1 else 0 end) * 100 /count(*), 2) as cancellation_rate
from orders;

-- 94)
select a.agent_id,a.agent_name,count(o.order_id) as completed_deliveries,
     round(avg(timestampdiff(minute,timestamp(o.order_date, o.order_time),o.delivered_at)), 2) as avg_delivery_duration,a.agent_rating
from delivery_agents a join orders o on a.agent_id = o.agent_id where o.order_status='delivered'
group by a.agent_id, a.agent_name, a.agent_rating
order by agent_id;

-- PART K - MANAGEMENT KPI REPORT

-- 95) Total orders
select count(*) as total_orders from orders;

-- 96) Delivered orders
select count(*) as delivered_orders from orders where order_status='delivered';

-- 97) Cancelled orders and cancellation rate
select
    count(*) as total_orders,sum(case when order_status='cancelled' then 1 else 0 end) as cancelled_orders,
    round(sum(case when order_status='cancelled' then 1 else 0 end)*100/count(*),2) as cancellation_rate_percentage
from orders;

-- 98) Total delivered revenue
select sum(total_amount) as total_delivered_revenue from orders where order_status='delivered';

-- 99) Average order value
select round(avg(total_amount), 2) as average_order_value from orders where order_status='delivered';

-- 100) Number of active restaurants
select count(*) as active_restaurants from restaurants where is_active='yes';

-- 101) Active customers
select count(distinct customer_id) as active_customers from orders where order_status='delivered';

-- 102) Average delivery duration
select round(avg(timestampdiff(minute,timestamp(order_date, order_time),delivered_at)),2) as avg_delivery_duration from orders where order_status='delivered';
    
-- 103) Top-performing restaurant
select r.restaurant_id,r.restaurant_name,sum(o.total_amount) as total_revenue
 from restaurants r join orders o on r.restaurant_id = o.restaurant_id
where o.order_status='delivered' group by r.restaurant_id, r.restaurant_name
order by total_revenue desc limit 1;

-- 104) Top-performing city
select r.city,sum(o.total_amount) as total_revenue from restaurants r join orders o on r.restaurant_id = o.restaurant_id
where o.order_status='delivered' group by r.city order by total_revenue desc limit 1;

-- 105) Best-performing delivery agent
select a.agent_id,a.agent_name,count(o.order_id) as completed_deliveries
from delivery_agents a join orders o on a.agent_id = o.agent_id
where o.order_status='delivered'
group by a.agent_id, a.agent_name order by completed_deliveries desc limit 1;