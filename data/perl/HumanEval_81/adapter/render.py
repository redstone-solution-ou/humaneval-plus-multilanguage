def render(case, args, expected) -> str:
    def number(value):
        return L.int(value) if isinstance(value, int) else L.float(value)

    grades = "[" + ", ".join(number(g) for g in args[0]) + "]"
    letters = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"check({case}, {grades}, {letters})"
