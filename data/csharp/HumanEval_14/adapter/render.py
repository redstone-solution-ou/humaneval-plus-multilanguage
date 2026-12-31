def render(case, args, expected):
    text = L.str(args[0])
    items = ", ".join(L.str(item) for item in expected)
    array = "new string[] { " + items + " }" if items else "new string[] { }"
    return f"Check({case}, {text}, {array})"
