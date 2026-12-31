def render(case, args, expected):
    # Parentheses keep a negative literal from parsing as a subtraction.
    return f"check {case} ({L.int(args[0])}) ({L.int(expected)})"
