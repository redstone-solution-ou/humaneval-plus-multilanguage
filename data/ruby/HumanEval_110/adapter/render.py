def render(case, args, expected) -> str:
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    lst1, lst2 = args
    return f"check({L.int(case)}, {ints(lst1)}, {ints(lst2)}, {L.str(expected)})"
