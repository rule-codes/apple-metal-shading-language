extension Apple.MetalShadingLanguage.Source {
    public enum Item: Sendable, Hashable {
        case structure(Apple.MetalShadingLanguage.Structure)
        case constants(Apple.MetalShadingLanguage.Scalar, String, [Apple.MetalShadingLanguage.Expression])
        case forward(Apple.MetalShadingLanguage.Function)
        case function(Apple.MetalShadingLanguage.Function)
    }
}
