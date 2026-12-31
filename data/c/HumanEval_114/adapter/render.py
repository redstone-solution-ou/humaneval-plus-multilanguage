def render(case, args, expected) -> str:
    nums = args[0]
    array = L.array("int64_t", [L.int(int(x)) for x in nums])
    return f"test_check({case}, {array}, {len(nums)}, {L.int(int(expected))})"
