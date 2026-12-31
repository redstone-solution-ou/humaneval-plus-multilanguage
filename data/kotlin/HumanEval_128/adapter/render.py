def render(case, args, expected):
    arr = args[0]
    if arr:
        items = "listOf(" + ", ".join(L.long(x) for x in arr) + ")"
    else:
        items = "emptyList()"
    result = L.null() if expected is None else L.long(expected)
    return "check(" + L.int(case) + ", " + items + ", " + result + ")"
