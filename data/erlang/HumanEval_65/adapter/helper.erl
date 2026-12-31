check(C, X, Shift, Expected) ->
    case solution:circular_shift(X, Shift) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: circular_shift(~0p, ~0p) returned ~0p, expected ~0p",
                              [C, X, Shift, Result, Expected]))})
    end.
