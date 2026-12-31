def render(case, args, expected):
    l = args[0]
    if l and all(isinstance(v, bool) for v in l):
        kind, encode = "bools", L.bool
    elif all(isinstance(v, int) for v in l):
        kind, encode = "ints", L.int
    elif all(isinstance(v, str) for v in l):
        kind, encode = "strings", L.str
    else:
        kind, encode = "floats", L.float
    values = L.list([encode(v) for v in l])
    result = L.list([encode(v) for v in expected])
    return f"check {case} {kind} {values} {result}"
