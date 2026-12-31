def render(case, args, expected) -> str:
    operators, operands = args
    ops = "[" + ", ".join(L.atom(op) for op in operators) + "]"
    nums = "[" + ", ".join(L.int(n) for n in operands) + "]"
    return f"check({L.int(case)}, {ops}, {nums}, {L.int(expected)})"
