extension Apple.MetalShadingLanguage {
    public indirect enum Expression: Sendable, Hashable {
        case name(String)
        case bool(Bool)
        case uint(UInt32)
        case ulong(UInt64)
        case float(UInt32)
        case call(String, [Self])
        case convert(Kind, [Self])
        case bits(Kind, Self)
        case pointer(Kind, Self)
        case member(Self, String)
        case element(Self, Self)
        case unary(Unary, Self)
        case binary(Self, Binary, Self)
        case conditional(Self, Self, Self)
    }
}

extension Apple.MetalShadingLanguage.Expression: CustomStringConvertible {
    public var description: String {
        switch self {
        case .name(let name): name
        case .bool(let value): value ? "true" : "false"
        case .uint(let value): "\(value)u"
        case .ulong(let value): "\(value)ul"
        case .float(let bits): "as_type<float>(\(bits)u)"
        case .call(let name, let arguments): "\(name)(\(Self.list(arguments)))"
        case .convert(let kind, let arguments): "\(kind)(\(Self.list(arguments)))"
        case .bits(let kind, let value): "as_type<\(kind)>(\(value))"
        case .pointer(let kind, let value): "((\(kind))\(value.operand))"
        case .member(let value, let name): "\(value.operand).\(name)"
        case .element(let value, let place): "\(value.operand)[\(place)]"
        case .unary(let unary, let value): "\(unary.rawValue)\(value.operand)"
        case .binary(let first, let binary, let second): "\(first.operand) \(binary.rawValue) \(second.operand)"
        case .conditional(let condition, let first, let second): "\(condition.operand) ? \(first.operand) : \(second.operand)"
        }
    }

    private static func list(_ expressions: [Self]) -> String {
        expressions.map { $0.description }.joined(separator: ", ")
    }

    private var operand: String {
        switch self {
        case .unary, .binary, .conditional: "(\(self))"
        default: description
        }
    }
}
