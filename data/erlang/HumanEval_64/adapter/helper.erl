check(C, Word, Expected) ->
    case solution:vowels_count(Word) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: vowels_count(~p) returned ~p, expected ~p",
                [C, Word, Result, Expected]))})
    end.
