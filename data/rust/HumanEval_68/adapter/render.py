def render(case, args, expected) -> str:
    arr = ", ".join(L.int(x) for x in args[0])
    exp = ", ".join(L.int(x) for x in expected)
    return f"check({case}, &[{arr}], &[{exp}])"
