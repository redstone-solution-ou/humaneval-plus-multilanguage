def render(case, args, expected) -> str:
    numbers = ", ".join(L.float(float(x)) for x in args[0])
    return f"check({case}, &[{numbers}], {L.float(float(expected))})"
