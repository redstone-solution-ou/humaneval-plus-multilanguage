def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        items = ", ".join(L.str(word) for word in expected)
        want = "std::vector<std::string>{" + items + "}"
    else:
        want = "std::int64_t{" + L.int(expected) + "}"
    return f"test_check({case}, {L.str(args[0])}, test_result({want}))"
