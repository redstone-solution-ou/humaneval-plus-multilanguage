def render(case, args, expected):
    paren_string = L.str(args[0])
    items = ", ".join(L.long(x) for x in expected)
    return f"check({L.int(case)}, {paren_string}, listOf<Long>({items}))"
