extension Apple.MSL.Function {

    /// A parameter, with its attribute when it has one.
    public struct Parameter: Sendable, Hashable {
        public var kind: Apple.MSL.Kind
        public var name: String
        public var attribute: Attribute?

        public init(_ kind: Apple.MSL.Kind, _ name: String, _ attribute: Attribute? = nil) {
            self.kind = kind
            self.name = name
            self.attribute = attribute
        }
    }
}
