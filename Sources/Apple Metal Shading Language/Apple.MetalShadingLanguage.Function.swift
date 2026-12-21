extension Apple.MetalShadingLanguage {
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

extension Apple.MetalShadingLanguage.Function {
    func writeHead(to text: inout String) {
        text += role.rawValue
        text += " "
        text += result.description
        text += " "
        text += name
        text += "("
        for (index, parameter) in parameters.enumerated() {
            if index > 0 { text += ", " }
            text += parameter.kind.description
            text += " "
            text += parameter.name
            switch parameter.attribute {
            case .buffer(let index): text += " [[buffer(\(index))]]"
            case .texture(let index): text += " [[texture(\(index))]]"
            case .sampler(let index): text += " [[sampler(\(index))]]"
            case .vertexID: text += " [[vertex_id]]"
            case .instanceID: text += " [[instance_id]]"
            case .stageIn: text += " [[stage_in]]"
            case .threadPositionInGrid: text += " [[thread_position_in_grid]]"
            case .threadIndexInSimdgroup: text += " [[thread_index_in_simdgroup]]"
            case .threadsPerSimdgroup: text += " [[threads_per_simdgroup]]"
            case nil: break
            }
        }
        text += ")"
    }
}
