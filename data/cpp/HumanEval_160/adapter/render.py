def render(case, args, expected) -> str:
    operators, operands = args
    ops = ", ".join(L.str(op) for op in operators)
    nums = ", ".join(L.int(n) for n in operands)
    return (
        f"test_check({case}, std::vector<std::string>{{{ops}}}, "
        f"std::vector<std::int64_t>{{{nums}}}, {L.int(expected)})"
    )
