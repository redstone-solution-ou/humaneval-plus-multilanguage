def render(case, args, expected):
    n = args[0]
    items = ", ".join(L.double(v) for v in expected)
    return f"Check({case}, {L.long(n)}, new List<double> {{ {items} }})"
