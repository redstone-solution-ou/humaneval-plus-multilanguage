def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.num(v) for v in expected)
    return f"check({L.int(case)}, {L.num(n)}, c({items}))"
