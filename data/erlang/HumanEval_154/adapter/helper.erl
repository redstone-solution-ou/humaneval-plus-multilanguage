check(C, Word, Pattern, Expected) ->
    case solution:cycpattern_check(Word, Pattern) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p",
                              [C, Result, Expected]))})
    end.
