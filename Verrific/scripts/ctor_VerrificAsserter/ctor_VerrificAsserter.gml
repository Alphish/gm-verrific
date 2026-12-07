#export VerrificAsserter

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
    
    /// @desc Creates a failure entity, using the given failure, arguments, the actual value and the expected value.
    /// @arg {Any,Function} failsrc         The failure message or its generator function/method.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Any}
    static make_failure = function(_failsrc, _failargs = undefined, _actual = undefined, _expected = undefined) {
        if (is_method(_failargs))
            _failargs = _failargs(_actual, _expected);
        
        if (!is_undefined(_failargs))
            return is_method(_failsrc) ? method_call(_failsrc, _failargs) : string_ext(_failsrc, _failargs);
        else
            return is_method(_failsrc) ? _failsrc() : string(_failsrc);
    }
    
    /// @desc Records a failure for the given test run. The failure may be given directly or as a generator method.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {Any,Function} failsrc         The failure message or its generator function/method.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @arg {Any} [actual]                 The actual value for which the failure occurred, if applicable.
    /// @arg {Any} [expected]               The expected value for which the failure occurred, if applicable.
    /// @returns {Bool}
    static record_failure = function(_run, _failsrc, _failargs = undefined, _actual = undefined, _expected = undefined) {
        var _failure = make_failure(_failsrc, _failargs, _actual, _expected);
        _run.record_failure(_failure);
        return false;
    }
    
    /// @desc Records a value failure for the given test run, where the actual value doesn't meet the expected conditions.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {Any,Function} failure         The failure message, if not default.
    /// @arg {Any} failargs                 Arguments to generate the failure with, if not default.
    /// @arg {String} expected              The description of what the value was supposed to be.
    /// @arg {Any} actual                   The actual value received.
    /// @returns {Bool}
    static record_value_failure = function(_run, _onfailure, _failargs, _actual, _expected) {
        return record_failure(_run, _onfailure ?? "Expected the value to be {2}, but got {1} {0} instead.", _failargs ?? typed_value_pair, _actual, _expected);
    }
    
    /// @desc Records an equality failure for the given test run, where the actual value doesn't equal the expected value.
    /// @arg {Struct.VerrificTestRun} run   The run to record the failure of.
    /// @arg {Any,Function} failure         The failure message, if not default.
    /// @arg {Any} failargs                 Arguments to generate the failure with, if not default.
    /// @arg {String} expected              The description of what the value was supposed to be.
    /// @arg {Any} actual                   The actual value received.
    /// @returns {Bool}
    static record_equality_failure = function(_run, _onfailure, _failargs, _actual, _expected) {
        return record_failure(_run, _onfailure ?? "Expected the value to be {1}, but got {0} instead.", _failargs ?? plain_value_pair, _actual, _expected);
    }
    
    // -------------------
    // Failargs generators
    // -------------------
    
    /// @desc Provides two failure arguments: the actual value and the expected value.
    /// @arg {Any} actual                   The actual value.
    /// @arg {Any} expected                 The expected value.
    /// @returns {Array}
    static plain_value_pair = function(_actual, _expected) {
        return [_actual, _expected];
    }
    
    /// @desc Provides four failure arguments: the actual value and its typeof, the expected value and its typeof.
    /// @arg {Any} actual                   The actual value.
    /// @arg {Any} expected                 The expected value.
    /// @returns {Array}
    static typed_value_pair = function(_actual, _expected) {
        return [_actual, typeof(_actual), _expected, typeof(_expected)];
    }
    
    /// @desc Provides four failure arguments: the actual value and its instanceof/object/typeof, the expected value and its instanceof/object/typeof.
    /// @arg {Any} actual                   The actual value.
    /// @arg {Any} expected                 The expected value.
    /// @returns {Array}
    static instanced_value_pair = function(_actual, _expected) {
        static instanced_typeof = function(_value) {
            if (is_handle(_value) && instance_exists(_value))
                return $"{object_get_name(_value.object_index)} instance";
            else if (is_struct(_value) && instanceof(_value) != "struct")
                return $"{instanceof(_value)} struct";
            else
                return typeof(_value);
        }
        
        return [_actual, instanced_typeof(_actual), _expected, instanced_typeof(_expected)];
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
        return verify_that(_run, _condition) or record_failure(_run, _onfailure ?? "Expected the assertion condition to be true, but it wasn't.", _failargs);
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
    /// @returns {Bool}
    static assert_is_undefined = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_undefined(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "undefined");
    }
    
    /// @desc Asserts that the given value is the NULL pointer, distinct from undefined.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_null = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == pointer_null) or record_value_failure(_run, _onfailure, _failargs, _value, "NULL pointer");
    }
    
    /// @desc Asserts that the given value has a non-nullish value.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_defined = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, !is_undefined(_value ?? undefined)) or record_value_failure(_run, _onfailure, _failargs, _value, "non-nullish");
    }
    
    /// @desc Asserts that the given value is false. It's compared to the false value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_false = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == false) or record_value_failure(_run, _onfailure, _failargs, _value, "false");
    }
    
    /// @desc Asserts that the given value is true. It's compared to the true value directly.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_true = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == true) or record_value_failure(_run, _onfailure, _failargs, _value, "true");
    }
    
    /// @desc Asserts that the given value is noone.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_noone = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _value == noone) or record_value_failure(_run, _onfailure, _failargs, _value, "noone");
    }
    
    /// @desc Asserts that the given value is numeric NaN (not a number).
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_nan = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_numeric(_value) && is_nan(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "NaN (not a number)");
    }
    
    #endregion
    
    // -----------
    // Type checks
    // -----------
    
    #region 
    
    /// @desc Asserts that the given value is of the correct type (as found by typeof).
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any} type                     The typeof to compare against.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_type = function(_run, _value, _type, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, typeof(_value) == _type) or record_value_failure(_run, _onfailure, _failargs, _value, _type);
    }
    
    /// @desc Asserts that the given value is an instance of the given constructor.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Function} ctor                The constructor the value should be an instance of.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_constructor_instance = function(_run, _value, _ctor, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_instanceof(_value, _ctor)) or record_value_failure(_run, _onfailure, _failargs ?? instanced_value_pair, _value, script_get_name(_ctor));
    }
    
    /// @desc Asserts that the given value is an instance of the given object.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Function} object              The object the value should be an instance of.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_object_instance = function(_run, _value, _object, _onfailure = undefined, _failargs = undefined) {
        var _check = is_handle(_value) && instance_exists(_value) && (_value.object_index == _object || object_is_ancestor(_value.object_index, _object));
        return verify_that(_run, _check) or record_value_failure(_run, _onfailure, _failargs ?? instanced_value_pair, _value, object_get_name(_object));
    }
    
    /// @desc Asserts that the given value is a boolean.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_bool = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_bool(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "a boolean");
    }
    
    /// @desc Asserts that the given value is a real number.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_real = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_real(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "a real number");
    }
    
    /// @desc Asserts that the given value is numeric.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_numeric = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_numeric(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "numeric");
    }
    
    /// @desc Asserts that the given value is a handle.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_handle = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_handle(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "a handle");
    }
    
    /// @desc Asserts that the given value is a handle of the given type.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {String} type                  The expected handle type.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_handle_of = function(_run, _value, _type, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_handle(_value) && string_starts_with(string(_value), $"ref {_type} "))
            or record_value_failure(_run, _onfailure, _failargs, _value, $"a {_type} handle");
    }
    
    /// @desc Asserts that the given value is a string.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_string = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_string(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "a string");
    }
    
    /// @desc Asserts that the given value is an array.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_array = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_array(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "an array");
    }
    
    /// @desc Asserts that the given value is a struct.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} value                    The value to check.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_is_struct = function(_run, _value, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, is_struct(_value)) or record_value_failure(_run, _onfailure, _failargs, _value, "a struct");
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
    /// @returns {Bool}
    static assert_equal = function(_run, _actual, _expected, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _actual == _expected) or record_equality_failure(_run, _onfailure, _failargs, _actual, _expected);
    }
    
    /// @desc Asserts that a received value strictly equals the expected value, including its typeof.
    /// @arg {Struct.VerrificTestRun} run   The run to perform the assertion on.
    /// @arg {Any} actual                   The received value to compare.
    /// @arg {Any} expected                 The expected value.
    /// @arg {Any,Function} [onfailure]     The failure/generator to use when the assertion fails.
    /// @arg {Any} [failargs]               Arguments to generate the failure with, if any.
    /// @returns {Bool}
    static assert_equal_strict = function(_run, _actual, _expected, _onfailure = undefined, _failargs = undefined) {
        return verify_that(_run, _actual == _expected && typeof(_actual) == typeof(_expected))
            or record_failure(_run, _onfailure ?? "Expected the value to be {3} {2}, but got {1} {0} instead.", _failargs ?? typed_value_pair, _actual, _expected);
    }
    
    #endregion
}

VerrificAsserter.instance = new VerrificAsserter();
