check(C, Arr, K, Expected) ->
    case solution:maximum(Arr, K) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: maximum(~w, ~w) returned ~w, expected ~w",
                [C, Arr, K, Result, Expected]))})
    end.
