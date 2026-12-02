function DogfoodBasicsSuite() : DogfoodTestSuite("Basic test outcomes") constructor {
    // -----------
    // Non-failing
    // -----------
    
    with (create_suite("Non-failing tests")) {
        when_case_processed("assert_that(2 + 2 == 4) test should pass", function(_test) {
            assert_that(2 + 2 == 4);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_confirm() test should pass", function(_test) {
            assert_confirm();
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("Empty test should be unverified", function(_test) {
          // test nothing
        }).then_expect_status(VerrificStatus.Unverified).then_expect_no_failure();
    }
    
    // ---------------
    // Direct failures
    // ---------------
    
    with (create_suite("Direct failures")) {
        when_case_processed("asssert_fail(...) should yield the given message", function(_test) {
            assert_fail("A problem has been found.")
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("A problem has been found.");
        
        when_case_processed("asssert_fail(...) should yield a formatted message", function(_test) {
            var _problem_count = 123;
            assert_fail("{0} problems have been found.", [_problem_count]);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("123 problems have been found.");
        
        when_case_processed("asssert_fail(...) should yield the parameterless generated message", function(_test) {
            var _failgen = function() {
                var _errors = 12;
                var _warnings = 34;
                return $"{_errors + _warnings} total problems found ({_errors} errors, {_warnings} warnings)";
            };
            assert_fail(_failgen)
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("46 total problems found (12 errors, 34 warnings)");
        
        when_case_processed("asssert_fail(...) should yield the parameterized generated message", function(_test) {
            var _failgen = function(_errors, _warnings) {
                return $"{_errors + _warnings} total problems found ({_errors} errors, {_warnings} warnings)";
            };
            assert_fail(_failgen, [13, 35])
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("48 total problems found (13 errors, 35 warnings)");
    }
    
    // ------------------
    // Condition failures
    // ------------------
    
    with (create_suite("Condition failures")) {
        when_case_processed("assert_that(2 + 2 == 5) test should fail with a generic message", function(_test) {
            assert_that(2 + 2 == 5);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the assertion condition to be true, but it wasn't.");
        
        when_case_processed("assert_that(2 + 2 == 5, ...) test should handle a fixed failure message", function(_test) {
            assert_that(2 + 2 == 5, "Expected 2 + 2 to equal 5, but it didn't.");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected 2 + 2 to equal 5, but it didn't.");
        
        when_case_processed("assert_that(2 + 2 == 5, ...) test should handle a formatted failure message", function(_test) {
            var _actual = 2 + 2;
            var _expected = 5;
            assert_that(_actual == _expected, "Expected the result to be {1}, but got {0} instead.", [_actual, _expected]);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the result to be 5, but got 4 instead.");
    }
    
    // -------
    // Crashes
    // -------
    
    with (create_suite("Crashes")) {
        when_case_processed("Direct throw test should crash with the thrown error", function(_test) {
            throw "A critical error has occurred.";
        }).then_expect_status(VerrificStatus.Crashed).then_expect_no_failure().then_expect_error("A critical error has occurred.");
        
        when_case_processed("Built-in error test should crash with the built-in error", function(_test) {
            assert_that(42 + "apples" == "42 apples");
        }).then_expect_status(VerrificStatus.Crashed).then_expect_no_failure().then_expect_error_message("unable to convert string \"apples\" to int64");
    }
    
}
