def render(case, args, expected):
    operators = ", ".join(L.str(op) for op in args[0])
    operands = ", ".join(L.int(x) for x in args[1])
    return (
        f"test_check({case}, std::vector<std::string>{{{operators}}}, "
        f"std::vector<std::int64_t>{{{operands}}}, {L.int(expected)})"
    )
