def render(case, args, expected):
    operators, operands = args
    ops = ", ".join(L.str(x) for x in operators)
    nums = ", ".join(L.long(x) for x in operands)
    return (
        f"Test.Check({case}, new string[] {{ {ops} }}, "
        f"new long[] {{ {nums} }}, {L.bigint(expected)})"
    )
