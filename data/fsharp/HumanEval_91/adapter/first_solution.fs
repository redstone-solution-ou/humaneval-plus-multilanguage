module Solution

open System
open System.Text.RegularExpressions

/// You are given a string of words, and your task is to count the number of
/// boredoms. A boredom is a sentence that starts with the word "I", followed
/// by a space.
/// Sentences are delimited by '.', '?' or '!'. Whitespace directly after a
/// delimiter is not part of the next sentence.
///
/// For example:
///
///     isBored "Hello world" = 0L
///     isBored "The sky is blue. The sun is shining. I love this weather" = 1L
let isBored (text: string) : int64 =
    Regex.Split(text, @"[.?!]\s*")
    |> Array.filter (fun sentence -> sentence.StartsWith("I ", StringComparison.Ordinal))
    |> Array.length
    |> int64
