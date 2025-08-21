--OTAZKA 5
--Má výška HDP vliv na změny ve mzdách a cenách potravin? 
--Neboli, pokud HDP vzroste výrazněji v jednom roce, projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem?

create view kvetonova_otazka_5 as (
	select s.zeme,
	s.rok,
	s.hdp,
	p.prumerna_mzda,
	p.prumerna_cena
	from t_ivana_kvetonova_project_sql_secondary_final s 
	left join t_ivana_kvetonova_project_sql_primary_final p on s.rok = p.rok
);

select *
from kvetonova_otazka_5 ;

with zmeny_hdp as (
	select zeme,
	rok,
	hdp,
	lag (hdp) over (partition by zeme order by rok) as predchozi_hdp,
	case 
		when lag(hdp) over (partition by zeme order by rok) is not null and lag (hdp) over (partition by zeme order by rok) != 0
		then (hdp - lag(hdp) over (partition by zeme order by rok)) / lag(hdp) over (partition by zeme order by rok) * 100
		else null
	end as perc_zmena_hdp
	from kvetonova_otazka_5
),
zmeny_mzda_cena as (
	select zeme,
	rok,
	prumerna_mzda,
	prumerna_cena,
	lag(prumerna_mzda) over (partition by zeme order by rok) as predchozi_mzda,
    lag(prumerna_cena) over (partition by zeme order by rok) as predchozi_cena,
    case 
      	when lag(prumerna_mzda) over (partition by zeme order by rok) is not null and lag(prumerna_mzda) over (partition by zeme order by rok) != 0
        then (prumerna_mzda - lag(prumerna_mzda) over (partition by zeme order by rok)) / lag(prumerna_mzda) over (partition by zeme order by rok) * 100
      	else null
    end as perc_zmena_mzdy,
    case 
      	when lag(prumerna_cena) over (partition by zeme order by rok) is not null and lag(prumerna_cena) over (partition by zeme order by rok) != 0
        then (prumerna_cena - lag(prumerna_cena) over (partition by zeme order by rok)) / lag(prumerna_cena) over (partition by zeme order by rok) * 100
      	else  null
    end as perc_zmena_ceny
    from kvetonova_otazka_5
),
hdp_posunute as (
	select zeme,
	rok + 1 as rok,
    perc_zmena_hdp
    from zmeny_hdp
)

select m.zeme,
m.rok,
round(h.perc_zmena_hdp::numeric, 2) as perc_zmena_hdp,
round(m.perc_zmena_mzd::numericy, 2) as perc_zmena_mzdy,
round(m.perc_zmena_ceny::numeric, 2) as perc_zmena_ceny
from zmeny_mzda_cena m
left join hdp_posunute h on m.zeme = h.zeme and m.rok = h.rok
where h.perc_zmena_hdp is not null;

