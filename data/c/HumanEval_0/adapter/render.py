def render(case, args, expected):
    numbers, threshold = args
    array = L.array("double", [L.double(x) for x in numbers])
    return (
        f"test_check({case}, {array}, {len(numbers)}, "
        f"{L.double(threshold)}, {L.bool(expected)})"
    )
