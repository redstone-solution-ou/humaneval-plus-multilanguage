check(C, Value, Expected) ->
    case solution:closest_integer(Value) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: closest_integer(~p) returned ~p, expected ~p",
                [C, Value, Result, Expected]))})
    end.
