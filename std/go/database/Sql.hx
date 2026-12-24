package go.database;

/**
    Package sql provides a generic interface around SQL (or SQL-like)
    databases.
    
    The sql package must be used in conjunction with a database driver.
    See https://golang.org/s/sqldrivers for a list of drivers.
    
    Drivers that do not support context cancellation will not return until
    after the query is completed.
    
    For usage examples, see the wiki page at
    https://golang.org/s/sqlwiki.
**/
@:go.Type({ name: "sql", instanceName: "sql.sql", imports: ["database/sql"] })
extern class Sql {

    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelDefault") static final levelDefault: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelLinearizable") static final levelLinearizable: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelReadCommitted") static final levelReadCommitted: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelReadUncommitted") static final levelReadUncommitted: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelRepeatableRead") static final levelRepeatableRead: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelSerializable") static final levelSerializable: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelSnapshot") static final levelSnapshot: go.database.sql.IsolationLevel;
    /**
        Various isolation levels that drivers may support in [DB.BeginTx].
        If a driver does not support a given isolation level an error may be returned.
        
        See https://en.wikipedia.org/wiki/Isolation_(database_systems)#Isolation_levels.
    **/
    @:native("LevelWriteCommitted") static final levelWriteCommitted: go.database.sql.IsolationLevel;

    /**
        ErrConnDone is returned by any operation that is performed on a connection
        that has already been returned to the connection pool.
    **/
    @:native("ErrConnDone") static var errConnDone: go.Error;
    /**
        ErrNoRows is returned by [Row.Scan] when [DB.QueryRow] doesn't return a
        row. In such a case, QueryRow returns a placeholder [*Row] value that
        defers this error until a Scan.
    **/
    @:native("ErrNoRows") static var errNoRows: go.Error;
    /**
        ErrTxDone is returned by any operation that is performed on a transaction
        that has already been committed or rolled back.
    **/
    @:native("ErrTxDone") static var errTxDone: go.Error;

    /**
        ConvertAssign copies the value in src to the value pointed at by dest.
        See the documentation on [Rows.Scan] for details on conversions.
        dest must be a pointer or must implement [Scanner].
        
        Implementations of [driver.RowsColumnScanner] should pass through
        their [driver.ScanContext] parameter.
        In other cases, pass driver.ScanContext{} as the context.
        
        ConvertAssign is intended for use by driver implementations.
        Most users should not need to use it directly.
    **/
    @:native("ConvertAssign") static function convertAssign(scanCtx: go.database.sql.driver.ScanContext, dest: Dynamic, src: go.database.sql.driver.Value): (go.Error);
    /**
        Drivers returns a sorted list of the names of the registered drivers.
    **/
    @:native("Drivers") static function drivers(): (go.Slice<String>);
    /**
        Named provides a more concise way to create [NamedArg] values.
        
        Example usage:
        
        	db.ExecContext(ctx, `
        	    delete from Invoice
        	    where
        	        TimeCreated < @end
        	        and TimeCreated >= @start;`,
        	    sql.Named("start", startTime),
        	    sql.Named("end", endTime),
        	)
    **/
    @:native("Named") static function named(name: String, value: Dynamic): (go.database.sql.NamedArg);
    /**
        Open opens a database specified by its database driver name and a
        driver-specific data source name, usually consisting of at least a
        database name and connection information.
        
        Most users will open a database via a driver-specific connection
        helper function that returns a [*DB]. No database drivers are included
        in the Go standard library. See https://golang.org/s/sqldrivers for
        a list of third-party drivers.
        
        Open may just validate its arguments without creating a connection
        to the database. To verify that the data source name is valid, call
        [DB.Ping].
        
        The returned [DB] is safe for concurrent use by multiple goroutines
        and maintains its own pool of idle connections. Thus, the Open
        function should be called just once. It is rarely necessary to
        close a [DB].
    **/
    @:native("Open") static function open(driverName: String, dataSourceName: String): (go.Result<go.Pointer<go.database.sql.DB>>);
    /**
        OpenDB opens a database using a [driver.Connector], allowing drivers to
        bypass a string based data source name.
        
        Most users will open a database via a driver-specific connection
        helper function that returns a [*DB]. No database drivers are included
        in the Go standard library. See https://golang.org/s/sqldrivers for
        a list of third-party drivers.
        
        OpenDB may just validate its arguments without creating a connection
        to the database. To verify that the data source name is valid, call
        [DB.Ping].
        
        The returned [DB] is safe for concurrent use by multiple goroutines
        and maintains its own pool of idle connections. Thus, the OpenDB
        function should be called just once. It is rarely necessary to
        close a [DB].
    **/
    @:native("OpenDB") static function openDB(c: go.database.sql.driver.Connector): (go.Pointer<go.database.sql.DB>);
    /**
        Register makes a database driver available by the provided name.
        If Register is called twice with the same name or if driver is nil,
        it panics.
    **/
    @:native("Register") static function register(name: String, driver: go.database.sql.driver.Driver): Void;

}