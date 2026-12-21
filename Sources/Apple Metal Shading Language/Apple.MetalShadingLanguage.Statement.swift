extension Apple.MetalShadingLanguage {
    public indirect enum Statement: Sendable, Hashable {
        case declare(Kind, String, Expression?)
        case array(Kind, String, Int)
        case assign(Expression, Expression)
        case evaluate(Expression)
        case `if`(Expression, [Self], else: [Self] = [])
        case `while`(Expression, [Self])
        case once([Self])
        case `break`
        case `continue`
        case `return`(Expression?)
        case pragma(String)
    }
}

extension Apple.MetalShadingLanguage.Statement {
    func write(_ depth: Int, to text: inout String) {
        func line(_ a: String, _ b: String = "", _ c: String = "", _ d: String = "", _ e: String = "", _ f: String = "") {
            for _ in 0..<depth { text += "    " }
            text += a
            text += b
            text += c
            text += d
            text += e
            text += f
            text += "\n"
        }
        func inner(_ statements: [Self]) { for statement in statements { statement.write(depth + 1, to: &text) } }
        switch self {
        case .declare(let kind, let name, let value):
            if let value { line(kind.description, " ", name, " = ", value.description, ";") } else { line(kind.description, " ", name, ";") }

        case .array(let kind, let name, let count): line(kind.description, " ", name, "[", count.description, "];")
        case .assign(let place, let value): line(place.description, " = ", value.description, ";")
        case .evaluate(let value): line(value.description, ";")

        case .if(let condition, let then, let otherwise):
            line("if (", condition.description, ") {")
            inner(then)
            if !otherwise.isEmpty {
                line("} else {")
                inner(otherwise)
            }
            line("}")

        case .while(let condition, let body):
            line("while (", condition.description, ") {")
            inner(body)
            line("}")

        case .once(let body):
            line("do {")
            inner(body)
            line("} while (false);")

        case .break: line("break;")
        case .continue: line("continue;")
        case .return(let value): if let value { line("return ", value.description, ";") } else { line("return;") }
        case .pragma(let pragma): line("#pragma METAL ", pragma)
        }
    }
}
