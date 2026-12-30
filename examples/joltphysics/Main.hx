import go.github_com.mikaib.gojoltc.jolt.PhysicsSystemSettings;
import go.github_com.mikaib.gojoltc.jolt.ObjectLayer;
import go.github_com.mikaib.gojoltc.Jolt;

enum abstract Layer(ObjectLayer) to go.UInt32 {
    var NonMoving = cast 0;
    var Moving    = cast 1;
    var NumLayers = cast 2;
}

function main() {
    Jolt.init().sure();

    var jobSystem = Jolt.newJobSystemThreadPool(null);

    var bpLayer = Jolt.newBroadPhaseLayerInterfaceTable(Layer.NumLayers, Layer.NumLayers);
    bpLayer.mapObjectToBroadPhaseLayer(Layer.NonMoving, Layer.NonMoving);
    bpLayer.mapObjectToBroadPhaseLayer(Layer.Moving, Layer.Moving);

    var pairFilter = Jolt.newObjectLayerPairFilterTable(Layer.NumLayers);
    pairFilter.enableCollision(Layer.NonMoving, Layer.Moving);
    pairFilter.enableCollision(Layer.Moving, Layer.Moving);

    var objBpFilter = Jolt.newObjectVsBroadPhaseLayerFilterTable(bpLayer, Layer.NumLayers, pairFilter, Layer.NumLayers);
    var system = Jolt.newPhysicsSystem(({
        maxBodies: 65536,
        maxBodyPairs: 65536,
        maxContactConstraints: 65536,
        broadPhaseLayerInterface: bpLayer,
        objectLayerPairFilter: pairFilter,
        objectVsBroadPhaseLayerFilter: objBpFilter
    } : PhysicsSystemSettings));

    var bi = system.bodyInterface();

    var floorShape = Jolt.newBoxShape({ X: 100, Y: 1, Z: 100}, Jolt.defaultConvexRadius);
    var floorSettings = Jolt.newBodyCreationSettings(floorShape, { X: 0, Y: -1, Z: 0}, Jolt.quatIdentity(), Jolt.motionTypeStatic, Layer.NonMoving);
    bi.createAndAddBody(floorSettings, Jolt.activationDontActivate);

    var sphereShape = Jolt.newSphereShape(0.5);
    var sphereSettings = Jolt.newBodyCreationSettings(sphereShape, { X: 0, Y: 2, Z: 0}, Jolt.quatIdentity(), Jolt.motionTypeDynamic, Layer.Moving);
    var sphereId = bi.createAndAddBody(sphereSettings, Jolt.activationActivate);

    bi.setLinearVelocity(sphereId, { X: 0, Y: -5, Z: 0});
    system.optimizeBroadPhase();

    for (i in 0...60) {
        system.update(1.0 / 60.0, 1, jobSystem);
        trace("Sphere position: " + bi.position(sphereId));
    }

    sphereSettings.destroy();
    sphereShape.destroy();
    floorSettings.destroy();
    floorShape.destroy();
    system.destroy();
    jobSystem.destroy();
    Jolt.shutdown();
}