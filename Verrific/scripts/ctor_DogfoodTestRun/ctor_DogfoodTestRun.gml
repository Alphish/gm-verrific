/// @desc The test run wrapping an existing result to validate it.
/// @arg {Struct.VerrificTestRun} inner     The inner test run whose result is being validated.
function DogfoodTestRun(_inner) : VerrificTestRun(_inner.test_node, _inner.test_case) constructor {
    /// @desc The inner test run whose result is validated.
    /// @returns {Struct.VerrificTestRun}
    inner_run = _inner;
    
    /// @desc Creates and prepares the result validation test.
    static init = function() {
        if (is_undefined(test_case[$ "result_validator"]))
            throw "No result validation has been defined for this test case.";
        
        test = new DogfoodTest(test_case.result_validator);
        test.init(self);
    }
    
    /// @desc Performs the validation and returns the result.
    /// @returns {Bool}
    static process_step = function() {
        test.execute(test);
        is_completed = true;
        return true;
    }
}
