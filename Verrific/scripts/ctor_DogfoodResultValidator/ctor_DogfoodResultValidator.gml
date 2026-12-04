/// @desc A validator checkikng the test results against expectations.
function DogfoodResultValidator() constructor {
    /// @desc The expected resulting test status.
    /// @returns {Struct.VerrificTestStatus}
    expected_status = undefined;
    
    /// @desc The list of expected failures.
    /// @returns {Array}
    expected_failures = undefined;
    
    /// @desc The list of funcs checking the failures
    /// @returns {Array}
    expected_failure_funcs = undefined;
    
    /// @desc The expected error entity to be thrown.
    /// @returns {Any}
    expected_error = undefined;
    
    /// @desc The expected error message, as extracted from the "message" struct property.
    /// @returns {String}
    expected_error_message = undefined;
    
    // -----
    // Setup
    // -----
    
    /// @desc Sets the expected test status to the given value.
    /// @arg {Struct.VerrificTestStatus} status     The expected resulting test status.
    /// @returns {Struct.DogfoodResultValidator}
    static then_expect_status = function(_status) {
        expected_status = _status;
        return self;
    }
    
    /// @desc Expects no failures to happen during the test.
    /// @returns {Struct.DogfoodResultValidator}
    static then_expect_no_failure = function() {
        if (!is_undefined(expected_failures))
            throw $"then_expect_no_failure should not be chained on top of existing failures."
        
        expected_failures = [];
        no_failures_expected = true;
        return self;
    }
    
    /// @desc Adds a failure to the list of expected failures.
    /// @arg {Any} failure                          The expected failure to be added.
    /// @arg {Function} [func]                      The function to validate the failure with.
    /// @returns {Struct.DogfoodResultValidator}
    static then_expect_failure = function(_failure, _func = undefined) {
        if (!is_undefined(expected_failures) && array_length(expected_failures) == 0)
            throw $"then_expect_failure should not be chained on top of then_expect_no_failure call."
        
        expected_failures ??= [];
        expected_failure_funcs ??= [];
        array_push(expected_failures, _failure);
        array_push(expected_failure_funcs, _func);
        return self;
    }
    
    /// @desc Sets the expected error entity to the given value.
    /// @arg {Any} error                            The expected error entity.
    /// @returns {Struct.DogfoodResultValidator}
    static then_expect_error = function(_error) {
        expected_error = _error;
        return self;
    }
    
    /// @desc Sets the expected error message to the given value.
    /// @arg {String} message                       The expected error message.
    /// @returns {Struct.DogfoodResultValidator}
    static then_expect_error_message = function(_message) {
        expected_error_message = _message;
        return self;
    }
    
    // ----------
    // Validation
    // ----------
    
    /// @desc Validates the received inner test result against the expected values.
    /// @arg {Struct.DogfoodTest} test      The test instance performing the assertions.
    static validate = function(_test) {
        var _run = _test.run.inner_run;
        var _matchargs = [undefined, undefined];
        
        if (!is_undefined(expected_status))
            _test.assert_equal(_run.status, expected_status, "Expected the status to be {0}, but got {1} instead.");
        
        if (!is_undefined(expected_failures)) {
            var _actual_failures = _run.failures ?? [];
            var _match_count = min(array_length(expected_failures), array_length(_actual_failures));
            
            for (var i = 0; i < _match_count; i++) {
                var _actual = _actual_failures[i];
                var _expected = expected_failures[i];
                var _matchfunc = expected_failure_funcs[i];
                if (is_undefined(_matchfunc)) {
                    _test.assert_equal(_actual_failures[i], _expected, $"Expected the failure #{i} to be '{"{0}"}', but got '{"{1}"}' instead.");
                } else {
                    _matchargs[0] = _expected;
                    _matchargs[1] = _actual_failures[i];
                    _test.assert_that(
                        _matchfunc(_actual_failures[i], _expected),
                        $"Expected the failure #{i} to match '{"{0}"}', but got '{"{1}"}' instead.",
                        _matchargs
                    );
                }
            }
            
            for (var i = _match_count; i < array_length(expected_failures); i++) {
                _test.assert_fail($"Missing the expected failure #{i}: {expected_failures[i]}");
            }
            
            for (var i = _match_count; i < array_length(_run.failures); i++) {
                _test.assert_fail($"Received an unexpected failure #{i}: {_run.failures[i]}");
            }
        }
        
        if (is_undefined(expected_error) && is_undefined(expected_error_message) && !is_undefined(_run.error))
            _test.assert_fail($"Expected to receive no error, but got: {_run.error}"); // using direct failure, so that a mere lack of error doesn't confirm the test as verified
        
        if (!is_undefined(expected_error)) {
            if (_test.assert_is_defined(_run.error, $"Received no error, while expecting the following: {expected_error}"))
                _test.assert_equal(_run.error, expected_error, "Expected the error to be '{0}', but got '{1}' instead.");
        }
        
        if (!is_undefined(expected_error_message)) {
            if (_test.assert_that(is_struct(_run.error) && !is_undefined(_run.error[$ "message"]), $"Received no error mesage, while expecting the following: {expected_error_message}"))
                _test.assert_equal(_run.error.message, expected_error_message, "Expected the error message to be '{0}', but got '{1}' instead.");
        }
    }
}
