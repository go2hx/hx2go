package go.go.importer;

/**
    A Lookup function returns a reader to access package data for
    a given import path, or an error if no matching package is found.
**/
@:go.Type({ name: "Lookup", instanceName: "importer.Lookup", imports: ["go/importer"] })
extern typedef Lookup = (path: String) -> (go.Result<go.io.ReadCloser>);