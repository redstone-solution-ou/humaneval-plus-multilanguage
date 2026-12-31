def render(case, args, expected):
    string = args[0]
    items = ", ".join(L.str(item) for item in expected)
    return f"check {L.int(case)} {L.str(string)} [{items}]"
