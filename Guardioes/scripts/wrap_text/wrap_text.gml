function wrap_text(_text, _max_width) {
    var words = string_split(_text, " ");
    var final_lines = [];
    var current_line = "";

    for (var i = 0; i < array_length(words); i++) {

        var test_line = current_line == ""
            ? words[i]
            : current_line + " " + words[i];

        // test if line fits
        if (string_width(test_line) <= _max_width) {
            current_line = test_line;
        } else {
            array_push(final_lines, current_line);
            current_line = words[i];
        }
    }

    array_push(final_lines, current_line);
    return final_lines;
}