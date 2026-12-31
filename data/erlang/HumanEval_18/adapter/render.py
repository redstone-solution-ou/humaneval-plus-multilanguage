def render(case, args, expected) -> str:
    string, substring = args
    return (
        f"check({L.int(case)}, {L.str(string)}, "
        f"{L.str(substring)}, {L.int(expected)})"
    )
