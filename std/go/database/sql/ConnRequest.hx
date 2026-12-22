package go.database.sql;

@:structInit
@:go.Type({ name: "connRequest", instanceName: "sql.connRequest", imports: ["database/sql"] })
extern class ConnRequest {

    function new();

}