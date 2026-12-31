def render(case, args, expected) -> str:
    numbers = ", ".join(L.long(x) for x in args[0])
    return f"Check({L.int(case)}, new long[] {{ {numbers} }}, {L.long(expected)})"
