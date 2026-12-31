def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return "std::int64_t{" + L.int(int(value)) + "}"

    values = ", ".join(number(value) for value in args)
    return f"test_check({case}, {values}, {L.bool(expected)})"
