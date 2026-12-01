-- ແລ່ນຫຼັງ schema.sql: Version lock + Audit log + Realtime
alter table tasks    add column version int not null default 1, add column updated_by uuid default auth.uid(), add column updated_at timestamptz default now();
alter table projects add column version int not null default 1, add column updated_by uuid default auth.uid(), add column updated_at timestamptz default now();
create function bump() returns trigger language plpgsql as $$
begin new.version=old.version+1; new.updated_by=auth.uid(); new.updated_at=now(); return new; end$$;
create trigger tasks_bump    before update on tasks    for each row execute function bump();
create trigger projects_bump before update on projects for each row execute function bump();
create table audit_log(id bigint generated always as identity primary key,table_name text,row_id uuid,action text,old_data jsonb,new_data jsonb,changed_by uuid default auth.uid(),changed_at timestamptz default now());
create function audit() returns trigger language plpgsql security definer set search_path=public as $$
begin insert into audit_log(table_name,row_id,action,old_data,new_data) values(tg_table_name,coalesce(new.id,old.id),tg_op,case when tg_op<>'INSERT' then to_jsonb(old) end,case when tg_op<>'DELETE' then to_jsonb(new) end);return coalesce(new,old);end$$;
create trigger tasks_audit    after insert or update or delete on tasks    for each row execute function audit();
create trigger projects_audit after insert or update or delete on projects for each row execute function audit();
alter table audit_log enable row level security;
create policy r on audit_log for select to authenticated using(true);
alter publication supabase_realtime add table tasks, projects, task_history, profiles;
