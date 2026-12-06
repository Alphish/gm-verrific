function DogfoodCompleteSuite() : DogfoodTestSuite("Verrific functionality tests") constructor {
    create_suite("Basic test outcomes", DogfoodBasicsSuite);
    create_suite("Test discovery", DogfoodDiscoverySuite);
    
    with (create_suite("Assertions")) {
        create_suite("Value assertions", DogfoodValueAssertionsSuite);
        create_suite("Type assertions", DogfoodTypeAssertionsSuite);
        create_suite("Match assertions", DogfoodMatchAssertionsSuite);
    }
}
