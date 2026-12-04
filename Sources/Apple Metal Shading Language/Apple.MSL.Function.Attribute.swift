extension Apple.MSL.Function {

    /// Where a kernel's parameter comes from.
    public enum Attribute: Sendable, Hashable {
        case buffer(Int)
        case texture(Int)
        case sampler(Int)
        case vertexID
        case instanceID
        /// What the stage before handed on.
        case stageIn
        case threadPositionInGrid
        case threadIndexInSimdgroup
        case threadsPerSimdgroup
    }
}
