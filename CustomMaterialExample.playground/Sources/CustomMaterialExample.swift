import SwiftUI
import RealityKit
import Metal

/// A RealityKit view set up with a sphere that renders using a `CustomMaterial`.
public struct CustomMaterialExample: View {

    public init() {}

    public var body: some View {
        RealityView { content in
            // Render a fully virtual scene, not an AR camera feed.
            content.camera = .virtual

            // Make a camera, positioned three units away from the origin along the z axis,
            // looking back at the origin.
            let cameraEntity = Entity()
            cameraEntity.components.set(PerspectiveCameraComponent())
            cameraEntity.look(at: .zero, from: [0, 0, 3], relativeTo: nil)
            content.add(cameraEntity)

            // Add a light, roughly equivalent to SceneKit's default lighting.
            let lightEntity = DirectionalLight()
            lightEntity.light.intensity = 2000
            lightEntity.look(at: .zero, from: [1, 1, 3], relativeTo: nil)
            content.add(lightEntity)

            // Make a simple sphere that uses the custom material.
            let sphere = MeshResource.generateSphere(radius: 1)
            let sphereEntity = ModelEntity(mesh: sphere, materials: [Self.makeMaterial()])
            content.add(sphereEntity)
        }
        .frame(width: 200, height: 200)
    }

    /// Loads the surface shader from `Resources/CustomMaterialExample.metallib` and wraps it in a `CustomMaterial`.
    ///
    /// Playgrounds can't compile `.metal` files, and Metal's runtime compiler can't find
    /// `RealityKit/RealityKit.h`, so the shader is precompiled into a `.metallib`.
    /// Falls back to a plain gray material if loading fails, so the sphere stays visible.
    static func makeMaterial() -> any RealityKit.Material {
        do {
            guard let device = MTLCreateSystemDefaultDevice() else {
                print("CustomMaterialExample: no Metal device available.")
                return SimpleMaterial(color: .gray, isMetallic: false)
            }
            guard let libraryURL = Bundle.main.url(forResource: "CustomMaterialExample", withExtension: "metallib") else {
                print("CustomMaterialExample: CustomMaterialExample.metallib not found in Resources.")
                return SimpleMaterial(color: .gray, isMetallic: false)
            }
            let library = try device.makeLibrary(URL: libraryURL)
            let surfaceShader = CustomMaterial.SurfaceShader(named: "customMaterialExampleSurface", in: library)
            return try CustomMaterial(surfaceShader: surfaceShader, lightingModel: .lit)
        } catch {
            print("CustomMaterialExample: failed to create custom material: \(error)")
            return SimpleMaterial(color: .gray, isMetallic: false)
        }
    }
}
