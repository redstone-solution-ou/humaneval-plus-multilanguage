def render(case, args, expected) -> str:
    a, b = args
    items = [L.int(x) for x in expected]
    return f"check({case}, {L.int(a)}, {L.int(b)}, {L.vector('Int64', items)})"
