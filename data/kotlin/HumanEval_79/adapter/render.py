def render(case, args, expected) -> str:
    decimal = args[0]
    return f"check({L.int(case)}, {L.bigint(decimal)}, {L.str(expected)})"
