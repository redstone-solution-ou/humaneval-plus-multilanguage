def render(case, args, expected) -> str:
    lst = "Int64[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check({case}, {lst}, {L.bool(expected)})"
