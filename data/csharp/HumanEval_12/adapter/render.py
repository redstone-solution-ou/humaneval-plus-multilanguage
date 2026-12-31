def render(case, args, expected) -> str:
    strings = args[0]
    if strings:
        items = "new List<string> { " + ", ".join(L.str(s) for s in strings) + " }"
    else:
        items = "new List<string>()"
    result = L.null() if expected is None else L.str(expected)
    return f"Check({L.int(case)}, {items}, {result})"
