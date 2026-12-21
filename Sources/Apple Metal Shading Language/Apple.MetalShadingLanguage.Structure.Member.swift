extension Apple.MetalShadingLanguage.Structure {
    public struct Member: Sendable, Hashable {
        public var kind: Apple.MetalShadingLanguage.Kind
        public var name: String
        public var count: Cardinal?
        public var attribute: Attribute?

        public init(_ kind: Apple.MetalShadingLanguage.Kind, _ name: String, count: Cardinal? = nil, at attribute: Attribute? = nil) {
            self.kind = kind
            self.name = name
            self.count = count
            self.attribute = attribute
        }
    }
}
