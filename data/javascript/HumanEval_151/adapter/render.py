def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.float(x) if isinstance(x, float) else L.bigint(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.bigint(expected)})"
