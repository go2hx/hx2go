package go.database.sql;

@:structInit
@:go.Type({ name: "connStmt", instanceName: "sql.connStmt", imports: ["database/sql"] })
extern class ConnStmt {

    function new();

}