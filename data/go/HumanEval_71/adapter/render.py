def render(case, args, expected) -> str:
    items = ["t", L.int(case)]
    items.extend(L.float(float(value)) for value in args)
    items.append(L.float(float(expected)))
    return "check(" + ", ".join(items) + ")"
