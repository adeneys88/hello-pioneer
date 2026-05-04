alter table notes
  add column parent_id uuid references notes(id) on delete cascade;
