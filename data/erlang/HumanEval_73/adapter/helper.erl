check(C, Arr, Expected) ->
    case solution:smallest_change(Arr) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: smallest_change(~w) returned ~p, expected ~p",
                [C, Arr, Result, Expected]))})
    end.
