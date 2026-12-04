public import Cardinal

extension Apple.MSL.Structure {
    /// A member, and how many of it when it is an array.
    public struct Member: Sendable, Hashable {
        public var kind: Apple.MSL.Kind
        public var name: String
        public var count: Cardinal?
        /// What the member is where one stage hands the structure to the next.
        public var attribute: Attribute?

        public init(_ kind: Apple.MSL.Kind, _ name: String, count: Cardinal? = nil, at attribute: Attribute? = nil) {
            self.kind = kind
            self.name = name
            self.count = count
            self.attribute = attribute
        }

        @available(*, deprecated, message: "rewrite: init($0, $1, count: Cardinal(UInt($2)))")
        public init(_ kind: Apple.MSL.Kind, _ name: String, count: Int) {
            self.init(kind, name, count: Cardinal(UInt(count)))
        }

        @available(*, deprecated, message: "rewrite: init($0, $1, count: Cardinal(UInt($2)), at: $3)")
        public init(_ kind: Apple.MSL.Kind, _ name: String, count: Int, at attribute: Attribute?) {
            self.init(kind, name, count: Cardinal(UInt(count)), at: attribute)
        }
    }
}
