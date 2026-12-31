def render(case, args, expected) -> str:
    arr, k = args
    items = ", ".join(L.long(x) for x in arr)
    return f"Test.Check({case}, new long[] {{ {items} }}, {L.long(k)}, {L.long(expected)})"
