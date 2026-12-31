import go.Slice;
import go.github_com.mikaib.physx_go.RigidDynamic;
import go.github_com.mikaib.physx_go.Transform;
import go.github_com.mikaib.physx_go.Options;
import go.github_com.mikaib.physx_go.Physx;

function main() {
    var sdk = Physx._new(new Options()).sure();
    var scene = sdk.newScene({
        gravity: { Y: -9.81 },
        threads: 2
    }).sure();

    var material = sdk.createMaterial(0.5, 0.5, 0.1);
    var plane = sdk.createPlane({ N: { Y: 1 }}, material);
    scene.addActor(plane);

    var boxes = new Array<RigidDynamic>();
    var rows = 10;
    
    for (i in 0...rows) {
        for (j in 0...(rows - i)) {
            var x = j - (rows - i) / 2;
            var pose: Transform = { P: { X: x * 1.05, Y: 0.55 + i * 1.05 }, Q: {} };
            var box = sdk.createDynamic(pose, { HalfExtents: { X: 0.5, Y: 0.5, Z: 0.5 } }, material, 10, { Q: {}, P: {} });
            scene.addActor(box);
            boxes.push(box);
        }
    }

    var poses = new Array<Transform>();
    var start = Sys.time();
    for (step in 0...180) {
        scene.step(1.0 / 60);
        Physx.readPoses(boxes, poses);
        if (step % 30 == 0) {
            var top = poses[poses.length - 1].P;
            Sys.println("t=" + (step / 60) + "s top=(" + top.X + ", " + top.Y + ", " + top.Z + ")");
        }
    }

    Sys.println(boxes.length + " boxes, 180 steps in " + (Sys.time() - start) + "ms");

    sdk.close();
}