def render(case, args, expected) -> str:
    strings, substring = args
    strings_code = L.vector("String", [L.str(s) for s in strings])
    expected_code = L.vector("String", [L.str(s) for s in expected])
    return f"check({case}, {strings_code}, {L.str(substring)}, {expected_code})"
