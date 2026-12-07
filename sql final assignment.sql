create database elearning_db;
use elearning_db;
create table learners (
    learner_id int primary key,
    full_name varchar(100),
    country varchar(50)
);
create table courses (
    course_id int primary key,
    course_name varchar(100),
    category varchar(50),
    unit_price decimal(10,2)
);
create table purchases (
    purchase_id int primary key,
    learner_id int,
    course_id int,
    quantity int,
    purchase_date date,
    foreign key (learner_id) references learners(learner_id),
    foreign key (course_id) references courses(course_id)
);
insert into learners values
(1, 'jeeva', 'india'),
(2, 'arun', 'india'),
(3, 'priya', 'usa'),
(4, 'david', 'usa'),
(5, 'sara', 'india');
insert into courses values
(101, 'sql basics', 'beginner', 3000),
(102, 'excel analytics', 'beginner', 5000),
(103, 'python analytics', 'data science', 8000),
(104, 'power bi dashboard', 'business intelligence', 10000),
(105, 'machine learning', 'advanced', 15000);
insert into purchases values
(1, 1, 103, 2, '2026-01-10'),
(2, 1, 104, 1, '2026-01-15'),
(3, 2, 101, 1, '2026-02-05'),
(4, 2, 102, 2, '2026-02-10'),
(5, 3, 103, 1, '2026-03-01'),
(6, 3, 102, 1, '2026-03-05'),
(7, 4, 104, 2, '2026-03-15'),
(8, 5, 101, 1, '2026-04-01');
show tables;

select * from learners;
select * from courses;
select * from purchases;
/* INNER JOIN*/
select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category,
    p.quantity,
    format(c.unit_price * p.quantity, 2) as total_amount,
    p.purchase_date
from purchases p
inner join learners l
on p.learner_id = l.learner_id
inner join courses c
on p.course_id = c.course_id
order by (c.unit_price * p.quantity) desc;
    /* LEFT JOIN */
select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category,
    p.quantity,
    format(c.unit_price * p.quantity, 2) as total_amount,
    p.purchase_date
from learners l
left join purchases p
on l.learner_id = p.learner_id
left join courses c
on p.course_id = c.course_id
order by (c.unit_price * p.quantity) desc;
  /*RIGHT JOIN */
select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category,
    p.quantity,
    format(c.unit_price * p.quantity, 2) as total_amount,
    p.purchase_date
from purchases p
right join courses c
on p.course_id = c.course_id
left join learners l
on p.learner_id = l.learner_id
order by (c.unit_price * p.quantity) desc;



select
    l.full_name,
    l.country,
    round(coalesce(sum(c.unit_price * p.quantity), 0), 2) as total_spending
from learners l
left join purchases p
on l.learner_id = p.learner_id
left join courses c
on p.course_id = c.course_id
group by l.learner_id, l.full_name, l.country
order by total_spending desc;

select
    c.course_name,
    sum(p.quantity) as total_quantity
from courses c
inner join purchases p
on c.course_id = p.course_id
group by c.course_id, c.course_name
order by total_quantity desc
limit 3;

select
    c.category,
    sum(c.unit_price * p.quantity) as total_revenue,
    count(distinct p.learner_id) as unique_learners
from courses c
left join purchases p
on c.course_id = p.course_id
group by c.category
order by total_revenue desc;

select
    l.full_name,
    count(distinct c.category) as total_categories
from learners l
inner join purchases p
on l.learner_id = p.learner_id
inner join courses c
on p.course_id = c.course_id
group by l.learner_id, l.full_name
having count(distinct c.category) > 1;

select
    c.course_id,
    c.course_name,
    c.category
from courses c
left join purchases p
on c.course_id = p.course_id
where p.purchase_id is null;

select
    l.full_name,
    sum(c.unit_price * p.quantity) as total_spending
from learners l
inner join purchases p
on l.learner_id = p.learner_id
inner join courses c
on p.course_id = c.course_id
group by l.learner_id, l.full_name
having sum(c.unit_price * p.quantity) >
(
    select avg(learner_total)
    from
    (
        select
            coalesce(sum(c2.unit_price * p2.quantity), 0) as learner_total
        from learners l2
        left join purchases p2
        on l2.learner_id = p2.learner_id
        left join courses c2
        on p2.course_id = c2.course_id
        group by l2.learner_id
    ) as average_spending
);

select
    course_name,
    category,
    unit_price
from courses
where unit_price > any
(
    select unit_price
    from courses
    where category = 'beginner'
);


select
    l.full_name,
    l.country,
    sum(c.unit_price * p.quantity) as total_spending
from learners l
inner join purchases p
on l.learner_id = p.learner_id
inner join courses c
on p.course_id = c.course_id
group by l.learner_id, l.full_name, l.country
having sum(c.unit_price * p.quantity) >
(
    select avg(
        (
            select coalesce(sum(c2.unit_price * p2.quantity), 0)
            from purchases p2
            inner join courses c2
            on p2.course_id = c2.course_id
            where p2.learner_id = l2.learner_id
        )
    )
    from learners l2
    where l2.country = l.country
);
  
  with learner_spending as
(
    select
        l.learner_id,
        l.full_name,
        coalesce(sum(c.unit_price * p.quantity), 0) as total_spending
    from learners l
    left join purchases p
    on l.learner_id = p.learner_id
    left join courses c
    on p.course_id = c.course_id
    group by l.learner_id, l.full_name
)
select *
from learner_spending
where total_spending > 10000;

select
    l.full_name,
    sum(c.unit_price * p.quantity) as total_spending,
    case
        when sum(c.unit_price * p.quantity) > 15000
            then 'high value'
        when sum(c.unit_price * p.quantity) >= 8000
            then 'medium value'
        else 'low value'
    end as learner_category
from learners l
inner join purchases p
on l.learner_id = p.learner_id
inner join courses c
on p.course_id = c.course_id
group by l.learner_id, l.full_name;


select
    c.course_name,
    ifnull(count(p.purchase_id), 0) as purchase_count
from courses c
left join purchases p
on c.course_id = p.course_id
group by c.course_id, c.course_name;


create view category_performance_views as
select
    c.category,
    coalesce(sum(c.unit_price * p.quantity), 0) as total_revenue,
    count(p.purchase_id) as number_of_purchases,
    coalesce(avg(c.unit_price * p.quantity), 0) as average_revenue_per_purchase
from courses c
left join purchases p
on c.course_id = p.course_id
group by c.category;
select * from category_performance_view;
