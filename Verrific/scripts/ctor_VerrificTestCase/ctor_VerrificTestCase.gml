#export VerrificTestCase

/// @desc A test case to potentially execute.
/// @arg {String} title     The title of the test case.
function VerrificTestCase(_title) : VerrificTestItem(_title) constructor {
    
    /// @desc Prepares a test run instance suitable to manage the test execution.
    /// @arg {Struct.VerrificTestNode} node     The test node to make the run for.
    /// @returns {Struct.VerrificTestRun}
    static create_test_run = function(_node) {
        throw VerrificException.not_implemented(self, nameof(create_test_run));
    }
    
    /// @desc Creates a test instance with a its test logic.
    /// @returns {Struct.VerrificTest}
    static create_test = function() {
        throw VerrificException.not_implemented(self, nameof(create_test));
    }
}
