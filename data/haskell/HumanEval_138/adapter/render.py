def render(case, args, expected):
    # Parentheses keep negative literals valid as function arguments.
    return f"check {case} ({L.int(args[0])}) {L.bool(expected)}"
