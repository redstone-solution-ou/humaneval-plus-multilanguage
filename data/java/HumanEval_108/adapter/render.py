def render(case, args, expected) -> str:
    arr = args[0]
    items = ", ".join(L.bigint(v) for v in arr)
    return f"check({L.int(case)}, List.of({items}), {L.long(expected)})"
