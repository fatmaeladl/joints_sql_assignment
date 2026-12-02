create database joins;
use joins;
create table movies(
movie_id int auto_increment primary key,
title varchar(255),
budget int
);
create table credits (
id int primary key,
movie_id int,
person_name varchar(255),
role varchar(100),
character_name varchar(255),
credit_type varchar(100),
gender varchar(20),
country varchar(100),
pay bigint,
order_index int,
foreign key (movie_id) references movies(movie_id)
);

create table ratings (
user_id int,
movie_id int,
rating float,
primary key (user_id, movie_id),
foreign key (movie_id) references movies(movie_id)
);
select * from ratings;
select * from cerdits;
select * from movies;
--------------------------------------------------------
select movie_id from ratings;
select movies.title, ratings.rating from movies inner join ratings on movies.movie_id = ratings.movie_id;
select distinct movies.title, movies.budget from movies inner join ratings on movies.movie_id = ratings.movie_id;
select distinct movies.*from movies inner join credits on movies.movie_id = credits.movie_id;
select movies.title, ratings.rating from movies left join ratings on movies.movie_id = ratings.movie_id;
select movies.title from movies left join ratings on movies.movie_id = ratings.movie_id where ratings.movie_id is null;
select movies.movie_id, ratings.movie_id from movies left join ratings on movies.movie_id = ratings.movie_id 
union
select movies.movie_id, ratings.movie_id from movies right join ratings on movies.movie_id = ratings.movie_id;
select movies.movie_id from movies left join ratings on movies.movie_id = ratings.movie_id where ratings.movie_id is null
union
select ratings.movie_id from ratings left join movies on ratings.movie_id = movies.movie_id where movies.movie_id is null;
select movie_id from movies
union
select movie_id from ratings;
select movie_id from movies
union all
select movie_id from ratings;
select title as information from movies
union all
select cast(user_id as char) as information from ratings;
select movie_id, count(distinct user_id) as users_count from ratings group by movie_id having count(distinct user_id) > 10;
select movie_id, avg(rating) as average_rating from ratings group by movie_id
having avg(rating) > (
    select avg(rating)
    from ratings
);
select distinct movies.title from movies 
inner join credits on movies.movie_id = credits.movie_id
left join ratings on movies.movie_id = ratings.movie_id where ratings.movie_id is null;