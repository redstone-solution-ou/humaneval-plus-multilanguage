check(C, N, Expected) ->
    Result = solution:car_race_collision(N),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: car_race_collision(~p) returned ~p, expected ~p",
                              [C, N, Result, Expected]))})
    end.
