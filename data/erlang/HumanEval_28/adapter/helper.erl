check(C, Strings, Expected) ->
    Result = solution:concatenate(Strings),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: concatenate(~tp) returned ~tp, expected ~tp",
                              [C, Strings, Result, Expected]))})
    end.
