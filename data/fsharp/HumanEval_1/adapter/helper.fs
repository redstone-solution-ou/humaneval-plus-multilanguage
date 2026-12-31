let check (c: int) (parenString: string) (expected: string list) : unit =
    let result = separateParenGroups parenString

    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
