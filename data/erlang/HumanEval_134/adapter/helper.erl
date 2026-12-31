check(C, Txt, Expected) ->
    case solution:check_if_last_char_is_a_letter(Txt) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.
