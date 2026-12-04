extension Apple.MSL.Structure {

    /// What a member is where one stage hands the structure to the next.
    public enum Attribute: Sendable, Hashable {
        /// The vertex's position.
        case position
        /// A value at a numbered place, not interpolated where `flat`.
        case place(Int, flat: Bool = false)
    }
}

extension Apple.MSL.Structure.Attribute: CustomStringConvertible {
    public var description: String {
        switch self {
        case .position: "[[position]]"
        case .place(let place, let flat): "[[user(locn\(place))" + (flat ? ", flat]]" : "]]")
        }
    }
}
