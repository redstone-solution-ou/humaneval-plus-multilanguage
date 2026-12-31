def render(case, args, expected) -> str:
    num = L.int(args[0])
    exp = "[" + ", ".join(L.int(v) for v in expected) + "]"
    return f"test_check({case}, {num}, {exp})"
