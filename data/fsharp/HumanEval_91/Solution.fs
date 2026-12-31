module Solution

open System

/// You are given a string of words, and your task is to count the number of
/// boredoms. A boredom is a sentence that starts with the word "I", followed
/// by a space.
/// Sentences are delimited by '.', '?' or '!'. Whitespace at the start and at
/// the end of a sentence is not part of the sentence.
///
/// For example:
///
///     isBored "Hello world" = 0L
///     isBored "The sky is blue. The sun is shining. I love this weather" = 1L
let isBored (text: string) : int64 =
    text.Split([| '.'; '?'; '!' |])
    |> Array.filter (fun sentence -> sentence.Trim().StartsWith("I ", StringComparison.Ordinal))
    |> Array.length
    |> int64
