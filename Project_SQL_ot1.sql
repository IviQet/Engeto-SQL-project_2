-- OTAZKA 1:
--Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?

create view kvetonova_otazka_1 as (
select 
	odvetvi
	,rok
	,prumerna_mzda
	,lag(prumerna_mzda) over (partition by odvetvi order by prumerna_mzda) as poradi_platu
	,case 
		when prumerna_mzda > lag(prumerna_mzda) over (partition by odvetvi order by prumerna_mzda) then 'Rostlo'
		when prumerna_mzda < lag(prumerna_mzda) over (partition by odvetvi order by prumerna_mzda) then 'Klesalo'
		else 'Beze změny'
	end as srovnani
from t_ivana_kvetonova_project_sql_primary_final t
group by odvetvi, rok, prumerna_mzda
order by odvetvi, rok, prumerna_mzda
);

select *
from kvetonova_otazka_1
where srovnani = 'Klesalo';