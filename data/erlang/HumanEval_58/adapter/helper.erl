check(C, L1, L2, Expected) ->
    case solution:common(L1, L2) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: common(~w, ~w) returned ~w, expected ~w",
                [C, L1, L2, Result, Expected]))})
    end.
