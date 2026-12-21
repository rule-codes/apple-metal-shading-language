extension Apple.MetalShadingLanguage.Function {

    public enum Attribute: Sendable, Hashable {
        case buffer(Int)
        case texture(Int)
        case sampler(Int)
        case vertexID
        case instanceID
        case stageIn
        case threadPositionInGrid
        case threadIndexInSimdgroup
        case threadsPerSimdgroup
    }
}
