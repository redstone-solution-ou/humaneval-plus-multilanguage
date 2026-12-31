def render(case, args, expected) -> str:
    def vector(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    arr, k = args
    return "(check " + " ".join([L.int(case), vector(arr), L.int(k), vector(expected)]) + ")"
