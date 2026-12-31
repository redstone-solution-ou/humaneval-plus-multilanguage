def render(case, args, expected):
    def longs(values):
        return "List[Long](" + ", ".join(L.long(v) for v in values) + ")"

    lst1, lst2 = args
    return f"check({L.int(case)}, {longs(lst1)}, {longs(lst2)}, {L.str(expected)})"
