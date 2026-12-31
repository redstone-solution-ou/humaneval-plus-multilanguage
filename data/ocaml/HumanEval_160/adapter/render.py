def render(case, args, expected):
    operators, operands = args
    ops = L.list([L.str(op) for op in operators])
    nums = L.list([L.int(n) for n in operands])
    return f"check {case} {ops} {nums} ({L.int(expected)})"
