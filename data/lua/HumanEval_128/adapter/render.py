def render(case, args, expected):
    arr = "{" + ", ".join(L.int(x) for x in args[0]) + "}"
    result = L.nil() if expected is None else L.int(expected)
    return f"check({case}, {arr}, {result})"
