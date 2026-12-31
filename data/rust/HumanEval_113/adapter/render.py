def render(case, args, expected) -> str:
    lst = ", ".join(L.str(s) for s in args[0])
    exp = ", ".join(L.str(s) for s in expected)
    return f"check({case}, &[{lst}], &[{exp}])"
