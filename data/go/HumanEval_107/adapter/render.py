def render(case, args, expected) -> str:
    parts = ["t", L.int(case), L.int(args[0]), L.int(expected[0]), L.int(expected[1])]
    return "check(" + ", ".join(parts) + ")"
