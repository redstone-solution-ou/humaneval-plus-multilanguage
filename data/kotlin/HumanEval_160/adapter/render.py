def render(case, args, expected):
    operators, operands = args
    ops = "listOf(" + ", ".join(L.str(x) for x in operators) + ")"
    nums = "listOf(" + ", ".join(L.long(x) for x in operands) + ")"
    return f"check({L.int(case)}, {ops}, {nums}, {L.bigint(expected)})"
