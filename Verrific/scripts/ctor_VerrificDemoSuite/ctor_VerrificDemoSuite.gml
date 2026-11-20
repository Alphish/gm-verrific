function VerrificDemoSuite() : VerrificTestSuite("All tests") constructor {
    repeat (10) {
    with (add_suite("Good suite")) {
        add_case("2 + 2 = 4", function() { assert_that(2 + 2 == 4); });
        add_case("verified", function() { assert_confirm(); });
    }
    
    with (add_suite("Bad suite")) {
        add_case("2 + 2 = 5", function() { assert_that(2 + 2 == 5); });
        add_case("42 + apples = ...", function() { var _value = 42 + "apples"; });
        add_case("autofailed", function() { assert_fail("Bad things happened."); });
    }
    
    add_case("2 + 2 = ...", function() { var _value = 2 + 2; });
    add_case("donotrun", function() {});
    }
}