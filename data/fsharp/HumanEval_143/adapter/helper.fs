let check (c: int) (sentence: string) (expected: string) : unit =
    let result = wordsInSentence sentence
    if not (String.Equals(result, expected, StringComparison.Ordinal)) then
        failwithf "case %d: wordsInSentence %A returned %A, expected %A" c sentence result expected
