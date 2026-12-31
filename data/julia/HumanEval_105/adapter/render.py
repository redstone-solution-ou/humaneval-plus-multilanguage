def render(case, args, expected):
    arr = L.vector("Int64", [L.int(x) for x in args[0]])
    want = L.vector("String", [L.str(s) for s in expected])
    return f"check({case}, {arr}, {want})"
