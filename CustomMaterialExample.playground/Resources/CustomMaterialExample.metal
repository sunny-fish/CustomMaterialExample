#include <metal_stdlib>
#include <RealityKit/RealityKit.h>

using namespace metal;

// Surface shader for the sphere's CustomMaterial.
// Rebuild CustomMaterialExample.metallib after editing (see Contents.swift).
[[visible]] void customMaterialExampleSurface(realitykit::surface_parameters params)
{
    // Give it a red base color.
    params.surface().set_base_color(half3(1.0, 0.0, 0.0));

    // Make it shiny: low roughness with full specular gives a white highlight.
    params.surface().set_roughness(0.2);
    params.surface().set_specular(1.0);
    params.surface().set_metallic(0.0);
}
