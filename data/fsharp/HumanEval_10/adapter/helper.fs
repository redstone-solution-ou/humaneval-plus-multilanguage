let check (c: int) (text: string) (expected: string) : unit =
    let result = makePalindrome text

    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
