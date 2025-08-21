--OTAZKA 4
--Existuje rok, ve kterém byl meziroční nárůst cen potravin výrazně vyšší než růst mezd (větší než 10 %)?

create view kvetonova_otazka_4 as(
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
    ,odvetvi
    ,prumerna_mzda
    ,lag(prumerna_mzda) over (partition by odvetvi order by rok) as mzda_predchozi_rok
	,case 
		when lag(prumerna_mzda) over (partition by odvetvi order by rok) is not null 
		then ((prumerna_mzda - lag(prumerna_mzda) over (partition by odvetvi order by rok)) /
            lag(prumerna_mzda) over (partition by odvetvi order by rok)) * 100
        else null
    end as percentualni_mezirocni_rust_mezd
    from t_ivana_kvetonova_project_sql_primary_final t
);

select distinct rok
from kvetonova_otazka_4
where percentualni_mezirocni_rust is not null
and percentualni_mezirocni_rust_mezd is not null 
and (percentualni_mezirocni_rust - percentualni_mezirocni_rust_mezd) > 10
order by rok asc;