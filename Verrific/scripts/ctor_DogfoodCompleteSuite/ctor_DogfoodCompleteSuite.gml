function DogfoodCompleteSuite() : DogfoodTestSuite("Verrific functionality tests") constructor {
    create_suite("Basic test outcomes", DogfoodBasicsSuite);
    create_suite("Test discovery", DogfoodDiscoverySuite);
    create_suite("Value assertions", DogfoodValueAssertionsSuite);
    create_suite("Type assertions", DogfoodTypeAssertionsSuite);
}
