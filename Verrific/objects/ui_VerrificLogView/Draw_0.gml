var _original_scissor = gpu_get_scissor();
gpu_set_scissor(x, y, sprite_width, sprite_height);

draw_set_alpha(1);
draw_set_color(panel_color);
draw_rectangle(x, y, x + sprite_width, y + sprite_height, false);

draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_font(font);

var _line_from = floor(scroll_offset / line_height);
var _line_to = min(messages_count, ceil((scroll_offset + sprite_height) / line_height));
for (var i = _line_from; i < _line_to; i++) {
    var _xx = x;
    var _yy = y + line_height * i - scroll_offset;
    draw_set_color(i % 2 == 0 ? even_color : odd_color);
    draw_rectangle(_xx, _yy, _xx + sprite_width, _yy + line_height, false);
    
    var _message = messages[i];
    draw_set_color(_message.color);
    
    var _text = _message.content;
    _xx += 4;
    _yy += line_height div 2;
    if (is_real(indent_unit))
        _xx += indent_unit * _message.indent;
    else
        _text = string_repeat(indent_unit, _message.indent) + _text;
    
    draw_text(_xx, _yy, _text);
}

gpu_set_scissor(_original_scissor);
