extension Apple.MSL {
    public struct Source: Sendable, Hashable {
        public var items: [Item]

        public init(_ items: [Item]) {
            self.items = items
        }
    }
}

extension Apple.MSL.Source {

    public var text: String {
        var text = ""
        text.reserveCapacity(items.reduce(1) { $0 + $1.size })
        for (index, item) in items.enumerated() {
            if index > 0 { text += "\n" }
            switch item {
            case .structure(let structure):
                text += "struct \(structure.name) {\n"
                for member in structure.members {
                    text += "    \(member.kind) \(member.name)"
                    if let count = member.count { text += "[\(count)]" }
                    if let attribute = member.attribute { text += " \(attribute)" }
                    text += ";\n"
                }
                text += "};\n"

            case .constants(let scalar, let name, let values):
                text += "constant \(scalar.rawValue) \(name)[\(values.count)] = {"
                for (index, value) in values.enumerated() {
                    if index > 0 { text += ", " }
                    text += value.description
                }
                text += "};\n"

            case .forward(let function):
                function.writeHead(to: &text)
                text += ";\n"

            case .function(let function):
                function.writeHead(to: &text)
                text += " {\n"
                for statement in function.body { statement.write(1, to: &text) }
                text += "}\n"
            }
        }
        return text.isEmpty ? "\n" : text
    }
}

extension Apple.MSL.Source.Item {
    var size: Int {
        switch self {
        case .structure(let structure): 32 + structure.members.count * 64
        case .constants(_, _, let values): 48 + values.count * 16
        case .forward: 160
        case .function(let function): 192 + function.body.count * 96
        }
    }
}
