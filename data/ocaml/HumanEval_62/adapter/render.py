def render(case, args, expected) -> str:
    xs = L.list([L.float(x) for x in args[0]])
    want = L.list([L.float(x) for x in expected])
    return f"check {case} {xs} {want}"
