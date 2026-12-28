package go.crypto.hpke;

@:structInit
@:go.Type({ name: "shakeKDF", instanceName: "hpke.shakeKDF", imports: ["crypto/hpke"] })
extern class ShakeKDF {

    function new();

    @:native("ID") function ID(): (go.UInt16);

}