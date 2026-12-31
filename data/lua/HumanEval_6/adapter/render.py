def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    depths = "{" + ", ".join(L.int(depth) for depth in expected) + "}"
    return f"check({L.int(case)}, {paren_string}, {depths})"
