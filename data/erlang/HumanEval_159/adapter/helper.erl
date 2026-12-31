check(C, Number, Need, Remaining, Expected) ->
    case solution:eat(Number, Need, Remaining) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: eat(~p, ~p, ~p) returned ~p, expected ~p",
                [C, Number, Need, Remaining, Result, Expected]))})
    end.
