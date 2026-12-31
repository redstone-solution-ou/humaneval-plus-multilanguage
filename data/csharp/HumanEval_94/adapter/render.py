def render(case, args, expected) -> str:
    lst = args[0]
    items = ", ".join(L.long(x) for x in lst)
    return f"Check({case}, new long[] {{ {items} }}, {L.long(expected)})"
