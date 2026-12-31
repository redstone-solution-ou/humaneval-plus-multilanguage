check(C, ParenString, Expected) ->
    case solution:parse_nested_parens(ParenString) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: parse_nested_parens(~p) returned ~w, expected ~w",
                [C, ParenString, Result, Expected]))})
    end.
