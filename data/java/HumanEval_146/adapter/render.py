def render(case, args, expected) -> str:
    nums = ", ".join(L.long(x) for x in args[0])
    return f"check({L.int(case)}, List.of({nums}), {L.long(expected)})"
