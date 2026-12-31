check(C, Sentence, Expected) ->
    Result = solution:words_in_sentence(Sentence),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: words_in_sentence(~tp) returned ~tp, expected ~tp",
                [C, Sentence, Result, Expected]))})
    end.
