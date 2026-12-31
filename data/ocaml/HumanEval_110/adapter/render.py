def render(case, args, expected):
    lst1, lst2 = args
    a = L.list([L.int(x) for x in lst1])
    b = L.list([L.int(x) for x in lst2])
    return f"check {L.int(case)} {a} {b} {L.str(expected)}"
