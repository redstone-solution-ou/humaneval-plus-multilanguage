check(C, Words, Expected) ->
    case solution:find_max(Words) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.
