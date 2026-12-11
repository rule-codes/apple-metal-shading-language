extension Apple.MSL {
    public enum Space: String, Sendable, Hashable, CaseIterable {
        case device
        case constant
        case thread
        case threadgroup
    }
}
