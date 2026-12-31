def render(case, args, expected):
    strings = L.vector("String", [L.str(s) for s in args[0]])
    result = L.vector("String", [L.str(s) for s in expected])
    return f"check({case}, {strings}, {result})"
