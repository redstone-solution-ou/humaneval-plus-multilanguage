def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    items, threshold = args
    list_text = "[" + ", ".join(number(x) for x in items) + "]"
    return f"check({case}, {list_text}, {L.int(int(threshold))}, {L.bool(expected)})"
