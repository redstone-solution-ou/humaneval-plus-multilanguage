def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    result = "[" + ", ".join(L.int(value) for value in expected) + "]"
    return f"check({L.int(case)}, {paren_string}, {result})"
