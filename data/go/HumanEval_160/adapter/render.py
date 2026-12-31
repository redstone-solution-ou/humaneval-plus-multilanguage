def render(case, args, expected):
    operators, operands = args
    ops = "[]string{" + ", ".join(L.str(x) for x in operators) + "}"
    nums = "[]int{" + ", ".join(L.int(x) for x in operands) + "}"
    return "check(t, " + ", ".join([L.int(case), ops, nums, L.str(str(expected))]) + ")"
