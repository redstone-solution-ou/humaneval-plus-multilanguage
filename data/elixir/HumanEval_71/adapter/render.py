def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        # A bool is the integer 0 or 1.
        return L.int(int(value))

    parts = [L.int(case)]
    parts.extend(number(value) for value in args)
    parts.append(number(expected))
    return "check(" + ", ".join(parts) + ")"
