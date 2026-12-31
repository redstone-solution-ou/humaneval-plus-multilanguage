def render(case, args, expected) -> str:
    items = [L.float(float(x)) for x in args[0]]
    return f"check({case}, {L.vector('Float64', items)}, {L.float(float(expected))})"
