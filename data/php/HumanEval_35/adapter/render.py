def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    items = ", ".join(number(value) for value in args[0])
    return f"test_check({L.int(case)}, [{items}], {number(expected)})"
