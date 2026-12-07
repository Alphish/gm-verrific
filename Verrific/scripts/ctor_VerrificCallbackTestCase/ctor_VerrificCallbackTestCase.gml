#export VerrificCallbackTestCase

/// @desc A test case using a callback as the test execution logic.
/// @arg {String} title         The title of the test case.
/// @arg {Function} callback    The callback to execute in the test.
/// @arg {Any} [context]        The context the callback will be executed from; test instance by default.
function VerrificCallbackTestCase(_title, _callback, _context = undefined) : VerrificTestCase(_title) constructor {
    /// @ignore
    test_algorithm = new VerrificTestCallbackAlgorithm(_callback, _context);
    
    /// @ignore
    test_type = VerrificTest;
    
    /// @desc Links the test type to construct the test instance with.
    /// @arg {Function} type                    The test type constructor.
    /// @returns {Struct.VerrificCallbackTestCase}
    static with_test_type = function(_type) {
        test_type = _type;
        return self;
    }
    
    /// @desc Prepares a test run instance suitable to manage the test execution.
    /// @arg {Struct.VerrificTestNode} node     The test node to make the run for.
    /// @returns {Struct.VerrificTestRun}
    static create_test_run = function(_node) {
        return new VerrificTestInstantRun(_node, self);
    }
    
    /// @desc Creates a test instance with the callback as its test logic.
    /// @returns {Struct.VerrificTest}
    static create_test = function() {
        var _test = new test_type();
        return _test.with_algorithm(test_algorithm);
    }
}
