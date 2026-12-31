let check (c: int) (word: string) (expected: string) : unit =
    let result = getClosestVowel word
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
