/// @desc A test suite used for validating received test results.
/// @arg {String} title     The title of the test suite.
function DogfoodTestSuite(_title) : VerrificTestSuite(_title) constructor {
    
    /// @desc Creates and adds a new dogfooding test suite with the given title.
    /// @arg {String} title                     The title of the newly created suite.
    /// @arg {Function} [type]                  The constructor of the suite to create.
    /// @returns {Struct.DogfoodTestSuite}
    static create_suite = function(_title, _type = DogfoodTestSuite) {
        var _suite = new _type(_title);
        return add_item(_suite);
    }
    
    /// @desc Adds a new callback-based test case and returns its result validator to specify expectations on.
    /// @arg {String} title                     The title of the newly created test case.
    /// @arg {Function} callback                The callback to execute in the test.
    /// @returns {Struct.DogfoodResultValidator}
    static when_case_processed = function(_title, _callback) {
        var _case = create_case(_title, _callback);
        var _validator = new DogfoodResultValidator();
        _case.result_validator = _validator;
        return _validator;
    }
    
    /// @desc Creates and adds a new callback-based test case, to be processed without result validation.
    /// @arg {String} title                     The title of the newly created test case.
    /// @arg {Function} callback                The callback to execute in the test.
    /// @returns {Struct.VerrificTestCase}
    static create_direct_case = function(_title, _callback) {
        var _case = create_case(_title, _callback);
        _case.result_validator = undefined;
        return _case;
    }
}
