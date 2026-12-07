#export VerrificLogMessage

/// @desc A struct containing the information reported during Verrific test processing.
/// @arg {Real} indent                          The indent amount of the message.
/// @arg {String} type                          The type of the message, determining the overall content.
/// @arg {String} title                         The title or other core descriptive text of the message.
/// @arg {Struct.VerrificStatus} [status]       The test status reported with the message, if any.
function VerrificLogMessage(_indent, _type, _title, _status = undefined) constructor {
    /// @desc The indent amount.
    /// @returns {Real}
    indent = _indent;
    
    /// @desc The message type.
    /// @returns {String}
    type = _type;
    
    /// @desc The title or other core description.
    /// @returns {String}
    title = _title;
    
    /// @desc The reported status, if any.
    /// @returns {Struct.VerrificStatus}
    status = _status;
    
    /// @desc The received error.
    /// @returns {Any}
    error = undefined;
    
    /// @desc The message content, without indent.
    /// @returns {String}
    content = get_content(type, title, status);
    
    /// @desc Links an error to the message to make after-test diagnostics possible.
    /// @arg {Any} error                        The error linked to the message.
    /// @returns {Struct.VerrificLogMessage}
    static with_error = function(_error) {
        error = _error;
        return self;
    }
    
    /// @ignore
    static get_indent_text = function(_indent) {
        return string_repeat("  ", _indent);
    }
    
    /// @ignore
    static get_content = function(_type, _title, _status) {
        static content_formats = {
            suite_enter: "{0}",
            suite_leave: "{0} finished",
            test_start: "{0} started",
            test_finish: "{1}: {0}",
            failure_details: "- {0}",
            error_details: "ERROR: {0}",
        };
        
        var _status_text = !is_undefined(_status) ? _status.title : "";
        var _format = content_formats[$ _type];
        return string(_format, _title, _status);
    }
    
    /// @ignore
    static toString = function() {
        var _indent_text = get_indent_text(indent);
        return _indent_text + content;
    }
}
