def render(case, args, expected):
    def int_array(values):
        return L.array("int64_t", [L.int(v) for v in values])

    array = args[0]
    return (
        f"test_check({case}, {int_array(array)}, {len(array)}, "
        f"{int_array(expected)}, {len(expected)})"
    )
