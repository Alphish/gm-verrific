/// @desc The utility providing common assertion methods.
function VerrificAsserter() constructor {
    // -------
    // Helpers
    // -------
    
    /// @desc Marks the run as verified, and returns the condition result. Can be idiomatically used in "verify_that(...) or record_failure(...)" expressions.
    /// @arg {Struct.VerrificTestRun} run   The run to mark as verified.
    /// @arg {Bool} condition               The condition to check.
    /// @returns {Bool}
    static verify_that = function(_run, _condition) {
        _run.mark_verified();
        return _condition;
    }
    
    /// @desc Records a failure for the given test run. The failure may be given directly or as a generator method.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {Any,Function} failure         The failure to record or its generator function/method.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static record_failure = function(_run, _onfailure, _failargs = undefined) {
        var _failure;
        if (!is_undefined(_failargs))
            _failure = is_method(_onfailure) ? method_call(_onfailure, _failargs) : string_ext(_onfailure, _failargs);
        else
            _failure = is_method(_onfailure) ? _onfailure() : string(_onfailure);
        
        _run.record_failure(_failure);
        return false;
    }
    
    /// @desc Records a value failure for the given test run, where the actual value doesn't meet the expected conditions.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {String} expected              The description of what the value was supposed to be.
    /// @arg {Any} actual                   The actual value received.
    /// @arg {Any,Function} [failure]       The failure to record, if not default.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if not default.
    /// @returns {Bool}
    static record_value_failure = function(_run, _expected, _actual, _onfailure = undefined, _failargs = undefined) {
        _onfailure ??= $"Expected the value to be {_expected}, but got {"{1}"} {"{0}"} instead.";
        _failargs ??= [_actual, typeof(_actual)];
        return record_failure(_run, _onfailure, _failargs);
    }
    
    /// @desc Records an equality failure for the given test run, where the actual value doesn't equal the expected value.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {String} expected              The expected value.
    /// @arg {Any} actual                   The actual value received.
    /// @arg {Any,Function} [failure]       The failure to record, if not default.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if not default.
    /// @returns {Bool}
    static record_equality_failure = function(_run, _expected, _actual, _onfailure = undefined, _failargs = undefined) {
        _onfailure ??= $"Expected the value to be {0}, but got {1} instead.";
        _failargs ??= [_expected, _actual];
        return record_failure(_run, _onfailure, _failargs);
    }
    
    // ----------------
    // Basic assertions
    // ----------------
    
    #region
    
    /// @desc Confirms the given test run as verified. Useful when running the test without errors is itself being tested.
    /// @arg {Struct.VerrificTestRun} run       The run to confirm as verified.
    /// @returns {Bool}
    static assert_confirm = function(_run) {
        _run.mark_verified();
        return true;
    }
    
    /// @desc Fails the given test run with the given failure. The failure may be given directly or as a generator method.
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
        if (verify_that(_run, _condition))
            return true;
        
        _onfailure ??= "Expected the assertion condition to be true, but it wasn't.";
        return record_failure(_run, _onfailure, _failargs);
    }
    
    #endregion
    
    // ------------
    // Value checks
    // ------------
    
    #region
    
    /// @desc Asserts that the given value is undefined.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_undefined = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_undefined(_value)) or record_value_failure(_run, "undefined", _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is the NULL pointer, distinct from undefined.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_null = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == pointer_null) or record_value_failure(_run, "NULL pointer", _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value has a non-nullish value.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_defined = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, !is_undefined(_value ?? undefined)) or record_value_failure(_run, "non-nullish", _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is false. It's compared to the false value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_false = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == false) or record_value_failure(_run, "false", _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is true. It's compared to the true value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_true = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == true) or record_value_failure(_run, "true", _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is noone.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_noone = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == noone) or record_value_failure(_run, "noone", _value, _onfailure, _failargs);
    }
    
    /// @desc Asserts that the given value is numeric NaN (not a number).
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_is_nan = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_numeric(_value) && is_nan(_value)) or record_value_failure(_run, "NaN (not a number)", _value, _onfailure, _failargs);
    }
    
    #endregion
    
    // ------------
    // Match checks
    // ------------
    
    #region
    
    /// @desc Asserts that a received value is equal to the expected value.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} actual                   The received value to compare.
    /// @arg {Any} expected                 The expected value.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    static assert_equal = function(_run, _actual, _expected, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _actual == _expected) or record_equality_failure(_run, _expected, _actual, _onfailure, _failargs);
    }
    
    #endregion
}

VerrificAsserter.instance = new VerrificAsserter();
