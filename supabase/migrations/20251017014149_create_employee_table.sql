create table chores (
  id bigint primary key generated always as identity,
  name text,
  description text
);

create table assignee (
  id bigint primary key generated always as identity,
  name text
);

create table assignment (
  chore_id bigint references chores(id),
  assignee_id bigint references assignee(id),
  weekday int not null,
  completed boolean default false,
  primary key (chore_id, assignee_id, weekday)
);
