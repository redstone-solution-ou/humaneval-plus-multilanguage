check(C, Brackets, Expected) ->
    Result = solution:correct_bracketing(Brackets),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: correct_bracketing(~p) returned ~p, expected ~p",
                [C, Brackets, Result, Expected]))})
    end.
