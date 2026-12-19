-- Jule Market. Выполнить целиком в Supabase SQL Editor.
-- Схема public.plans взята из supabase/schema.sql до коммита 7405f62.
-- Только цены в рублях. Сроки, ключи, USD и прошлые покупки не меняются.
-- При ошибке весь блок DO откатится. Повторный запуск допустим.

do $prices$
declare
  plan record;
  current_rub numeric;
begin
  for plan in
    select * from (values
      ('3h',   10,   8),
      ('6h',   15,  11),
      ('12h',  38,  22),
      ('1d',   55,  32),
      ('7d',  350, 210),
      ('14d', 539, 320),
      ('30d', 849, 500)
    ) as prices(id, old_rub, new_rub)
  loop
    select p.price_rub into current_rub
    from public.plans as p
    where p.id = plan.id
    for update;

    if not found then
      raise exception 'Missing plan % in public.plans', plan.id;
    elsif current_rub = plan.new_rub then
      continue;
    elsif current_rub is distinct from plan.old_rub then
      raise exception 'Plan % has % RUB, expected % or % RUB',
        plan.id, current_rub, plan.old_rub, plan.new_rub;
    end if;

    update public.plans as p
    set price_rub = plan.new_rub
    where p.id = plan.id
    returning p.price_rub into current_rub;

    if current_rub is distinct from plan.new_rub then
      raise exception 'Price update failed for plan %', plan.id;
    end if;
  end loop;
end;
$prices$;

select id, price_rub, price_usd
from public.plans
where id in ('3h', '6h', '12h', '1d', '7d', '14d', '30d')
order by price_rub;
