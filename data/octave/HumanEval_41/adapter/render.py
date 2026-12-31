def render(case, args, expected) -> str:
    n = L.str(str(int(args[0])))
    want = L.str(str(int(expected)))
    return f"check({L.num(case)}, {n}, {want})"
