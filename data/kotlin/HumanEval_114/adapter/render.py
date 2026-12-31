def render(case, args, expected) -> str:
    nums = "listOf(" + ", ".join(L.long(int(v)) for v in args[0]) + ")"
    return f"check({case}, {nums}, {L.long(int(expected))})"
