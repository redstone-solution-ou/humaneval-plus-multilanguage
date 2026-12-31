def render(case, args, expected) -> str:
    numbers = ", ".join(L.int(int(v)) for v in args[0])
    return f"check({case}, &[{numbers}], {L.bool(expected)})"
