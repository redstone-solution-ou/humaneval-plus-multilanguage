def render(case, args, expected) -> str:
    lst1, lst2 = args
    words = ["check", L.int(case), L.int(1 + len(lst1) + len(lst2)), L.int(len(lst1))]
    words += [L.str(s) for s in lst1]
    words += [L.str(s) for s in lst2]
    words += [L.str(s) for s in expected]
    return " ".join(words)
