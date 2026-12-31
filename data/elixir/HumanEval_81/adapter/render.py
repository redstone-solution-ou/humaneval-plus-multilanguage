def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    grades = "[" + ", ".join(number(g) for g in args[0]) + "]"
    letters = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"check({L.int(case)}, {grades}, {letters})"
