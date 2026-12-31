def render(case, args, expected) -> str:
    def item(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    def array(values):
        return "{" + ", ".join(item(v) for v in values) + "}"

    l1, l2 = args
    return f"check({L.int(case)}, {array(l1)}, {array(l2)}, {array(expected)})"
