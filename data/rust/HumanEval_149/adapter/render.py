def render(case, args, expected) -> str:
    def words(values):
        return "&[" + ", ".join(L.str(v) for v in values) + "]"

    return f"check({case}, {words(args[0])}, {words(expected)})"
