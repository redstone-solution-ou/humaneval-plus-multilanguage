check(C, Game, Guess, Expected) ->
    Result = solution:compare(Game, Guess),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: compare(~w, ~w) returned ~w, expected ~w",
                [C, Game, Guess, Result, Expected]))})
    end.
