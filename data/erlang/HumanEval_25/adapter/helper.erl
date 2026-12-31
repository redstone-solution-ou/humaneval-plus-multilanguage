check(C, N, Expected) ->
    case solution:factorize(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: factorize(~w) returned ~w, expected ~w",
                              [C, N, Result, Expected]))})
    end.
