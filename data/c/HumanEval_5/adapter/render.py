def render(case, args, expected):
    numbers, delimiter = args
    numbers_c = L.array("int64_t", [L.int(x) for x in numbers])
    expected_c = L.array("int64_t", [L.int(x) for x in expected])
    return (
        f"test_check({case}, {numbers_c}, {len(numbers)}, {L.int(delimiter)}, "
        f"{expected_c}, {len(expected)})"
    )
