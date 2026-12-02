function DogfoodDiscoverySuite(_title) : DogfoodTestSuite(_title) constructor {
    create_direct_case("Method-based test discovery should work", function(_test) {
        var _suite = new VerrificTestMethodSuite(ExampleMethodTests);
        var _discoverer = new VerrificTestDiscoverer(_suite);
        var _tree = _discoverer.discover_all();
        
        assert_equal(4, array_length(_tree.all_nodes));
        assert_is_true(_tree.all_nodes[0].test_item.is_suite);
        assert_equal("Example method holder tests", _tree.all_nodes[0].test_item.title)
        assert_is_false(_tree.all_nodes[1].test_item.is_suite);
        assert_equal("Example method holder should pass thing", _tree.all_nodes[1].test_item.title)
        assert_is_false(_tree.all_nodes[2].test_item.is_suite);
        assert_equal("Example method holder should fail thing", _tree.all_nodes[2].test_item.title)
        assert_is_false(_tree.all_nodes[3].test_item.is_suite);
        assert_equal("Crash the Example method holder!", _tree.all_nodes[3].test_item.title)
    });
}
