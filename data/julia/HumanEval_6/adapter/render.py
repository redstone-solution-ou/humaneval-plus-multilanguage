def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    result = L.vector("Int64", [L.int(v) for v in expected])
    return f"check({case}, {paren_string}, {result})"
