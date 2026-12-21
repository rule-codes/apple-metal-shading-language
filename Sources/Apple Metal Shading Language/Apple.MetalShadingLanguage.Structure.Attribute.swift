extension Apple.MetalShadingLanguage.Structure {

    public enum Attribute: Sendable, Hashable {
        case position
        case place(Int, flat: Bool = false)
    }
}

extension Apple.MetalShadingLanguage.Structure.Attribute: CustomStringConvertible {
    public var description: String {
        switch self {
        case .position: "[[position]]"
        case .place(let place, let flat): "[[user(locn\(place))" + (flat ? ", flat]]" : "]]")
        }
    }
}
