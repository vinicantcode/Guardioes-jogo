function wrap_lines(_text, _width) {
    var words = string_split(_text, " ");
    var lines = [];
    var current = "";

    for (var i = 0; i < array_length(words); i++) {
        var test = (current == "") ? words[i] : current + " " + words[i];

        // same test GM does internally
        if (string_width(test) > _width) {
            array_push(lines, current);
            current = words[i];
        } else {
            current = test;
        }
    }

    array_push(lines, current);
    return lines;
}
