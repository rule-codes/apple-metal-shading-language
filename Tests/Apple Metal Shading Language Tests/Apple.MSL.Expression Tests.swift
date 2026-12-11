import Apple_Metal_Shading_Language
import Testing

extension `Apple.MSL Tests` {
    @Suite
    struct Expression {
        @Test
        func `Equal values give equal text`() {
            func build() -> Apple.MSL.Source {
                let body: [Apple.MSL.Statement] = [.declare(.uint, "a", .binary(.uint(2), .times, .name("b")))]
                return Apple.MSL.Source([.function(Apple.MSL.Function(role: .kernel, result: .void, name: "run", parameters: [], body: body))])
            }
            let first = build()
            let second = build()
            #expect(first == second)
            #expect(first.text == second.text)
        }

        @Test
        func `A compound operand is put in parentheses, whatever the precedence`() {
            let sum = Apple.MSL.Expression.binary(.name("a"), .plus, .name("b"))
            #expect(Apple.MSL.Expression.binary(.name("c"), .plus, sum).description == "c + (a + b)")
            #expect(Apple.MSL.Expression.unary(.minus, sum).description == "-(a + b)")
            #expect(Apple.MSL.Expression.member(.unary(.not, .name("a")), "x").description == "(!a).x")
            #expect(Apple.MSL.Expression.conditional(sum, .name("c"), sum).description == "(a + b) ? c : (a + b)")
            #expect(Apple.MSL.Expression.element(.name("v"), sum).description == "v[a + b]")
        }

        @Test
        func `An integer literal is unsigned with its width and a float is its bit pattern`() {
            #expect(Apple.MSL.Expression.uint(7).description == "7u")
            #expect(Apple.MSL.Expression.ulong(7).description == "7ul")
            #expect(Apple.MSL.Expression.uint(.max).description == "4294967295u")
            #expect(Apple.MSL.Expression.float(Float.nan.bitPattern).description == "as_type<float>(\(Float.nan.bitPattern)u)")
            #expect(Apple.MSL.Expression.float(Float(0.1).bitPattern).description == "as_type<float>(1036831949u)")
        }

        @Test
        func `A name is written as it is given, unchecked`() {
            let body: [Apple.MSL.Statement] = [.declare(.uint, "float", nil), .declare(.uint, "float", nil), .evaluate(.name("undeclared"))]
            let text = Apple.MSL.Source([.function(Apple.MSL.Function(role: .kernel, result: .void, name: "kernel", parameters: [], body: body))]).text
            #expect(
                text == """
                    kernel void kernel() {
                        uint float;
                        uint float;
                        undeclared;
                    }

                    """
            )
        }
    }
}
