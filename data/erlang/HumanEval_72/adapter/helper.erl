check(C, Q, W, Expected) ->
    case solution:will_it_fly(Q, W) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: will_it_fly(~w, ~w) returned ~p, expected ~p",
                [C, Q, W, Result, Expected]))})
    end.
