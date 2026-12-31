def render(case, args, expected) -> str:
    operators, operands = args
    ops = ", ".join(L.str(op) for op in operators)
    vals = ", ".join(L.int(v) for v in operands)
    return f"check({case}, [{ops}], [{vals}], {L.bigint(expected)})"
