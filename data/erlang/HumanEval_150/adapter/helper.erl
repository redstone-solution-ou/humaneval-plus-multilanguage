check(C, N, X, Y, Expected) ->
    case solution:x_or_y(N, X, Y) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: x_or_y(~p, ~p, ~p) returned ~p, expected ~p",
                [C, N, X, Y, Result, Expected]))})
    end.
