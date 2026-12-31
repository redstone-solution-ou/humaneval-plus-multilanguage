check(C, Numbers, Expected) ->
    Result = solution:double_the_difference(Numbers),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~w, expected ~w",
                              [C, Result, Expected]))})
    end.
