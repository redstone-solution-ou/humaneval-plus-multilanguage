check(C, Numbers, Expected) ->
    case solution:is_sorted(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_sorted(~w) returned ~p, expected ~p",
                [C, Numbers, Result, Expected]))})
    end.
