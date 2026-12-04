function DogfoodValueAssertionsSuite(_title) : DogfoodTestSuite(_title) constructor {
    // -------------------
    // assert_is_undefined
    // -------------------
    
    with (create_suite("assert_is_undefined tests")) {
        when_case_processed("assert_is_undefined(undefined) should pass", function(_test) {
            assert_is_undefined(undefined);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_undefined(123) should fail", function(_test) {
            assert_is_undefined(123);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be undefined, but got number 123 instead.");
        
        when_case_processed("assert_is_undefined(pointer_null) should fail", function(_test) {
            assert_is_undefined(pointer_null);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be undefined, but got ptr null instead.");
    }
    
    // --------------
    // assert_is_null
    // --------------
    
    with (create_suite("assert_is_null tests")) {
        when_case_processed("assert_is_null(pointer_null) should pass", function(_test) {
            assert_is_null(pointer_null);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_null(123) should fail", function(_test) {
            assert_is_null(123);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NULL pointer, but got number 123 instead.");
        
        when_case_processed("assert_is_null(undefined) should fail", function(_test) {
            assert_is_null(undefined);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NULL pointer, but got undefined undefined instead.");
    }
    
    // -----------------
    // assert_is_defined
    // -----------------
    
    with (create_suite("assert_is_defined tests")) {
        when_case_processed("assert_is_defined(123) should pass", function(_test) {
            assert_is_defined(123);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_defined(0) should pass", function(_test) {
            assert_is_defined(0);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_defined(\"\") should pass", function(_test) {
            assert_is_defined("");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_defined(NaN) should pass", function(_test) {
            assert_is_defined(NaN);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_defined(undefined) should fail", function(_test) {
            assert_is_defined(undefined);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be non-nullish, but got undefined undefined instead.");
        
        when_case_processed("assert_is_defined(pointer_null) should fail", function(_test) {
            assert_is_defined(pointer_null);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be non-nullish, but got ptr null instead.");
    }
    
    // ---------------
    // assert_is_false
    // ---------------
    
    with (create_suite("assert_is_false test")) {
        when_case_processed("assert_is_false(false) should pass", function(_test) {
            assert_is_false(false);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_false(0) should pass", function(_test) {
            assert_is_false(0);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_false(true) should fail", function(_test) {
            assert_is_false(true);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be false, but got bool 1 instead.");
        
        when_case_processed("assert_is_false(1) should fail", function(_test) {
            assert_is_false(1);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be false, but got number 1 instead.");
        
        when_case_processed("assert_is_false(-1) should fail despite falsy value", function(_test) {
            assert_is_false(-1);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be false, but got number -1 instead.");
    }
    
    // --------------
    // assert_is_true
    // --------------
    
    with (create_suite("assert_is_true test")) {
        when_case_processed("assert_is_true(true) should pass", function(_test) {
            assert_is_true(true);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_true(1) should pass", function(_test) {
            assert_is_true(1);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_true(false) should fail", function(_test) {
            assert_is_true(false);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be true, but got bool 0 instead.");
        
        when_case_processed("assert_is_true(0) should fail", function(_test) {
            assert_is_true(0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be true, but got number 0 instead.");
        
        when_case_processed("assert_is_true(2) should fail despite truthy value", function(_test) {
            assert_is_true(2);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be true, but got number 2 instead.");
    }
    
    // ---------------
    // assert_is_noone
    // ---------------
    
    with (create_suite("assert_is_noone test")) {
        when_case_processed("assert_is_noone(noone) should pass", function(_test) {
            assert_is_noone(noone);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_noone(instance_find(all, instance_count)) should pass", function(_test) {
            assert_is_noone(instance_find(all, instance_count));
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_noone(ctrl_VerrificSimpleRunner) should fail", function(_test) {
            assert_is_noone(ctrl_VerrificSimpleRunner);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be noone", string_starts_with);
        
        when_case_processed("assert_is_noone(instance_find(all, 0)) should fail", function(_test) {
            assert_is_noone(instance_find(all, 0));
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be noone", string_starts_with);
    }
    
    // -------------
    // assert_is_nan
    // -------------
    
    with (create_suite("assert_is_nan test")) {
        when_case_processed("assert_is_nan(NaN) should pass", function(_test) {
            assert_is_nan(NaN);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_nan(infinity / infinity) should pass", function(_test) {
            assert_is_nan(infinity / infinity);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_nan(123) should fail", function(_test) {
            assert_is_nan(123);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NaN (not a number), but got number 123 instead.");
        
        when_case_processed("assert_is_nan(\"42 apples\") should fail", function(_test) {
            assert_is_nan("42 apples");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NaN (not a number), but got string 42 apples instead.");
        
        when_case_processed("assert_is_nan(infinity) should fail", function(_test) {
            assert_is_nan(infinity);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NaN (not a number), but got number inf instead.");
        
        when_case_processed("assert_is_nan(undefined) should fail", function(_test) {
            assert_is_nan(undefined);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NaN (not a number), but got undefined undefined instead.");
    }
}
