extension Apple.MSL.Structure {
    /// A member, and how many of it when it is an array.
    public struct Member: Sendable, Hashable {
        public var kind: Apple.MSL.Kind
        public var name: String
        public var count: Int?
        /// What the member is where one stage hands the structure to the next.
        public var attribute: Attribute?

        public init(_ kind: Apple.MSL.Kind, _ name: String, count: Int? = nil, at attribute: Attribute? = nil) {
            self.kind = kind
            self.name = name
            self.count = count
            self.attribute = attribute
        }
    }
}
