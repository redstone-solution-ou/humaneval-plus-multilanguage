check(C, Strings, Substring, Expected) ->
    Result = solution:filter_by_substring(Strings, Substring),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p", [C, Result, Expected]))})
    end.
