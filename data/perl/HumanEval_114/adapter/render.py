def render(case, args, expected) -> str:
    nums = ", ".join(L.int(int(n)) for n in args[0])
    return f"check({case}, [{nums}], {L.int(int(expected))})"
