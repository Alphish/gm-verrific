test_root = VerrificUtils.provide_entity(root_source, VerrificTestItem);
test_discoverer = new VerrificTestDiscoverer(test_root);
test_discoverer.init();
test_tree = undefined;

test_session = VerrificUtils.provide_entity(session_source, VerrificTestSession);
