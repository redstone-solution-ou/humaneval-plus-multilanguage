def render(case, args, expected) -> str:
    def longs(values):
        if not values:
            return "emptyList<Long>()"
        return "listOf(" + ", ".join(L.long(v) for v in values) + ")"

    lst1, lst2 = args
    return f"check({case}, {longs(lst1)}, {longs(lst2)}, {L.str(expected)})"
