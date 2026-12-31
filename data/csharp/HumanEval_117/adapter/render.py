def render(case, args, expected) -> str:
    s, n = args
    items = ", ".join(L.str(word) for word in expected)
    words = "new List<string> { " + items + " }" if items else "new List<string>()"
    return "Check(" + ", ".join([L.int(case), L.str(s), L.long(n), words]) + ")"
