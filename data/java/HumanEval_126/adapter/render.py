def render(case, args, expected) -> str:
    numbers = ", ".join(L.long(x) for x in args[0])
    return f"check({L.int(case)}, List.of({numbers}), {L.bool(expected)})"
