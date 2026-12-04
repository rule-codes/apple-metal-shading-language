extension Apple.MSL.Source {
    /// A declaration.
    public enum Item: Sendable, Hashable {
        case structure(Apple.MSL.Structure)
        /// An array of constants.
        case constants(Apple.MSL.Scalar, String, [Apple.MSL.Expression])
        /// A function's first line, so that it can be called before its body.
        case forward(Apple.MSL.Function)
        case function(Apple.MSL.Function)
    }
}
