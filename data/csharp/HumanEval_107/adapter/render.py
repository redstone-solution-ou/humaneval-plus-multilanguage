def render(case, args, expected) -> str:
    n = L.long(args[0])
    even = L.long(expected[0])
    odd = L.long(expected[1])
    return f"Test.Check({case}, {n}, ({even}, {odd}))"
