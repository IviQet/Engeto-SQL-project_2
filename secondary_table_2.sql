--secondary table final_2

create table t_ivana_kvetonova_project_sql_secondary_final as
	select  
	e.gdp as hdp,
	e.year as rok,
	c.country as zeme
	from economies e 
	inner join countries c on e.country = c.country
	where e.gdp is not null;

select *
from t_ivana_kvetonova_project_sql_secondary_final ;