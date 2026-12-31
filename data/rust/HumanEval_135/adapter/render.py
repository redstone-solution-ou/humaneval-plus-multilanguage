def render(case, args, expected) -> str:
    (arr,) = args
    items = ", ".join(L.float(float(x)) for x in arr)
    return f"check({case}, &[{items}], {L.int(expected)})"
