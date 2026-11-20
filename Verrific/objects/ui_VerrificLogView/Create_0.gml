messages = [];
messages_count = 0;
messages_height = 0;
scroll_offset = 0;

log_message = function(_message, _color) {
    _message.color = _color;
    array_push(messages, _message);
    messages_count += 1;
    messages_height += line_height;
    scroll_offset = max(0, messages_height - sprite_height);
}

log_trace = function(_message) {
    log_message(_message, trace_color);
}

log_debug = function(_message) {
    log_message(_message, debug_color);
}

log_info = function(_message) {
    log_message(_message, info_color);
}

log_success = function(_message) {
    log_message(_message, success_color);
}

log_warning = function(_message) {
    log_message(_message, warning_color);
}

log_error = function(_message) {
    log_message(_message, error_color);
}

log_critical = function(_message) {
    log_message(_message, critical_color);
}

scroll_by = function(_amount) {
    scroll_offset = clamp(scroll_offset + _amount, 0, messages_height - sprite_height);
}
