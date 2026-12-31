check(C, N, Expected) ->
    case solution:f(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: f(~w) returned ~w, expected ~w",
                              [C, N, Result, Expected]))})
    end.
