check(C, Arr, Expected) ->
    case solution:move_one_ball(Arr) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w",
                              [C, Result, Expected]))})
    end.
