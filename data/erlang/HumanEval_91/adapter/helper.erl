check(C, S, Expected) ->
    case solution:is_bored(S) of
        Expected ->
            ok;
        Actual ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Actual, Expected]))})
    end.
