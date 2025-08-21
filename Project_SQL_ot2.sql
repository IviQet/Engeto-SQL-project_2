--OTAZKA 2
--Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období v dostupných datech cen a mezd?


create view kvetonova_otazka_2 as (
	select potravina
	,rok
	,round(avg(case
		when prumerna_cena != 0 then prumerna_mzda / prumerna_cena
    	else null
	end),0) as pocet_potraviny_na_mzdu
	,jednotka
	from t_ivana_kvetonova_project_sql_primary_final t
	where rok in (2006, 2018)
	and potravina in ('Mléko polotučné pasterované','Chléb konzumní kmínový')
	group by rok, potravina, jednotka
	order by rok, potravina, jednotka
	);

select *
from kvetonova_otazka_2;