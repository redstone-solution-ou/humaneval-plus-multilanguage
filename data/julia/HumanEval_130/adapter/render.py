def render(case, args, expected) -> str:
    n = args[0]
    items = [L.float(x) for x in expected]
    return f"check({case}, {L.int(n)}, {L.vector('Float64', items)})"
