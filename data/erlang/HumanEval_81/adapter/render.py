def render(case, args, expected):
    def number(value):
        return L.float(value) if isinstance(value, float) else L.int(value)

    grades = "[" + ", ".join(number(g) for g in args[0]) + "]"
    letters = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"check({L.int(case)}, {grades}, {letters})"
