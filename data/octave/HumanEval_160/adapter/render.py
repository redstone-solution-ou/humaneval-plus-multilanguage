def render(case, args, expected) -> str:
    operator, operand = args
    operator_text = L.cell([L.str(item) for item in operator])
    operand_text = L.row([L.num(item) for item in operand])
    return f"check({case}, {operator_text}, {operand_text}, {L.num(expected)})"
