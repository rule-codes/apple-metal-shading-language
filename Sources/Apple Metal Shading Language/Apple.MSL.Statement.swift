extension Apple.MSL {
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

extension Apple.MSL.Statement {
    func write(_ depth: Int, to text: inout String) {
        func line(_ content: String) {
            for _ in 0..<depth { text += "    " }
            text += content
            text += "\n"
        }
        func inner(_ statements: [Self]) { for statement in statements { statement.write(depth + 1, to: &text) } }
        switch self {
        case .declare(let kind, let name, let value): line("\(kind) \(name)" + (value.map { " = \($0)" } ?? "") + ";")
        case .array(let kind, let name, let count): line("\(kind) \(name)[\(count)];")
        case .assign(let place, let value): line("\(place) = \(value);")
        case .evaluate(let value): line("\(value);")

        case .if(let condition, let then, let otherwise):
            line("if (\(condition)) {")
            inner(then)
            if !otherwise.isEmpty {
                line("} else {")
                inner(otherwise)
            }
            line("}")

        case .while(let condition, let body):
            line("while (\(condition)) {")
            inner(body)
            line("}")

        case .once(let body):
            line("do {")
            inner(body)
            line("} while (false);")

        case .break: line("break;")
        case .continue: line("continue;")
        case .return(let value): line("return" + (value.map { " \($0)" } ?? "") + ";")
        case .pragma(let pragma): line("#pragma METAL \(pragma)")
        }
    }
}
