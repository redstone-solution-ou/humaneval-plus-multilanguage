def render(case, args, expected):
    strings, prefix = args
    strings_text = L.list([L.str(s) for s in strings])
    expected_text = L.list([L.str(s) for s in expected])
    return f"check {case} ({strings_text}) {L.str(prefix)} ({expected_text})"
