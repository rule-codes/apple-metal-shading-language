extension Apple.MetalShadingLanguage.Function {

    public struct Parameter: Sendable, Hashable {
        public var kind: Apple.MetalShadingLanguage.Kind
        public var name: String
        public var attribute: Attribute?

        public init(_ kind: Apple.MetalShadingLanguage.Kind, _ name: String, _ attribute: Attribute? = nil) {
            self.kind = kind
            self.name = name
            self.attribute = attribute
        }
    }
}
