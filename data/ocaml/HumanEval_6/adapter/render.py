def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    result = "[" + "; ".join(L.int(x) for x in expected) + "]"
    return f"check {case} {paren_string} {result}"
