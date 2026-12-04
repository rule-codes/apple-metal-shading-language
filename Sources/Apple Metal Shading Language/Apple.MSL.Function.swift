extension Apple.MSL {
    /// A function.
    public struct Function: Sendable, Hashable {
        public var role: Role
        public var result: Kind
        public var name: String
        public var parameters: [Parameter]
        public var body: [Statement]

        public init(role: Role, result: Kind, name: String, parameters: [Parameter], body: [Statement]) {
            self.role = role
            self.result = result
            self.name = name
            self.parameters = parameters
            self.body = body
        }
    }
}

extension Apple.MSL.Function {

    /// The first line, without the body.
    var head: String {
        let list = parameters.map { parameter in
            let attribute =
                switch parameter.attribute {
                case .buffer(let index): " [[buffer(\(index))]]"
                case .texture(let index): " [[texture(\(index))]]"
                case .sampler(let index): " [[sampler(\(index))]]"
                case .vertexID: " [[vertex_id]]"
                case .instanceID: " [[instance_id]]"
                case .stageIn: " [[stage_in]]"
                case .threadPositionInGrid: " [[thread_position_in_grid]]"
                case .threadIndexInSimdgroup: " [[thread_index_in_simdgroup]]"
                case .threadsPerSimdgroup: " [[threads_per_simdgroup]]"
                case nil: ""
                }
            return "\(parameter.kind) \(parameter.name)\(attribute)"
        }
        return "\(role.rawValue) \(result) \(name)(\(list.joined(separator: ", ")))"
    }
}
