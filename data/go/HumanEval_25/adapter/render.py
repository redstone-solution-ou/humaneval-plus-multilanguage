def render(case, args, expected) -> str:
    items = ", ".join(L.int(x) for x in expected)
    return f"check(t, {L.int(case)}, {L.int(args[0])}, []int{{{items}}})"
