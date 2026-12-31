check(C, Numbers, Expected) ->
    case solution:rolling_max(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: rolling_max(~w) returned ~w, expected ~w",
                [C, Numbers, Result, Expected]))})
    end.
