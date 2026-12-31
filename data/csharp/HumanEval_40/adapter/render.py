def render(case, args, expected) -> str:
    items = ", ".join(L.long(int(v)) for v in args[0])
    return f"Check({case}, new long[] {{ {items} }}, {L.bool(expected)})"
