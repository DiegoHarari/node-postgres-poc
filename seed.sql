CREATE TABLE IF NOT EXISTS tasks (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  done BOOLEAN DEFAULT false
);

INSERT INTO tasks (title, done) VALUES
  ('First sample task', false),
  ('Second sample task', true),
  ('Third sample task', false);
