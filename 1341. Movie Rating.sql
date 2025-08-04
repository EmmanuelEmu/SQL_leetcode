use leetcode;


Create table If Not Exists Movies (movie_id int, title varchar(30));
Create table If Not Exists Users (user_id int, name varchar(30));
Create table If Not Exists MovieRating (movie_id int, user_id int, rating int, created_at date);
Truncate table Movies;
insert into Movies (movie_id, title) values ('1', 'Avengers');
insert into Movies (movie_id, title) values ('2', 'Frozen 2');
insert into Movies (movie_id, title) values ('3', 'Joker');
Truncate table Users;
insert into Users (user_id, name) values ('1', 'Daniel');
insert into Users (user_id, name) values ('2', 'Monica');
insert into Users (user_id, name) values ('3', 'Maria');
insert into Users (user_id, name) values ('4', 'James');
Truncate table MovieRating;
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '1', '3', '2020-01-12');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '2', '4', '2020-02-11');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '3', '2', '2020-02-12');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('1', '4', '1', '2020-01-01');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('2', '1', '5', '2020-02-17');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('2', '2', '2', '2020-02-01');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('2', '3', '2', '2020-03-01');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('3', '1', '3', '2020-02-22');
insert into MovieRating (movie_id, user_id, rating, created_at) values ('3', '2', '4', '2020-02-25');





-- Corrected version using subqueries to handle ordering
SELECT results FROM (
    SELECT name AS results, 1 as query_order
    FROM Users AS usr
    JOIN (
        SELECT user_id, COUNT(user_id) as rating_count
        FROM MovieRating
        GROUP BY user_id
        ORDER BY COUNT(user_id) DESC, user_id ASC
    ) AS highestUser ON highestUser.user_id = usr.user_id
    ORDER BY highestUser.rating_count DESC, name ASC
    LIMIT 1
) AS user_result

UNION ALL

SELECT results FROM (
    SELECT mv.title AS results, 2 as query_order
    FROM Movies AS mv
    JOIN (
        SELECT movie_id, AVG(rating) AS avgRating
        FROM MovieRating
        WHERE created_at LIKE '2020-02%'
        GROUP BY movie_id
    ) AS ratedMovies ON mv.movie_id = ratedMovies.movie_id
    ORDER BY ratedMovies.avgRating DESC, mv.title ASC
    LIMIT 1
) AS movie_result;


