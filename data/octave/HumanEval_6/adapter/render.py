def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    want = L.row([L.num(x) for x in expected])
    return f"check({L.num(case)}, {paren_string}, {want})"
