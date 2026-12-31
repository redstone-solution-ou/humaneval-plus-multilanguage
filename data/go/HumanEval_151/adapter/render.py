def number(x) -> str:
    # An element is an int or a float64: the type of the Python value gives the type of the Go value.
    if isinstance(x, float):
        return "float64(" + L.float(x) + ")"
    return "int(" + L.int(x) + ")"


def render(case, args, expected) -> str:
    numbers = "[]any{" + ", ".join(number(x) for x in args[0]) + "}"
    return f"check(t, {L.int(case)}, {numbers}, {L.int(expected)})"
