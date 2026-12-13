extension Apple.MSL.Structure {
    public struct Member: Sendable, Hashable {
        public var kind: Apple.MSL.Kind
        public var name: String
        public var count: Cardinal?
        public var attribute: Attribute?

        public init(_ kind: Apple.MSL.Kind, _ name: String, count: Cardinal? = nil, at attribute: Attribute? = nil) {
            self.kind = kind
            self.name = name
            self.count = count
            self.attribute = attribute
        }
    }
}
