def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.bigint(value) for value in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.bigint(expected)})"
