def render(case, args, expected):
    num = L.int(args[0])
    exp = "{" + ", ".join(L.int(x) for x in expected) + "}"
    return f"check({L.int(case)}, {num}, {exp})"
