extension Apple.MetalShadingLanguage.Expression {
    public enum Unary: String, Sendable, Hashable, CaseIterable {
        case minus = "-"
        case complement = "~"
        case not = "!"
    }
}
