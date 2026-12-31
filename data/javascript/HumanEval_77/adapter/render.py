def render(case, args, expected) -> str:
    (a,) = args
    return f"check({L.int(case)}, {L.bigint(a)}, {L.bool(expected)})"
