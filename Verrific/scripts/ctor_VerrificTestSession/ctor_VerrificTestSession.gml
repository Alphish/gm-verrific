#export VerrificTestSession

/// @desc The test session for processing all or some of tests.
function VerrificTestSession() constructor {
    /// @ignore
    selector = undefined;
    
    /// @ignore
    handler = undefined;
    
    /// @ignore
    processor = undefined;
    
    /// @desc Indicates whether the session is set-up and ready for processing.
    /// @returns {Bool}
    is_ready = false;
    
    /// @desc Indicates whether the session processing has finished.
    /// @returns {Bool}
    is_finished = false;
    
    /// @desc Selects all tests in a given test tree for processing.
    /// @returns {Struct.VerrificTestSession}
    static for_tree = function(_tree) {
        selector = new VerrificSessionTreeSelector(_tree);
        return self;
    }
    
    /// @desc Links a logger for handling the test session progress and results.
    /// @returns {Struct.VerrificTestSession}
    static using_logger = function(_logger) {
        handler ??= new VerrificSessionLogHandler();
        handler.with_logger(_logger);
        return self;
    }
    
    /// @desc Prepares a simple processor to process all tests in the session, one after another.
    /// @returns {Struct.VerrificTestSession}
    static with_simple_processor = function() {
        processor = new VerrificSessionSimpleProcessor(self);
        return self;
    }
    
    /// @desc Prepares a custom processor instance to process the session tests.
    /// @returns {Struct.VerrificTestSession}
    static with_processor_instance = function(_processor) {
        processor = _processor;
        return self;
    }
    
    /// @desc Marks the test session as ready. Throws an exception if either component has not been set up.
    /// @returns {Struct.VerrificTestSession}
    static ready = function() {
        if (is_undefined(selector))
            throw VerrificException.session_incomplete(nameof(selector));
        
        if (is_undefined(handler))
            throw VerrificException.session_incomplete(nameof(handler));
        
        if (is_undefined(processor))
            throw VerrificException.session_incomplete(nameof(processor));
        
        processor.init();
        is_ready = true;
        return self;
    }
    
    /// @desc Processes a single test session step. Returns whether the session has finished.
    /// @returns {Bool}
    static run_step = function() {
        if (!is_ready)
            throw VerrificException.session_not_ready();
        
        return processor.run_step();
    }
    
    /// @desc Processes the test session until the given time. Returns whether the session has finished.
    /// @arg {Real} limit           The time limit for the session processing.
    /// @returns {Bool}
    static run_until = function(_limit) {
        if (!is_ready)
            throw VerrificException.session_not_ready();
        
        return processor.run_until(_limit);
    }
}
