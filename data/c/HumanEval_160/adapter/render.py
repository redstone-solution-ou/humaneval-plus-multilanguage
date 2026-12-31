def render(case, args, expected):
    operators, operands = args
    ops = L.array("const char *", [L.str(op) for op in operators])
    nums = L.array("int64_t", [L.int(x) for x in operands])
    return f"test_check({case}, {ops}, {nums}, {len(operands)}, {L.int(expected)})"
