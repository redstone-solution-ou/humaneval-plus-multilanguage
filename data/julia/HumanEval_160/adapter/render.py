def render(case, args, expected) -> str:
    operators, operands = args
    ops = L.vector("String", [L.str(op) for op in operators])
    nums = L.vector("Int64", [L.int(n) for n in operands])
    return f"check({case}, {ops}, {nums}, {L.bigint(expected)})"
