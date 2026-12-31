def render(case, args, expected) -> str:
    text = L.str(args[0])
    result = L.nil() if expected is None else L.str(expected)
    return f"check({case}, {text}, {result})"
