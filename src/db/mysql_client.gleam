import gleam/dynamic.{type Dynamic}

pub type Conn

@external(erlang, "mysql_native", "connect")
pub fn connect(
  host: String,
  user: String,
  pass: String,
  db: String,
) -> Conn

@external(erlang, "mysql_native", "query")
pub fn query(conn: Conn, sql: String) -> Dynamic