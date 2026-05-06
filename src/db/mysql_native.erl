-module(mysql_native).

-export([connect/4, query/2]).

connect(Host, User, Pass, DB) ->
    mysql:start_link([
        {host, binary_to_list(Host)},
        {user, binary_to_list(User)},
        {password, binary_to_list(Pass)},
        {database, binary_to_list(DB)},
        {port, 3306}
    ]).

query({ok, Conn}, Sql) ->
    mysql:query(Conn, binary_to_list(Sql));
query(Error, _) ->
    Error.