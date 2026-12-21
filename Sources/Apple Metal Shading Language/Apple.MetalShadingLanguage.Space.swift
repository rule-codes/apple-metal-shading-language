extension Apple.MetalShadingLanguage {
    public enum Space: String, Sendable, Hashable, CaseIterable {
        case device
        case constant
        case thread
        case threadgroup
    }
}
