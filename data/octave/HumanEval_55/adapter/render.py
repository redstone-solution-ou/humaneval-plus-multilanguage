def render(case, args, expected) -> str:
    n = L.num(int(args[0]))
    # A decimal string keeps every digit of an int64 above 2^53.
    want = L.str(str(int(expected)))
    return f"check({case}, {n}, {want})"
