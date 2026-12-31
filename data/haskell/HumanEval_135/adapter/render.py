def render(case, args, expected):
    arr = args[0]
    if any(isinstance(x, float) for x in arr):
        encode, item_type = L.double, "Double"
    else:
        encode, item_type = L.int, "Int"
    items = ", ".join(encode(x) for x in arr)
    return f"check {case} ([{items}] :: [{item_type}]) ({L.int(expected)})"
