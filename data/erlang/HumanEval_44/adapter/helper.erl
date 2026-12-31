check(C, X, Base, Expected) ->
    case solution:change_base(X, Base) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: change_base(~p, ~p) returned ~p, expected ~p",
                [C, X, Base, Result, Expected]))})
    end.
