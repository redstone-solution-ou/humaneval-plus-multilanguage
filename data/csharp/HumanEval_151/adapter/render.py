def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return L.double(v)
        return L.long(int(v))

    items = ", ".join(number(v) for v in args[0])
    return f"Check({case}, new List<object> {{ {items} }}, {L.long(int(expected))})"
