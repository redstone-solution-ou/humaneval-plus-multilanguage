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
    sentence_start(lists:dropwhile(fun is_space/1, S), 0).

%% At the first character of a sentence, after its leading whitespace.
sentence_start("I " ++ Rest, Count) ->
    skip_sentence(Rest, Count + 1);
sentence_start(S, Count) ->
    skip_sentence(S, Count).

%% Skips to the start of the next sentence.
skip_sentence([], Count) ->
    Count;
skip_sentence([C | Rest], Count) when C =:= $.; C =:= $?; C =:= $! ->
    sentence_start(lists:dropwhile(fun is_space/1, Rest), Count);
skip_sentence([_ | Rest], Count) ->
    skip_sentence(Rest, Count).

is_space(C) when C >= 9, C =< 13 -> true;
is_space(C) when C >= 28, C =< 32 -> true;
is_space(C) when C >= 16#2000, C =< 16#200A -> true;
is_space(C) ->
    lists:member(C, [16#85, 16#A0, 16#1680, 16#2028, 16#2029,
                     16#202F, 16#205F, 16#3000]).
