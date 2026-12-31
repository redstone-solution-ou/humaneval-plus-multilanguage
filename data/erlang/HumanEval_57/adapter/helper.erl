check(C, L, Expected) ->
    case solution:monotonic(L) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: monotonic(~w) returned ~p, expected ~p",
                              [C, L, Result, Expected]))})
    end.
