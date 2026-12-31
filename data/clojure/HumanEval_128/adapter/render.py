def render(case, args, expected) -> str:
    arr = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    exp = L.nil() if expected is None else L.int(expected)
    return "(check " + L.int(case) + " " + arr + " " + exp + ")"
