def render(case, args, expected):
    n = L.long(args[0])
    items = ", ".join(L.long(x) for x in expected)
    return f"Test.Check({L.int(case)}, {n}, new List<long> {{ {items} }})"
