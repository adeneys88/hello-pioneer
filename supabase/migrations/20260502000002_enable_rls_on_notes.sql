drop policy "users can view their own notes" on notes;
drop policy "users can create their own notes" on notes;
drop policy "users can update their own notes" on notes;
drop policy "users can delete their own notes" on notes;

alter table notes enable row level security;

create policy "anyone can read notes"
  on notes for select
  using (true);

create policy "anyone can write a note"
  on notes for insert
  with check (true);
