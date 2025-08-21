--vytvoreni finalni tabulky primary

create table t_ivana_kvetonova_project_sql_primary_final (
rok int, cena_potraviny decimal, potravina varchar(150), cena_za_jednotku decimal, jednotka varchar (5), prumerna_cena decimal, prumerna_mzda decimal, odvetvi varchar (150)
);

insert into t_ivana_kvetonova_project_sql_primary_final (
rok, cena_potraviny, potravina, cena_za_jednotku, jednotka, prumerna_mzda, odvetvi
)
select 
	date_part('year', cp.date_from) as rok,
	cp.value as cena_potraviny,
	cpc.name as potravina,
	cpc.price_value,
	cpc.price_unit,
	pay.value as prumerna_mzda,
	pay_ind.name as odvetvi
from czechia_price cp
join czechia_price_category cpc on cp.category_code = cpc.code
left join czechia_payroll pay on date_part('year', cp.date_from) = pay.payroll_year
left join czechia_payroll_industry_branch pay_ind on pay.industry_branch_code = pay_ind.code
where pay.value_type_code = 5958;

update t_ivana_kvetonova_project_sql_primary_final t
set prumerna_cena = sub.avg_cena
from (
	select potravina, rok, avg(cena_potraviny) as avg_cena
    from t_ivana_kvetonova_project_sql_primary_final
    where cena_potraviny is not null
    group by potravina, rok
) sub
where t.potravina = sub.potravina and t.rok = sub.rok;

select *
from t_ivana_kvetonova_project_sql_primary_final t ;





