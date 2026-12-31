def render(case, args, expected):
    arr, k = args
    parts = [
        str(case),
        L.array("int64_t", [L.int(x) for x in arr]),
        L.int(len(arr)),
        L.int(k),
        L.array("int64_t", [L.int(x) for x in expected]),
        L.int(len(expected)),
    ]
    return "test_check(" + ", ".join(parts) + ")"
