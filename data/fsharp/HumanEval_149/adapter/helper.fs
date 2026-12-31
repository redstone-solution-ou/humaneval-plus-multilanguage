let check (c: int) (words: string list) (expected: string list) : unit =
    let result = sortedListSum words
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
