import gleam/result
import gleam/int
import shork
import envoy

pub type Db {

    Db(conn: shork.Connection)

}

pub fn connect() -> Db {

    let pass = case envoy.get("DB_PASS") {
        Ok(p) -> p
        Error(_) -> panic as "DB_PASS not set"
    }

    let host = result.unwrap(envoy.get("DB_HOST"), "127.0.0.1")
    let user = result.unwrap(envoy.get("DB_USER"), "root")
    let name = result.unwrap(envoy.get("DB_NAME"), "test")

    let port = case envoy.get("DB_PORT") {
        Ok(p) -> case int.parse(p) {
            Ok(n) -> n
            Error(_) -> 3306
        }
        Error(_) -> 3306
    }

    let conn = shork.default_config()
        |> shork.host(host)
        |> shork.user(user)
        |> shork.password(pass)
        |> shork.database(name)
        |> shork.port(port)
        |> shork.connect

    Db(conn)
}