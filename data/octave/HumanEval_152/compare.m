function result = compare(game, guess)
%COMPARE How far off each guess was from the actual score.
%   I think we all remember that feeling when the result of some
%   long-awaited event is finally known. The feelings and thoughts you have
%   at that moment are definitely worth noting down and comparing.
%
%   Your task is to determine if a person correctly guessed the results of a
%   number of matches. RESULT = COMPARE(GAME, GUESS) takes two row vectors of
%   equal length, the scores GAME and the guesses GUESS, where each index
%   shows a match.
%
%   Return a row vector of the same length denoting how far off each guess
%   was. If they have guessed correctly, the value is 0, and if not, the
%   value is the absolute difference between the guess and the score. For
%   empty inputs (1-by-0), the result is empty (1-by-0).
%
%   Examples:
%
%       compare([1 2 3 4 5 1], [1 2 3 4 2 -2])   % returns [0 0 0 0 3 3]
%       compare([0 5 0 0 0 4], [4 1 1 0 0 -2])   % returns [4 4 1 0 0 6]

    result = abs(game - guess);
end
