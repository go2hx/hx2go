package go.reflect;

/**
    A SelectDir describes the communication direction of a select case.
**/
@:go.Type({ name: "SelectDir", instanceName: "reflect.SelectDir", imports: ["reflect"] })
extern typedef SelectDir = go.GoInt;