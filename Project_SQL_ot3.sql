--OTAZKA 3
--Která kategorie potravin zdražuje nejpomaleji (je u ní nejnižší percentuální meziroční nárůst)?

create view kvetonova_otazka_3 as(
	select rok
	,potravina
	,prumerna_cena
	,lag(prumerna_cena) over (partition by potravina order by rok) as cena_predchozi_rok
	,case 
		when lag(prumerna_cena) over (partition by potravina order by rok) is not null 
		then ((prumerna_cena - lag(prumerna_cena) over (partition by potravina order by rok)) /
			lag(prumerna_cena) over (partition by potravina order by rok)) * 100
		else null
	end as percentualni_mezirocni_rust
    from t_ivana_kvetonova_project_sql_primary_final t
);

with cte_prumerne_mezirocni_ceny as (
	select potravina
	,rok
	,percentualni_mezirocni_rust
	,dense_rank() over (partition by potravina order by percentualni_mezirocni_rust asc) as cislovani
	from kvetonova_otazka_3 k )

select potravina
,rok
,percentualni_mezirocni_rust
from cte_prumerne_mezirocni_ceny 
where cislovani = 1
order by percentualni_mezirocni_rust asc;