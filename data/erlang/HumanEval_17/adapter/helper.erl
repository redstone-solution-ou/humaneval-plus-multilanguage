check(C, MusicString, Expected) ->
    Result = solution:parse_music(MusicString),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w", [C, Result, Expected]))})
    end.
