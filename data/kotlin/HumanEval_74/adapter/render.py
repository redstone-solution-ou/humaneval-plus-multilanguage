def render(case, args, expected) -> str:
    def strings(items):
        return "listOf<String>(" + ", ".join(L.str(s) for s in items) + ")"

    lst1, lst2 = args
    return f"check({case}, {strings(lst1)}, {strings(lst2)}, {strings(expected)})"
