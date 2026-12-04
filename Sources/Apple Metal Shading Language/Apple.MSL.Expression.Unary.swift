extension Apple.MSL.Expression {
    /// A prefix operator, by its spelling.
    public enum Unary: String, Sendable, Hashable, CaseIterable {
        case minus = "-"
        case complement = "~"
        case not = "!"
    }
}
