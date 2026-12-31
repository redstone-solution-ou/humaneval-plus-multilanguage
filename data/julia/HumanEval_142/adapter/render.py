def render(case, args, expected) -> str:
    lst = L.vector("Int64", [L.int(x) for x in args[0]])
    return f"check({case}, {lst}, {L.bigint(expected)})"
