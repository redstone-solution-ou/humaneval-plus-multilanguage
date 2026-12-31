def render(case, args, expected) -> str:
    groups = ", ".join(L.str(group) for group in expected)
    return f"check({L.int(case)}, {L.str(args[0])}, [{groups}])"
