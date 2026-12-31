def render(case, args, expected) -> str:
    operators, operands = args
    words = ["check", L.int(case), L.str(str(expected))]
    words += [L.str(op) for op in operators]
    words += [L.int(n) for n in operands]
    return " ".join(words)
