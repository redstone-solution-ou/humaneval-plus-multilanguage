def render(case, args, expected):
    operators, operands = args
    ops = "[" + ", ".join(L.str(x) for x in operators) + "]"
    nums = "[" + ", ".join(L.int(x) for x in operands) + "]"
    return f"check({L.int(case)}, {ops}, {nums}, {L.bigint(expected)})"
