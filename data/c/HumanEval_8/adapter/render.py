def render(case, args, expected):
    numbers = args[0]
    array = L.array("int64_t", [L.int(n) for n in numbers])
    return (
        f"test_check({case}, {array}, {len(numbers)}, "
        f"{L.int(expected[0])}, {L.int(expected[1])})"
    )
