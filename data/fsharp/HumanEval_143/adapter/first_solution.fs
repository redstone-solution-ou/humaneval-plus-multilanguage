module Solution

open System

let private isPrime (n: int) : bool =
    n >= 2
    && Seq.initInfinite (fun i -> i + 2)
       |> Seq.takeWhile (fun d -> d * d <= n)
       |> Seq.forall (fun d -> n % d <> 0)

/// <summary>
/// Given a sentence made of words separated by a space, returns a string that contains
/// the words of the sentence whose lengths are prime numbers, separated by a space.
/// The words keep the order that they have in the original sentence.
/// </summary>
/// <remarks>
/// Constraints:
///   * 1 &lt;= sentence.Length &lt;= 100
///   * sentence contains only letters and spaces
/// </remarks>
/// <example>
/// <code>
/// wordsInSentence "This is a test"        // "is"
/// wordsInSentence "lets go for swimming"  // "go for"
/// </code>
/// </example>
let wordsInSentence (sentence: string) : string =
    sentence.Split(' ', StringSplitOptions.RemoveEmptyEntries)
    |> Array.filter (fun word -> isPrime word.Length)
    |> String.concat " "
