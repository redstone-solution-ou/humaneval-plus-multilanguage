-module(solution).
-export([is_bored/1]).

-doc """
You'll be given a string of words, and your task is to count the number
of boredoms. A boredom is a sentence that starts with the word "I".
Sentences are delimited by '.', '?' or '!'.

For example:

```
1> solution:is_bored("Hello world").
0
2> solution:is_bored("The sky is blue. The sun is shining. I love this weather").
1
```
""".
-spec is_bored(S :: string()) -> non_neg_integer().
is_bored(S) ->
    erlang:error(not_implemented).
