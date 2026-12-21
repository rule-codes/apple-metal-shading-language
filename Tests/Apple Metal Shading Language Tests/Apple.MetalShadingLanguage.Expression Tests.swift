import Apple_Metal_Shading_Language
import Testing

extension `Apple.MetalShadingLanguage Tests` {
    @Suite
    struct Expression {
        @Test
        func `Equal values give equal text`() {
            func build() -> Apple.MetalShadingLanguage.Source {
                let body: [Apple.MetalShadingLanguage.Statement] = [.declare(.uint, "a", .binary(.uint(2), .times, .name("b")))]
                return Apple.MetalShadingLanguage.Source([.function(Apple.MetalShadingLanguage.Function(role: .kernel, result: .void, name: "run", parameters: [], body: body))])
            }
            let first = build()
            let second = build()
            #expect(first == second)
            #expect(first.text == second.text)
        }

        @Test
        func `A compound operand is put in parentheses, whatever the precedence`() {
            let sum = Apple.MetalShadingLanguage.Expression.binary(.name("a"), .plus, .name("b"))
            #expect(Apple.MetalShadingLanguage.Expression.binary(.name("c"), .plus, sum).description == "c + (a + b)")
            #expect(Apple.MetalShadingLanguage.Expression.unary(.minus, sum).description == "-(a + b)")
            #expect(Apple.MetalShadingLanguage.Expression.member(.unary(.not, .name("a")), "x").description == "(!a).x")
            #expect(Apple.MetalShadingLanguage.Expression.conditional(sum, .name("c"), sum).description == "(a + b) ? c : (a + b)")
            #expect(Apple.MetalShadingLanguage.Expression.element(.name("v"), sum).description == "v[a + b]")
        }

        @Test
        func `An integer literal is unsigned with its width and a float is its bit pattern`() {
            #expect(Apple.MetalShadingLanguage.Expression.uint(7).description == "7u")
            #expect(Apple.MetalShadingLanguage.Expression.ulong(7).description == "7ul")
            #expect(Apple.MetalShadingLanguage.Expression.uint(.max).description == "4294967295u")
            #expect(Apple.MetalShadingLanguage.Expression.float(Float.nan.bitPattern).description == "as_type<float>(\(Float.nan.bitPattern)u)")
            #expect(Apple.MetalShadingLanguage.Expression.float(Float(0.1).bitPattern).description == "as_type<float>(1036831949u)")
        }

        @Test
        func `A name is written as it is given, unchecked`() {
            let body: [Apple.MetalShadingLanguage.Statement] = [.declare(.uint, "float", nil), .declare(.uint, "float", nil), .evaluate(.name("undeclared"))]
            let text = Apple.MetalShadingLanguage.Source([.function(Apple.MetalShadingLanguage.Function(role: .kernel, result: .void, name: "kernel", parameters: [], body: body))]).text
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
