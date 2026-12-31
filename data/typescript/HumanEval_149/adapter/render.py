def render(case, args, expected) -> str:
    def strings(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    (lst,) = args
    return f"check({L.int(case)}, {strings(lst)}, {strings(expected)})"
