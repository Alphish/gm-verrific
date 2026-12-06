function DogfoodMatchAssertionsSuite(_title) : DogfoodTestSuite(_title) constructor {
    // ------------
    // assert_equal
    // ------------
    
    with (create_suite("assert_equal tests")) {
        when_case_processed("assert_equal(123,123) should pass", function(_test) {
            assert_equal(123, 123);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_equal(123,456) should fail", function(_test) {
            assert_equal(123, 456);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be 456, but got 123 instead.");
        
        when_case_processed("assert_equal(123,\"123\") shouldn't pass, but it does anyway", function(_test) {
            assert_equal(123, "123");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_equal(NaN,Nan) should fail as NaNs are incomparable", function(_test) {
            assert_equal(NaN, NaN);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be NaN, but got NaN instead.");
        
        when_case_processed("assert_equal(true,1) should pass", function(_test) {
            assert_equal(true, 1);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_equal(true,0) should fail", function(_test) {
            assert_equal(true, 0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be 0, but got 1 instead.");
        
        when_case_processed("assert_equal(\"test\",\"test\") should pass", function(_test) {
            assert_equal("test", "test");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_equal(\"test\",\"TEST\") should fail", function(_test) {
            assert_equal("test", "TEST");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be TEST, but got test instead.");
        
        when_case_processed("assert_equal([],[]) should fail", function(_test) {
            assert_equal([], []);
        }).then_expect_status(VerrificStatus.Failed);
        
        when_case_processed("assert_equal(arrvar,arrvar) with arrvar=[] should pass", function(_test) {
            var _arrvar = [];
            assert_equal(_arrvar, _arrvar);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_equal({},{}) should fail", function(_test) {
            assert_equal({}, {});
        }).then_expect_status(VerrificStatus.Failed);
        
        when_case_processed("assert_equal(structvar,structvar) with structvar={} should pass", function(_test) {
            var _structvar = {};
            assert_equal(_structvar, _structvar);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
    }
    
    // -------------------
    // assert_equal_strict
    // -------------------
    
    with (create_suite("assert_equal_strict tests")) {
        when_case_processed("assert_equal_strict(123,123) should pass", function(_test) {
            assert_equal_strict(123, 123);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_equal_strict(123,456) should fail", function(_test) {
            assert_equal_strict(123, 456);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be number 456, but got number 123 instead.");
        
        when_case_processed("assert_equal_strict(123,\"123\") should fail", function(_test) {
            assert_equal_strict(123, "123");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be string 123, but got number 123 instead.");
        
        when_case_processed("assert_equal_strict(NaN,Nan) should fail as NaNs are incomparable", function(_test) {
            assert_equal_strict(NaN, NaN);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be number NaN, but got number NaN instead.");
        
        when_case_processed("assert_equal_strict(true,1) should fail", function(_test) {
            assert_equal_strict(true, 1);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be number 1, but got bool 1 instead.");
        
        when_case_processed("assert_equal_strict(true,0) should fail", function(_test) {
            assert_equal_strict(true, 0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be number 0, but got bool 1 instead.");
    }
}
