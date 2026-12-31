def render(case, args, expected):
    operator, operand = args
    if operator:
        ops = "c(" + ", ".join(L.str(x) for x in operator) + ")"
    else:
        ops = "character(0)"
    if operand:
        nums = "c(" + ", ".join(L.num(x) for x in operand) + ")"
    else:
        nums = "numeric(0)"
    return f"check({L.int(case)}, {ops}, {nums}, {L.num(expected)})"
