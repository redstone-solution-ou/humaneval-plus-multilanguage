def render(case, args, expected):
    lst1, lst2 = args
    a = L.vector("Int64", [L.int(x) for x in lst1])
    b = L.vector("Int64", [L.int(x) for x in lst2])
    return f"check({case}, {a}, {b}, {L.str(expected)})"
