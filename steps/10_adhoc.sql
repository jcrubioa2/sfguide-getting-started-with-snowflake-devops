SELECT *
FROM TABLE(QUICKSTART_PROD.INFORMATION_SCHEMA.TASK_HISTORY(
    SCHEDULED_TIME_RANGE_START=>DATEADD('minute',-2,CURRENT_TIMESTAMP()),
    RESULT_LIMIT => 100))
where query_id is not null
ORDER BY SCHEDULED_TIME DESC;

 select *
        from silver.attractions limit 10;

select * from vacation_spots;


select *
    from silver.flights_from_home flight
    left join silver.weather_joined_with_major_cities city on city.geo_name = flight.arrival_city
    --left join silver.attractions att on att.geo_name = city.geo_name
    limit 10;

select *
    from silver.flights_from_home flight limit 10;

select * from
silver.weather_joined_with_major_cities limit 10;