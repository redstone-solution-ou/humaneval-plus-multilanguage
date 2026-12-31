def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    groups = "[" + ", ".join(L.str(item) for item in expected) + "]"
    return f"check({L.int(case)}, {paren_string}, {groups})"
