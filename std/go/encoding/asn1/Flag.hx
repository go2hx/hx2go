package go.encoding.asn1;

/**
    A Flag accepts any data and is set to true if present.
**/
@:go.Type({ name: "Flag", instanceName: "asn1.Flag", imports: ["encoding/asn1"] })
extern typedef Flag = Bool;