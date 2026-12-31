def render(case, args, expected) -> str:
    entries = ", ".join(
        f"{L.str(key)} => {L.int(value)}" for key, value in expected.items()
    )
    return f"check({L.int(case)}, {L.str(args[0])}, {{{entries}}})"
