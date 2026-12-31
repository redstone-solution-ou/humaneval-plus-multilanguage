def render(case, args, expected) -> str:
    items = [L.str(item) for item in expected]
    return "check(" + ", ".join([L.num(case), L.str(args[0]), L.cell(items)]) + ")"
