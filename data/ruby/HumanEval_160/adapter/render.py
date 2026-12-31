def render(case, args, expected) -> str:
    operator, operand = args
    operators = "[" + ", ".join(L.str(op) for op in operator) + "]"
    operands = "[" + ", ".join(L.int(value) for value in operand) + "]"
    return f"check({L.int(case)}, {operators}, {operands}, {L.int(expected)})"
