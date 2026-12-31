def render(case, args, expected) -> str:
    operators, operands = args
    ops = "[" + ", ".join(L.str(op) for op in operators) + "]"
    nums = "[" + ", ".join(L.int(n) for n in operands) + "]"
    return f"test_check({L.int(case)}, {ops}, {nums}, {L.str(str(int(expected)))})"
