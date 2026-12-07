#export VerrificTest

/// @desc A test instance executing the test logic.
function VerrificTest() constructor {
    /// @desc Names the test subject used in test method descriptions.
    /// @returns {String}
    static test_subject = "Test subject";
    
    /// @desc The asserter checking test outputs.
    /// @returns {Struct.VerrificAsserter}
    asserter = VerrificAsserter.instance;
    
    /// @desc The test run managing the test.
    /// @returns {Struct.VerrificTestRun}
    run = undefined;
    
    /// @desc The algorithm according to which the test is executed.
    /// @arg {Struct.VerrificTestAlgorithm}
    algorithm = undefined;
    
    /// @desc Executes the test.
    /// @arg {Struct.VerrificTest} test     The test instance performing the execution logic.
    /// @returns {Any}
    static execute = function(_test) {
        throw VerrificException.test_no_algorithm(self);
    }
    
    /// @desc Applies the given algorithm to the test.
    /// @arg {Struct.VerrificTestAlgorithm} algorithm   The algorithm according to which the test is executed.
    /// @returns {Struct.VerrificTest}
    static with_algorithm = function(_algorithm) {
        algorithm = _algorithm;
        execute = _algorithm.prepare_execute(self);
        return self;
    }
    
    /// @desc Links the test to a test run and prepares it before execution.
    /// @arg {Struct.VerrificTestRun} run               The test run managing the test.
    static init = function(_run) {
        run = _run;
        
        if (is_undefined(algorithm))
            throw VerrificException.test_no_algorithm(self);
        
        algorithm.init_test(self);
    }
    
    /// @desc Frees resources used by the test.
    static cleanup = function() {
        if (is_undefined(algorithm))
            throw VerrificException.test_no_algorithm(self);
        
        algorithm.cleanup_test(self);
    }
    
    static toString = function() {
        if (is_undefined(run))
            return "<no run linked>";
        
        return run.test_case.title;
    }
    
    // ------------
    // Test methods
    // ------------
    
    static add_test_method = function(_mtd) {
        var _static = static_get(self);
        _static[$ "available_test_methods"] ??= [];
        array_push(_static.available_test_methods, _mtd);
        return _mtd;
    }
    
    static Fact = function(_callback = undefined) {
        var _fact = new VerrificFact(_callback);
        return add_test_method(_fact);
    }
    
    // ----------------
    // Basic assertions
    // ----------------
    
    #region
    
    /// @desc Confirms the given test run as verified. Useful when running the test without errors is itself being tested.
    /// @returns {Bool}
    assert_confirm = function() {
        return asserter.assert_confirm(run);
    }
    
    /// @desc Records a failure for the given test run. The failure may be given directly or as a generator method.
    /// @arg {Any,Function} failure         The failure to record or its generator function/method.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    assert_fail = function(_failure, _failargs = undefined) {
        return asserter.assert_fail(run, _failure, _failargs);
    }
    
    /// @desc Checks the given condition and passes the assertion if it's true, or records a failure otherwise.
    /// @arg {Bool} condition               The condition to check.
    /// @arg {Any,Function} [onfailure]     The failure to record when the condition isn't met, or its generator.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    assert_that = function(_condition, _onfailure, _failargs = undefined) {
        return asserter.assert_that(run, _condition, _onfailure, _failargs);
    }
    
    #endregion
    
    // ----------------
    // Value assertions
    // ----------------
    
    #region
    
    /// @desc Asserts that the given value is undefined.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_undefined = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_undefined(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is the NULL pointer, distinct from undefined.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_null = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_null(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value has a non-nullish value.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_defined = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_defined(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is false. It's compared to the false value directly.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_false = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_false(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is true. It's compared to the true value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_true = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_true(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is noone.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_noone = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_noone(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is numeric NaN (not a number).
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_nan = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_nan(run, _value, _onfailure, _failargs);
    }
    
    #endregion
    
    // ---------------
    // Type assertions
    // ---------------
    
    #region 
    
    /// @desc Asserts that the given value is of the correct type (as found by typeof).
    /// @arg {Any} value                    The value to check.
    /// @arg {Any} type                     The typeof to compare against.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_type = function(_value, _type, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_type(run, _value, _type, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is an instance of the given constructor.
    /// @arg {Any} value                    The value to check.
    /// @arg {Function} ctor                The constructor the value should be an instance of.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_constructor_instance = function(_value, _ctor, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_constructor_instance(run, _value, _ctor, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is an instance of the given object.
    /// @arg {Any} value                    The value to check.
    /// @arg {Function} object              The object the value should be an instance of.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_object_instance = function(_value, _object, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_object_instance(run, _value, _object, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is a boolean.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_bool = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_bool(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is a real number.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_real = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_real(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is numeric.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_numeric = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_numeric(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is a handle.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_handle = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_handle(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is a handle of the given type.
    /// @arg {Any} value                    The value to check.
    /// @arg {String} type                  The expected handle type.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_handle_of = function(_value, _type, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_handle_of(run, _value, _type, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is a string.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_string = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_string(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is an array.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_array = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_array(run, _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is a struct.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_struct = function(_value, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_is_struct(run, _value, _onfailure, _failargs);
    }
    
    #endregion
    
    // ----------------
    // Match assertions
    // ----------------
    
    #region
    
    /// @desc Asserts that a received value is equal to the expected value.
    /// @arg {Any} actual                   The received value to compare.
    /// @arg {Any} expected                 The expected value.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_equal = function(_actual, _expected, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_equal(run, _actual, _expected, _onfailure, _failargs);
    }
    
    /// @desc Asserts that a received value strictly equals the expected value, including its typeof.
    /// @arg {Any} actual                   The received value to compare.
    /// @arg {Any} expected                 The expected value.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_equal_strict = function(_actual, _expected, _onfailure = undefined, _failargs = undefined) {
        return asserter.assert_equal_strict(run, _actual, _expected, _onfailure, _failargs);
    }
    
    #endregion
}
