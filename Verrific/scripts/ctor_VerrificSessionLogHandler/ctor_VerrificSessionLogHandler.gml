#export VerrificSessionLogHandler

/// @desc The session handler logging messages into its given logger.
function VerrificSessionLogHandler() : VerrificSessionHandler() constructor {
    /// @ignore
    indent = 0;
    
    /// @ignore
    loggers = [];
    
    /// @desc Links a logger so it receives the test log messages.
    /// @arg {Struct} logger            The logger to link.
    /// @returns {Struct.VerrificSessionLogHandler}
    static with_logger = function(_logger) {
        array_push(loggers, _logger);
        return self;
    }
    
    /// @desc Logs a message upon entering a test suite.
    /// @arg {Struct.VerrificTestNode} node     The test suite node being entered.
    static enter_suite = function(_node) {
        log_with("log_info", new VerrificLogMessage(indent, "suite_enter", _node.test_item.title));
        indent += 1;
    }
    
    /// @desc Logs a message upon finishing a test suite.
    /// @arg {Struct.VerrificTestNode} node     The test suite node being left.
    static leave_suite = function(_node) {
        indent -= 1;
        log_with("log_info", new VerrificLogMessage(indent, "suite_leave", _node.test_item.title));
    }
    
    /// @desc Enters the test case node without an additional log message.
    /// @arg {Struct.VerrificTestNode} node     The test case node.
    static enter_test = function(_node) {
        // do nothing
    }
    
    /// @desc Logs the completed test outcome, combined with additional details if applicable.
    /// @arg {Struct.VerrificTestRun} run       The completed test run.
    static receive_result = function(_run) {
        var _header = new VerrificLogMessage(indent, "test_finish", _run.test_case.title, _run.status);
        if (!is_undefined(_run.error))
            _header.with_error(_run.error);
        
        if (_run.status == VerrificStatus.Crashed)
            log_with("log_critical", _header);
        else if (_run.status == VerrificStatus.Failed)
            log_with("log_error", _header);
        else if (_run.status == VerrificStatus.Unverified)
            log_with("log_warning", _header);
        else if (_run.status == VerrificStatus.Passed)
            log_with("log_success", _header);
        
        indent += 1;
        for (var i = 0, _count = array_length(_run.failures); i < _count; i++) {
            log_with("log_error", new VerrificLogMessage(indent, "failure_details", _run.failures[i]));
        }
        
        if (!is_undefined(_run.error)) {
            var _message = is_struct(_run.error) && struct_exists(_run.error, "message") ? _run.error.message : string(_run.error);
            log_with("log_critical", new VerrificLogMessage(indent, "error_details", _message))
        }
        indent -= 1;
    }
    
    /// @desc Leaves the test case node without an additional log message.
    /// @arg {Struct.VerrificTestNode} node     The test case node.
    static leave_test = function(_node) {
        // do nothing
    }
    
    /// @ignore
    static log_with = function(_method, _message) {
        for (var i = 0, _count = array_length(loggers); i < _count; i++) {
            loggers[i][$ _method](_message);
        }
    } 
}
