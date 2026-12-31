check(C, Word, Expected) ->
    Result = solution:get_closest_vowel(Word),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~0tp, expected ~0tp",
                              [C, Result, Expected]))})
    end.
