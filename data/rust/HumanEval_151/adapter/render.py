def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return "Number::Float(" + L.float(v) + ")"
        return "Number::Int(" + L.int(int(v)) + ")"

    items = ", ".join(number(v) for v in args[0])
    return f"check({case}, &[{items}], {L.int(int(expected))})"
