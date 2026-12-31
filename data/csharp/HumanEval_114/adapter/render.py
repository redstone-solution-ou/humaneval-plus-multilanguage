def render(case, args, expected) -> str:
    nums = ", ".join(L.long(int(x)) for x in args[0])
    return f"Check({case}, new long[] {{ {nums} }}, {L.long(int(expected))})"
