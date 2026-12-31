def render(case, args, expected):
    l = args[0]
    if any(isinstance(v, float) for v in list(l) + list(expected)):
        encode, eq, show = L.float, "close", "show_float"
    else:
        encode, eq, show = L.int, "Int.equal", "string_of_int"
    given = L.list([encode(v) for v in l])
    wanted = L.list([encode(v) for v in expected])
    return f"check {case} {eq} {show} ({given}) ({wanted})"
