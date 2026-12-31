def render(case, args, expected) -> str:
    operators, operands = args
    ops = "List.<String>of(" + ", ".join(L.str(x) for x in operators) + ")"
    nums = "List.<Long>of(" + ", ".join(L.long(x) for x in operands) + ")"
    return f"check({L.int(case)}, {ops}, {nums}, {L.bigint(expected)})"
