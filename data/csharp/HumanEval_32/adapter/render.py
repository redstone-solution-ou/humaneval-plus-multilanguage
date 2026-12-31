def render(case, args, expected) -> str:
    items = ", ".join(L.long(v) for v in args[0])
    xs = "new List<long> { " + items + " }" if items else "new List<long>()"
    return "Test.Check(" + L.int(case) + ", " + xs + ", " + L.double(expected) + ")"
