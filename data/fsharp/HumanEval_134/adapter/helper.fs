let check (c: int) (txt: string) (expected: bool) : unit =
    let result = checkIfLastCharIsALetter txt
    if result <> expected then
        failwithf "case %d: got %b, expected %b" c result expected
