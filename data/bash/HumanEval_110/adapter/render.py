def render(case, args, expected):
    lst1, lst2 = args
    words = ["check", str(case), L.str(expected)]
    words += [L.int(x) for x in lst1]
    words.append("--")
    words += [L.int(x) for x in lst2]
    return " ".join(words)
