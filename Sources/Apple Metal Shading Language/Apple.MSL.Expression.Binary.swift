extension Apple.MSL.Expression {

    /// An infix operator, by its spelling.
    public enum Binary: String, Sendable, Hashable, CaseIterable {
        case plus = "+"
        case minus = "-"
        case times = "*"
        case over = "/"
        case remainder = "%"
        case and = "&"
        case or = "|"
        case xor = "^"
        case left = "<<"
        case right = ">>"
        case equal = "=="
        case unequal = "!="
        case less = "<"
        case greater = ">"
        case atMost = "<="
        case atLeast = ">="
        case both = "&&"
        case either = "||"
    }
}
