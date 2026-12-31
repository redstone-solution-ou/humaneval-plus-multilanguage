def render(case, args, expected):
    operators, operands = args
    ops = "[" + ", ".join(L.str(op) for op in operators) + "]"
    nums = "[" + ", ".join(L.int(n) for n in operands) + "]"
    return f"check {case} {ops} {nums} ({L.int(expected)})"
