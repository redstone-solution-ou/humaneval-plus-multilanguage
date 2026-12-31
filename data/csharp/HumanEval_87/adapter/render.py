def render(case, args, expected):
    def new_list(item_type, items):
        items = list(items)
        if not items:
            return "new List<" + item_type + ">()"
        return "new List<" + item_type + "> { " + ", ".join(items) + " }"

    lst, x = args
    rows = new_list("List<long>", (new_list("long", (L.long(v) for v in row)) for row in lst))
    coords = new_list(
        "(long Row, long Column)",
        ("(" + L.long(r) + ", " + L.long(c) + ")" for r, c in expected),
    )
    return "Test.Check(" + ", ".join([str(case), rows, L.long(x), coords]) + ")"
