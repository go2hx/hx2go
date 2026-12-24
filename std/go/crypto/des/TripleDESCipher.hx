package go.crypto.des;

@:structInit
@:go.Type({ name: "tripleDESCipher", instanceName: "des.tripleDESCipher", imports: ["crypto/des"] })
extern class TripleDESCipher {

    function new();

    @:native("BlockSize") function blockSize(): (go.GoInt);
    @:native("Decrypt") function decrypt(dst: go.Slice<go.Byte>, src: go.Slice<go.Byte>): Void;
    @:native("Encrypt") function encrypt(dst: go.Slice<go.Byte>, src: go.Slice<go.Byte>): Void;

}