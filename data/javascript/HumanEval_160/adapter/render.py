def render(case, args, expected) -> str:
    operators, operands = args
    ops = "[" + ", ".join(L.str(op) for op in operators) + "]"
    nums = "[" + ", ".join(L.bigint(n) for n in operands) + "]"
    return f"check({L.int(case)}, {ops}, {nums}, {L.bigint(expected)})"
