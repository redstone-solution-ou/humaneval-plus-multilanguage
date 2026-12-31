def render(case, args, expected) -> str:
    lst1, lst2 = args
    a = L.list([L.int64(x) for x in lst1])
    b = L.list([L.int64(x) for x in lst2])
    return f"check {L.int(case)} {a} {b} {L.str(expected)}"
