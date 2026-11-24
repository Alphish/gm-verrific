/// @desc The test validating the inner test result against given validation conditions.
/// @arg {Struct.DogfoodResultValidator} validator      The validator used for the test.
function DogfoodTest(_validator) : VerrificTest() constructor {
    /// @ignore
    validator = _validator;
    
    /// @ignore
    static execute = function(_test) {
        validator.validate(_test);
    }
    
    /// @ignore
    static init = function(_run) {
        run = _run;
    }
    
    /// @ignore
    static cleanup = function() {
        // do nothing
    }
}
