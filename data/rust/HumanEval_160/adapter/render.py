def render(case, args, expected):
    operator, operand = args
    ops = ", ".join(L.str(op) for op in operator)
    nums = ", ".join(L.int(n) for n in operand)
    return f"check({case}, &[{ops}], &[{nums}], {L.int(expected)})"
