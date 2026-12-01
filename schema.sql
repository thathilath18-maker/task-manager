-- Supabase → SQL Editor → Run
create table profiles(id uuid primary key references auth.users on delete cascade,email text,name text,role text not null default 'member' check(role in('admin','manager','member')));
create function handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$
begin insert into profiles(id,email,name,role) values(new.id,new.email,split_part(new.email,'@',1),case when exists(select 1 from profiles) then 'member' else 'admin' end);return new;end$$;
create trigger on_auth_user_created after insert on auth.users for each row execute function handle_new_user();
create function my_role() returns text language sql stable security definer set search_path=public as $$select role from profiles where id=auth.uid()$$;
create table projects(id uuid primary key default gen_random_uuid(),name text not null,description text,start_date date not null,end_date date not null,created_by uuid default auth.uid());
create table tasks(id uuid primary key default gen_random_uuid(),project_id uuid not null references projects on delete cascade,parent_id uuid references tasks on delete cascade,depends_on uuid references tasks on delete set null,name text not null,description text,owner_id uuid references profiles,start_date date not null,due_date date not null,status text not null default 'todo' check(status in('todo','doing','done')),progress int default 0,is_milestone boolean default false,actual_start date,actual_end date,score int,quality text,eval_note text);
create table task_history(id uuid primary key default gen_random_uuid(),task_id uuid not null references tasks on delete cascade,old_start date,old_due date,reason text,changed_by uuid default auth.uid(),changed_at timestamptz default now());
alter table profiles enable row level security;alter table projects enable row level security;alter table tasks enable row level security;alter table task_history enable row level security;
create policy r on profiles for select to authenticated using(true);
create policy u on profiles for update to authenticated using(my_role()='admin');
create policy r on projects for select to authenticated using(true);
create policy w on projects for all to authenticated using(my_role() in('admin','manager')) with check(my_role() in('admin','manager'));
create policy r on tasks for select to authenticated using(true);
create policy i on tasks for insert to authenticated with check(my_role() in('admin','manager'));
create policy u on tasks for update to authenticated using(my_role() in('admin','manager') or owner_id=auth.uid());
create policy d on tasks for delete to authenticated using(my_role() in('admin','manager'));
create policy r on task_history for select to authenticated using(true);
create policy i on task_history for insert to authenticated with check(true);
