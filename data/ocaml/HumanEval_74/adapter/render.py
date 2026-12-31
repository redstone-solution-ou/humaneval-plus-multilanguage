def render(case, args, expected):
    def strs(items):
        return L.list([L.str(s) for s in items])

    lst1, lst2 = args
    return f"check {L.int(case)} {strs(lst1)} {strs(lst2)} {strs(expected)}"
