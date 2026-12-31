def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return "double(" + L.double(value) + ")"
        return "std::int64_t(" + L.int(int(value)) + ")"

    items = ", ".join(number(value) for value in args[0])
    numbers = "std::vector<std::variant<std::int64_t, double>>{" + items + "}"
    return f"test_check({case}, {numbers}, {L.int(int(expected))})"
