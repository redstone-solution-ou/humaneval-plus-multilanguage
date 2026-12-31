def render(case, args, expected) -> str:
    q, w = args
    items = ", ".join(L.int(x) for x in q)
    return f"test_check({case}, std::vector<std::int64_t>{{{items}}}, {L.int(w)}, {L.bool(expected)})"
