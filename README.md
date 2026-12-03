# apple-metal-shading-language

Use this package to build source text in the Metal Shading Language from values, as a code generator does. Start from `Apple.MSL.Source` and its `text`. It neither reads Metal Shading Language text nor compiles it, and it has nothing of the Metal framework: no device, queue or buffer, so it can sit beside Apple's `Metal` module in one file.

## Laws

- Equal values give equal text, on every platform.
- A compound expression is put in parentheses wherever it is an operand, so the text means what the tree says without precedence.
- Integer literals are written unsigned with their width (`7u`, `7ul`), and a `float` literal as its bit pattern, so a constant survives exactly, NaN included.
- A name is written as it is given; the package does not check that names are declared, distinct or not reserved.
