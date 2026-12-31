def render(case, args, expected) -> str:
    numbers, delimiter = args
    numbers_src = L.vector("Int64", [L.int(x) for x in numbers])
    expected_src = L.vector("Int64", [L.int(x) for x in expected])
    return f"check({case}, {numbers_src}, {L.int(delimiter)}, {expected_src})"
