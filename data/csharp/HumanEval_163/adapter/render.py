def render(case, args, expected):
    a, b = args
    items = ", ".join(L.long(x) for x in expected)
    return f"Test.Check({case}, {L.long(a)}, {L.long(b)}, new List<long> {{ {items} }})"
