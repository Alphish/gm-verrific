#export VerrificSessionHandler

/// @desc A base for receiving and handling test progress.
function VerrificSessionHandler() constructor {
    /// @desc Handles entering a test suite node.
    /// @arg {Struct.VerrificTestNode} node     The test suite node being entered.
    static enter_suite = function(_node) {
        throw VerrificException.not_implemented(self, nameof(enter_suite));
    }
    
    /// @desc Handles leaving a test suite node, after processing all its inner tests and suites.
    /// @arg {Struct.VerrificTestNode} node     The test suite node being left.
    static leave_suite = function(_node) {
        throw VerrificException.not_implemented(self, nameof(leave_suite));
    }
    
    /// @desc Handles entering a test case node.
    /// @arg {Struct.VerrificTestNode} node     The test case node being entered.
    static enter_test = function(_node) {
        throw VerrificException.not_implemented(self, nameof(enter_test));
    }
    
    /// @desc Handles a test result after its test run has finished.
    /// @arg {Struct.VerrificTestRun} run       The completed test run.
    static receive_result = function(_run) {
        throw VerrificException.not_implemented(self, nameof(receive_result));
    }
    
    /// @desc Handles leaving a test case node, regardless of its outcome.
    /// @arg {Struct.VerrificTestNode} node     The test case node being left.
    static leave_test = function(_node) {
        throw VerrificException.not_implemented(self, nameof(leave_test));
    }
}
