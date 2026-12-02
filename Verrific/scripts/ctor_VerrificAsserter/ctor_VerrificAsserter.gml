function VerrificAsserter() constructor {
    // ----------------
    // Basic assertions
    // ----------------
    
    /// @desc Confirms the given test run as verified. Useful when running the test without errors is itself being tested.
    /// @arg {Struct.VerrificTestRun} run       The run to confirm as verified.
    /// @returns {Bool}
    static assert_confirm = function(_run) {
        _run.mark_verified();
        return true;
    }
    
    /// @ignore
    static record_failure = function(_run, _onfailure, _failargs = undefined) {
        var _failure;
        if (!is_undefined(_failargs))
            _failure = is_method(_onfailure) ? method_call(_onfailure, _failargs) : string_ext(_onfailure, _failargs);
        else
            _failure = is_method(_onfailure) ? _onfailure() : string(_onfailure);
        
        _run.record_failure(_failure);
        return false;
    }
    
    /// @desc Records a failure for the given test run. The failure may be given directly or as a generator method.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {Any,Function} failure         The failure to record or its generator function/method.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_fail = function(_run, _failure, _failargs = undefined) {
        _run.mark_verified();
        return record_failure(_run, _failure, _failargs);
    }
    
    /// @desc Checks the given condition and passes the assertion if it's true, or records a failure otherwise.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Bool} condition               The condition to check.
    /// @arg {Any,Function} [onfailure]     The failure to record when the condition isn't met, or its generator function/method.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_that = function(_run, _condition, _onfailure = undefined, _failargs = undefined) {
        _run.mark_verified();
        _onfailure ??= "Expected the assertion condition to be true, but it wasn't.";
        return _condition ? true : record_failure(_run, _onfailure, _failargs);
    }
    
    // ------------
    // Value checks
    // ------------
    
    /// @desc Asserts that the given value is undefined.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_undefined = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return assert_that(_run, is_undefined(_value), _onfailure ?? "Expected the value to be undefined, but got {0} {1} instead.", _failargs ?? [typeof(_value), _value]);
    }
    
    /// @desc Asserts that the given value has a non-nullish value.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_defined = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return assert_that(_run, !is_undefined(_value ?? undefined), _onfailure ?? "Expected the value to be non-nullish, but got {0} instead.", _failargs ?? [_value]);
    }
    
    /// @desc Asserts that the given value is false. It's compared to the false value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_false = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return assert_that(_run, _value == false, _onfailure ?? "Expected the value to equal false, but got {0} instead.", _failargs ?? [_value]);
    }
    
    /// @desc Asserts that the given value is true. It's compared to the true value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_true = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return assert_that(_run, _value == true, _onfailure ?? "Expected the value to equal true, but got {0} instead.", _failargs ?? [_value]);
    }
    
    // ------------
    // Match checks
    // ------------
    
    /// @desc Asserts that a received value is equal to the expected value.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} actual                   The received value to compare.
    /// @arg {Any} expected                 The expected value.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_equal = function(_run, _actual, _expected, _onfailure = undefined, _failargs = undefined) {
        return assert_that(_run, _actual == _expected, _onfailure ?? "Expected the value to be {1}, but got {0} instead.", _failargs ?? [_actual, _expected]);
    }
}

VerrificAsserter.instance = new VerrificAsserter();
