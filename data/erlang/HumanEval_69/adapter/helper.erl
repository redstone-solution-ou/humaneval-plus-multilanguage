check(C, Numbers, Expected) ->
    case solution:search(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: search(~w) returned ~p, expected ~p",
                [C, Numbers, Result, Expected]))})
    end.
