def render(case, args, expected) -> str:
    items = ", ".join(
        "{" + L.str(key) + ", " + L.int(value) + "}" for key, value in expected.items()
    )
    expected_map = "std::map<std::string, std::int64_t>{" + items + "}"
    return f"test_check({case}, {L.str(args[0])}, {expected_map})"
