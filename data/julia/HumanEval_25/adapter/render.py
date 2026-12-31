def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = [L.int(x) for x in expected]
    return f"check({case}, {n}, {L.vector('Int64', items)})"
