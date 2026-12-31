def render(case, args, expected) -> str:
    n = L.long(args[0])
    counts = ", ".join(L.long(value) for value in expected)
    return f"check({L.int(case)}, {n}, new Solution.PalindromeCounts({counts}))"
