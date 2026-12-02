function VerrificDemoSuite() : VerrificTestSuite("All tests") constructor {
    repeat (10) {
    with (create_suite("Good suite")) {
        create_case("2 + 2 = 4", function() { assert_that(2 + 2 == 4); });
        create_case("verified", function() { assert_confirm(); });
    }
    
    with (create_suite("Bad suite")) {
        create_case("2 + 2 = 5", function() { assert_that(2 + 2 == 5); });
        create_case("42 + apples = ...", function() { var _value = 42 + "apples"; });
        create_case("autofailed", function() { assert_fail("Bad things happened."); });
    }
    
    create_case("2 + 2 = ...", function() { var _value = 2 + 2; });
    create_case("donotrun", function() {});
    }
}