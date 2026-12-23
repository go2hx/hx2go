package go.database.sql;

@:structInit
@:go.Type({ name: "dsnConnector", instanceName: "sql.dsnConnector", imports: ["database/sql"] })
extern class DsnConnector {

    function new();

    @:native("Connect") function connect(p0: go.context.Context): (go.Result<go.database.sql.driver.Conn>);
    @:native("Driver") function driver(): (go.database.sql.driver.Driver);

}