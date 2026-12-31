def render(case, args, expected):
    string = L.str(args[0])
    items = ", ".join(L.str(item) for item in expected)
    return f"check({L.int(case)}, {string}, listOf<String>({items}))"
