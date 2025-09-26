import pkg from 'pg';
const { Pool } = pkg;

const pool = new Pool({
  user: 'poc_user',
  host: 'localhost',
  database: 'poc_db',
  password: 'poc_pass',
  port: 5432,
});

export default pool;
