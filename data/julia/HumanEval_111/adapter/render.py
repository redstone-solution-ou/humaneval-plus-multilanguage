def render(case, args, expected) -> str:
    entries = ", ".join(
        L.str(key) + " => " + L.int(value) for key, value in expected.items()
    )
    return f"check({case}, {L.str(args[0])}, Dict{{String,Int}}({entries}))"
