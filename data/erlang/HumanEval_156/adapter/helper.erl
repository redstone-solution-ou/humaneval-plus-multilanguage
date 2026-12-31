check(C, Number, Expected) ->
    case solution:int_to_mini_roman(Number) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: int_to_mini_roman(~p) returned ~0tp, expected ~0tp",
                [C, Number, Result, Expected]))})
    end.
