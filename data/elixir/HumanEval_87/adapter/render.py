def render(case, args, expected) -> str:
    lst, x = args

    def integer(v):
        # A Python bool is the integer 0 or 1 here.
        return L.int(int(v) if isinstance(v, bool) else v)

    rows = "[" + ", ".join(
        "[" + ", ".join(integer(v) for v in row) + "]" for row in lst
    ) + "]"
    coords = "[" + ", ".join(
        "{" + ", ".join(integer(v) for v in pair) + "}" for pair in expected
    ) + "]"
    return f"check({L.int(case)}, {rows}, {integer(x)}, {coords})"
