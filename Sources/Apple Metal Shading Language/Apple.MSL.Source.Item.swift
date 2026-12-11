extension Apple.MSL.Source {
    public enum Item: Sendable, Hashable {
        case structure(Apple.MSL.Structure)
        case constants(Apple.MSL.Scalar, String, [Apple.MSL.Expression])
        case forward(Apple.MSL.Function)
        case function(Apple.MSL.Function)
    }
}
