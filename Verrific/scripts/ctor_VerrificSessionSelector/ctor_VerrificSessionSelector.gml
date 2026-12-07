#export VerrificSessionSelector

/// @desc A base constructor for selecting tests to be run in the given session.
function VerrificSessionSelector() constructor {
    /// @desc Indicates whether the list of test nodes to process has been produced.
    /// @returns {Bool}
    is_completed = false;
    
    /// @desc The list of test nodes to process; is undefined before the selector finishes.
    /// @returns {Array<Struct.VerrificTestNode>}
    result = undefined;
    
    /// @desc The error interrupting the selection process, if any.
    /// @returns {Any}
    error = undefined;
    
    /// @desc Sets up the test selection process if needed.
    static init = function() {
        // do nothing
    }
    
    /// @desc Processes the next step of the test selection. Returns true once no more selection is needed.
    /// @return {Bool}
    static process_step = function() {
        throw VerrificException.not_implemented(self, nameof(process_step));
    }
    
    /// @desc Frees the resources used in test selection process, if any.
    static cleanup = function() {
        // do nothing
    }
}
