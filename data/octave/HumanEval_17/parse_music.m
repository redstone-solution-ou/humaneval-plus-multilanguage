function beats = parse_music(music_string)
%PARSE_MUSIC Parse musical notes written in a special ASCII format.
%   BEATS = PARSE_MUSIC(MUSIC_STRING) takes a char row vector of notes
%   separated by spaces, and returns a row vector of doubles with the number
%   of beats that each note lasts. When there are no notes, BEATS is
%   zeros(1, 0).
%
%   Here is a legend:
%     'o'  - whole note, lasts four beats
%     'o|' - half note, lasts two beats
%     '.|' - quarter note, lasts one beat
%
%   Example:
%     parse_music('o o| .| o| o| .| .| .| .| o o')
%     % returns [4 2 1 2 2 1 1 1 1 4 4]

    notes = regexp(music_string, '[^ ]+', 'match');
    beats = zeros(1, numel(notes));
    for k = 1:numel(notes)
        switch notes{k}
            case 'o'
                beats(k) = 4;
            case 'o|'
                beats(k) = 2;
            case '.|'
                beats(k) = 1;
            otherwise
                error('parse_music:invalidNote', 'invalid note: %s', notes{k});
        end
    end
end
