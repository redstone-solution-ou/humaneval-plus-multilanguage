"""
    do_algebra(operators::Vector{String}, operands::Vector{Int})::BigInt

Build an algebraic expression from `operators` and `operands`, and return the value of
this expression.

The expression is made by placing `operators[i]` between `operands[i]` and
`operands[i + 1]`. The operators are given as these strings:

- `"+"`: addition
- `"-"`: subtraction
- `"*"`: multiplication
- `"//"`: floor division (an integer division, not a `Rational`)
- `"**"`: exponentiation

The usual precedence rules apply: exponentiation binds tightest and is right-associative,
then come multiplication and floor division, then addition and subtraction, which are all
left-associative.

The result can be far outside the range of `Int`, so the expression is evaluated exactly
and returned as a `BigInt`.

# Notes
- The length of `operators` is equal to the length of `operands` minus one.
- `operands` holds non-negative integers.
- `operators` has at least one element, and `operands` has at least two elements.

# Examples
```julia-repl
julia> do_algebra(["+", "*", "-"], [2, 3, 4, 5])  # 2 + 3 * 4 - 5
9
```
"""
function do_algebra(operators::Vector{String}, operands::Vector{Int})::BigInt
    ops = copy(operators)
    values = BigInt.(operands)

    # Exponentiation is right-associative: reduce it from right to left.
    for i in length(ops):-1:1
        if ops[i] == "**"
            values[i] = values[i]^values[i + 1]
            deleteat!(values, i + 1)
            deleteat!(ops, i)
        end
    end

    # `total` holds the finished terms, `term` is the signed term being built.
    total = big(0)
    negative = false
    term = values[1]
    for (op, value) in zip(ops, values[2:end])
        if op == "*"
            term *= value
        elseif op == "//"
            term = fld(term, value)
        elseif op == "+" || op == "-"
            total += negative ? -term : term
            negative = op == "-"
            term = value
        else
            throw(ArgumentError("unknown operator: $op"))
        end
    end
    return total + (negative ? -term : term)
end
