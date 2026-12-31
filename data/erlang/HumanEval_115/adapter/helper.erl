check(C, Grid, Capacity, Expected) ->
    case solution:max_fill(Grid, Capacity) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: max_fill(~w, ~w) returned ~p, expected ~p",
                [C, Grid, Capacity, Result, Expected]))})
    end.
