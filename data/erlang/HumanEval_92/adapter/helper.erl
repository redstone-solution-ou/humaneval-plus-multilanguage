check(C, X, Y, Z, Expected) ->
    case solution:any_int(X, Y, Z) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: any_int(~p, ~p, ~p) returned ~p, expected ~p",
                [C, X, Y, Z, Result, Expected]))})
    end.
