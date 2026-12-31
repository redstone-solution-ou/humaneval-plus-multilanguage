def render(case, args, expected) -> str:
    text = L.str(args[0])
    result = L.null() if expected is None else L.str(expected)
    return f"check({L.int(case)}, {text}, {result})"
