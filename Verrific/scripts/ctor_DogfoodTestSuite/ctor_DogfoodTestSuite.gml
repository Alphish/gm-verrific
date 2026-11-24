/// @desc A test suite used for validating received test results.
/// @arg {String} title     The title of the test suite.
function DogfoodTestSuite(_title) : VerrificTestSuite(_title) constructor {
    
    /// @desc Creates and adds a new dogfooding test suite with the given title.
    /// @arg {String} title                     The title of the newly created suite.
    /// @returns {Struct.DogfoodTestSuite}
    static add_suite = function(_title) {
        var _suite = new DogfoodTestSuite(_title);
        return add_item(_suite);
    }
    
    /// @desc Adds a new callback-based test case and returns its result validator to specify expectations on.
    /// @arg {String} title                     The title of the newly created test case.
    /// @arg {Function} callback                The callback to execute in the test.
    /// @returns {Struct.DogfoodResultValidator}
    static when_case_processed = function(_title, _callback) {
        var _case = add_case(_title, _callback);
        var _validator = new DogfoodResultValidator();
        _case.result_validator = _validator;
        return _validator;
    }
}
