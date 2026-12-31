def render(case, args, expected) -> str:
    n, x, y = args
    parts = [L.int(case), L.int(n), L.int(x), L.int(y), L.int(expected)]
    return "test_check(" + ", ".join(parts) + ")"
