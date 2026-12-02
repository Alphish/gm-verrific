function ExampleMethodTests() : VerrificTest() constructor {
    static test_subject = "Example method holder";
    
    static should_pass_thing = Fact(function() {
        assert_confirm();
    });
    
    static should_fail_thing = Fact(function() {
        assert_fail("oh no");
    });
    
    static should_crach_thin = Fact(function() {
        throw "The thing crashed!";
    }).with_title("Crash the {0}!");
}
