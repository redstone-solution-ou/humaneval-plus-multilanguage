check(C, ParenString, Expected) ->
    case solution:separate_paren_groups(ParenString) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~p, expected ~p", [C, Result, Expected]))})
    end.
