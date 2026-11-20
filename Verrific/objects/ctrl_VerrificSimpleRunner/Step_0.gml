if (is_undefined(test_tree)) {
    var _target_time = get_timer() + 15000;
    do {
        test_discoverer.process_step();
        if (test_discoverer.is_completed)
            test_tree = test_discoverer.result;
    } until (get_timer() > _target_time)
    return;
}

if (!test_session.is_ready) {
    test_session.for_tree(test_tree).with_simple_processor().ready();
    return;
}

if (!test_session.is_finished) {
    var _target_time = get_timer() + 15000;
    test_session.run_until(_target_time);
    return;
}
