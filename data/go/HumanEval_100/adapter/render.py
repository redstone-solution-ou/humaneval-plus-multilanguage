def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = ", ".join(L.int(x) for x in expected)
    return f"check(t, {L.int(case)}, {n}, []int{{{items}}})"
