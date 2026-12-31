def render(case, args, expected) -> str:
    operators, operands = args
    ops = "List(" + ", ".join(L.str(op) for op in operators) + ")"
    nums = "List(" + ", ".join(L.long(n) for n in operands) + ")"
    return f"check({L.int(case)}, {ops}, {nums}, {L.bigint(expected)})"
