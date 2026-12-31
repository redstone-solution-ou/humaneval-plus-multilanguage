def render(case, args, expected) -> str:
    operators, operands = args
    ops = L.list([L.str(op) for op in operators])
    nums = L.list([L.int64(n) for n in operands])
    return f"check {case} {ops} {nums} ({L.bigint(expected)})"
