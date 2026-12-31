-module(solution).
-export([strongest_extension/2]).

%% @doc You will be given the name of a class (a string) and a list of
%% extensions. The extensions are to be used to load additional classes to the
%% class. The strength of an extension is as follows: let Cap be the number of
%% uppercase letters in the extension's name, and let Sm be the number of
%% lowercase letters in the extension's name; the strength is given by the
%% difference Cap - Sm.
%%
%% Find the strongest extension and return a string in this format:
%% ClassName.StrongestExtensionName.
%%
%% If there are two or more extensions with the same strength, choose the one
%% that comes first in the list.
%%
%% For example, if you are given "Slices" as the class and the list of
%% extensions ["SErviNGSliCes", "Cheese", "StuFfed"], then you should return
%% "Slices.SErviNGSliCes", since "SErviNGSliCes" is the strongest extension
%% (its strength is -1).
%%
%% The list of extensions is not empty.
%%
%% Example:
%%
%% 1> solution:strongest_extension("my_class", ["AA", "Be", "CC"]).
%% "my_class.AA"
-spec strongest_extension(ClassName :: string(), Extensions :: [string()]) -> string().
strongest_extension(ClassName, Extensions) ->
    erlang:error(not_implemented).
