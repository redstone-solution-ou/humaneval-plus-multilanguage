def render(case, args, expected) -> str:
    numbers = args[0]
    array = L.array("double", [L.double(float(x)) for x in numbers])
    return f"test_check({case}, {array}, {len(numbers)}, {L.double(float(expected))})"
