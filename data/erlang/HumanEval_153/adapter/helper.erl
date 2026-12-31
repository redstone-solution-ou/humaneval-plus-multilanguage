check(C, ClassName, Extensions, Expected) ->
    Result = solution:strongest_extension(ClassName, Extensions),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: strongest_extension(~tp, ~tp) returned ~tp, expected ~tp",
                [C, ClassName, Extensions, Result, Expected]))})
    end.
