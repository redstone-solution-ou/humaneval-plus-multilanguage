let check (c: int) (txt: string) (expected: SplitResult) : unit =
    let actual = splitWords txt
    if actual <> expected then
        failwithf "case %d: got %A, expected %A" c actual expected
