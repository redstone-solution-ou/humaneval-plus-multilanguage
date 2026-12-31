def render(case, args, expected) -> str:
    def strs(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    lst1, lst2 = args
    return f"check {L.int(case)} {strs(lst1)} {strs(lst2)} {strs(expected)}"
