function DogfoodTypeAssertionsSuite(_title) : DogfoodTestSuite(_title) constructor {
    // --------------
    // assert_is_type
    // --------------
    
    with (create_suite("assert_is_type tests")) {
        when_case_processed("assert_is_type(123,\"number\") should pass", function(_test) {
            assert_is_type(123, "number");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_type(\"Lorem\",\"string\") should pass", function(_test) {
            assert_is_type("Lorem", "string");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_type(123,\"string\") should fail", function(_test) {
            assert_is_type(123, "string");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be string, but got number 123 instead.");
        
        when_case_processed("assert_is_type(\"Lorem\",\"number\") should fail", function(_test) {
            assert_is_type("Lorem", "number");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be number, but got string Lorem instead.");
    }
}
