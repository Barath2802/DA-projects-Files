create database football_capstone_project;
use football_capstone_project;
show tables;
-- Performance Analysis
select * from football_data_merged;
select sum(assists) as total_assists,player_name,season
from football_data_merged
group by player_name,season
order by total_assists desc;

select player_name,count(goals) as count_goals
from football_data_merged
group by player_name
order by count_goals desc limit 10;

select foot,avg(goals) as avg_goals
from football_data_merged
group by foot
order by avg_goals desc;
select * from football_data_merged;

-- Player and Market value Analysis
select player_name,sum(market_value_in_eur) as Total_sales
from football_data_merged
group by player_name
order by Total_sales desc limit 10;

select position_x,avg(market_value_in_eur)  as avg_market_value
from football_data_merged
group by position_x
order by avg_market_value desc ;

-- Team Comparison
SELECT player_name, COUNT(goals) AS Count_goals
FROM football_data_merged
WHERE season BETWEEN 2012 AND 2017
GROUP BY player_name;

-- Attendence and Stadium Analysis
select s.stadium,sum(s.attendance) from football_data_merged as s
group by s.stadium
order by sum(s.attendance)  desc limit 10;

-- Referee Analysis
select s.referee,avg(s.attendance) from football_data_merged as s
group by s.referee 
order by avg(s.attendance) desc limit 10;

-- Event Analysis
select s.stadium ,count(s.goals) from football_data_merged as s
group by s.stadium 
order by count(s.goals) desc limit 10;

-- Competition Analysis
select  s.season,s.competition_type,avg(attendance) from football_data_merged as s
group by s.season ,s.competition_type
order by avg(attendance) desc limit 10;

-- Contract Management
select s.agent_name,sum(s.market_value_in_eur) from football_data_merged as s
group by s.agent_name
order by sum(s.market_value_in_eur) desc limit 5 ;

-- Stored Procedure
DELIMITER 
CREATE PROCEDURE sp_display_football()
BEGIN
select * from football_data_merged;
END;
call sp_display_football();

