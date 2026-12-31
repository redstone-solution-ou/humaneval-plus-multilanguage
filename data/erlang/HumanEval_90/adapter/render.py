def render(case, args, expected):
    items = ", ".join(L.int(value) for value in args[0])
    result = L.atom("undefined") if expected is None else L.int(expected)
    return f"check({case}, [{items}], {result})"
