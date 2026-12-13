/*:
## CustomMaterial Example
This playground demonstrates how to supply custom shaders to RealityKit objects.

Made by Eric Berna, 2016. Copyright 2016-2026 Sunny Fish, LLC. Licensed under MIT-0 (see LICENSE file).
*/
import SwiftUI
import RealityKit
import PlaygroundSupport

/*:
A `CustomMaterialExample` is a RealityKit view with a sphere that renders using a `CustomMaterial`.
The surface shader lives in `Resources/CustomMaterialExample.metal`. Playgrounds can't compile Metal files,
so after editing the shader, rebuild the library from the playground's directory:

    xcrun -sdk iphonesimulator metal -target air64-apple-ios18.0-simulator \
        Resources/CustomMaterialExample.metal -o Resources/CustomMaterialExample.metallib
*/
let customMaterialExample = CustomMaterialExample()

/*: Show the view. */
PlaygroundPage.current.setLiveView(customMaterialExample)
