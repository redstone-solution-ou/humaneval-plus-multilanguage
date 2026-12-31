def render(case, args, expected) -> str:
    (lst,) = args
    items = ", ".join(L.int(x) for x in lst)
    return f"check({L.int(case)}, [{items}], {L.int(expected)})"
