extension Apple.MetalShadingLanguage.Function {
    public enum Role: String, Sendable, Hashable, CaseIterable {
        case kernel = "kernel"
        case vertex = "vertex"
        case fragment = "fragment"
        case inner = "static"
        case inlined = "static __attribute__((always_inline))"
        case inline = "static inline"
    }
}
