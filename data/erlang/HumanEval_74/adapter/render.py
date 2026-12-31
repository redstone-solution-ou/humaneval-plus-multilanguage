def render(case, args, expected):
    def strings(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    lst1, lst2 = args
    return f"check({L.int(case)}, {strings(lst1)}, {strings(lst2)}, {strings(expected)})"
