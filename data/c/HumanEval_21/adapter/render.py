def render(case, args, expected):
    numbers = args[0]
    numbers_c = L.array("double", [L.double(x) for x in numbers])
    expected_c = L.array("double", [L.double(x) for x in expected])
    return (
        f"test_check({case}, {numbers_c}, {len(numbers)}, "
        f"{expected_c}, {len(expected)})"
    )
