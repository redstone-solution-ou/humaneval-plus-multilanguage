def render(case, args, expected):
    number, need, remaining = args
    result = "(" + ", ".join(L.int(v) for v in expected) + ")"
    return f"check({case}, {L.int(number)}, {L.int(need)}, {L.int(remaining)}, {result})"
