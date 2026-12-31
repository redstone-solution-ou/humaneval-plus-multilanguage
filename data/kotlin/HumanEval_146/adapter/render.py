def render(case, args, expected) -> str:
    nums = args[0]
    items = ", ".join(L.long(x) for x in nums)
    return f"check({case}, listOf({items}), {L.long(expected)})"
