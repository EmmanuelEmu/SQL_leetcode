USE leetcode;

Create table If Not Exists Activity (player_id int, device_id int, event_date date, games_played int);
Truncate table Activity;
insert into Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-01', '5');
insert into Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-02', '6');
insert into Activity (player_id, device_id, event_date, games_played) values ('2', '3', '2017-06-25', '1');
insert into Activity (player_id, device_id, event_date, games_played) values ('3', '1', '2016-03-02', '0');
insert into Activity (player_id, device_id, event_date, games_played) values ('3', '4', '2018-07-03', '5');


drop table Activity;


WITH one_player AS (
    SELECT 
        player_id, 
        MIN(event_date) AS login_date, 
        DATE_ADD(MIN(event_date), INTERVAL 1 DAY) AS next_day
    FROM Activity
    GROUP BY player_id
)

SELECT ROUND(COUNT(ac.player_id)/(SELECT count(distinct player_id) from Activity), 2) as fraction
FROM Activity as ac
inner join one_player
on one_player.player_id = ac.player_id
where one_player.next_day = ac.event_date;

