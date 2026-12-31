def render(case, args, expected) -> str:
    arr, k = args
    items = ", ".join(L.num(x) for x in arr)
    vec = "c(" + items + ")" if arr else "numeric(0)"
    return f"check({L.int(case)}, {vec}, {L.num(k)}, {L.num(expected)})"
