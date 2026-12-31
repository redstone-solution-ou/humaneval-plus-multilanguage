def render(case, args, expected):
    numbers = args[0]
    parts = [
        str(case),
        L.array("int64_t", [L.int(x) for x in numbers]),
        str(len(numbers)),
        L.array("int64_t", [L.int(x) for x in expected]),
        str(len(expected)),
    ]
    return "test_check(" + ", ".join(parts) + ")"
