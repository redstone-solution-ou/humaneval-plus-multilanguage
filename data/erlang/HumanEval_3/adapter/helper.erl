check(C, Operations, Expected) ->
    case solution:below_zero(Operations) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: below_zero(~w) returned ~p, expected ~p",
                [C, Operations, Result, Expected]))})
    end.
