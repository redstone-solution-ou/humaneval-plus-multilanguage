check(C, S, Expected) ->
    case solution:decode_cyclic(S) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~0tp, expected ~0tp",
                              [C, Result, Expected]))})
    end.
