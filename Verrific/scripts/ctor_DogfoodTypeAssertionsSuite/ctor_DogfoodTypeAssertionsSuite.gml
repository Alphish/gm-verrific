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
    
    // ------------------------------
    // assert_is_constructor_instance
    // ------------------------------
    
    with (create_suite("assert_is_constructor_instance tests")) {
        when_case_processed("assert_is_constructor_instance(new <example>(),<example>) should pass", function(_test) {
            assert_is_constructor_instance(new DogfoodCtorExample(), DogfoodCtorExample);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_constructor_instance(new <parent>(),<parent>) should pass", function(_test) {
            assert_is_constructor_instance(new DogfoodCtorParent(), DogfoodCtorParent);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_constructor_instance(new <child>(),<parent>) should pass", function(_test) {
            assert_is_constructor_instance(new DogfoodCtorChild(), DogfoodCtorParent);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_constructor_instance(new <parent>(),<child>) should fail", function(_test) {
            assert_is_constructor_instance(new DogfoodCtorParent(), DogfoodCtorChild);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be DogfoodCtorChild, but got DogfoodCtorParent struct", string_starts_with);
        
        when_case_processed("assert_is_constructor_instance(new <parent>(),<example>) should fail", function(_test) {
            assert_is_constructor_instance(new DogfoodCtorParent(), DogfoodCtorExample);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be DogfoodCtorExample, but got DogfoodCtorParent struct", string_starts_with);
        
        when_case_processed("assert_is_constructor_instance({},<example>) should fail", function(_test) {
            assert_is_constructor_instance({}, DogfoodCtorExample);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be DogfoodCtorExample, but got struct", string_starts_with);
        
        when_case_processed("assert_is_constructor_instance(\"<example>\",<example>) should fail", function(_test) {
            assert_is_constructor_instance("DogfoodCtorExample", DogfoodCtorExample);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be DogfoodCtorExample, but got string", string_starts_with);
    }
    
    // -------------------------
    // assert_is_object_instance
    // -------------------------
    
    with (create_suite("assert_is_object_instance tests")) {
        when_case_processed("assert_is_object_instance(<example inst>,<example obj>) should pass", function(_test) {
            var _instance = instance_create_depth(0, 0, 0, obj_DogfoodObjExample);
            assert_is_object_instance(_instance, obj_DogfoodObjExample);
            instance_destroy(_instance);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_object_instance(<parent inst>,<parent obj>) should pass", function(_test) {
            var _instance = instance_create_depth(0, 0, 0, obj_DogfoodObjParent);
            assert_is_object_instance(_instance, obj_DogfoodObjParent);
            instance_destroy(_instance);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_object_instance(<child inst>,<parent obj>) should pass", function(_test) {
            var _instance = instance_create_depth(0, 0, 0, obj_DogfoodObjChild);
            assert_is_object_instance(_instance, obj_DogfoodObjParent);
            instance_destroy(_instance);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_object_instance(<parent inst>,<child obj>) should fail", function(_test) {
            var _instance = instance_create_depth(0, 0, 0, obj_DogfoodObjParent);
            assert_is_object_instance(_instance, obj_DogfoodObjChild);
            instance_destroy(_instance);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be obj_DogfoodObjChild, but got obj_DogfoodObjParent instance", string_starts_with);
        
        when_case_processed("assert_is_object_instance(<parent inst>,<example obj>) should fail", function(_test) {
            var _instance = instance_create_depth(0, 0, 0, obj_DogfoodObjParent);
            assert_is_object_instance(_instance, obj_DogfoodObjExample);
            instance_destroy(_instance);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be obj_DogfoodObjExample, but got obj_DogfoodObjParent instance", string_starts_with);
        
        when_case_processed("assert_is_object_instance(<destroyed inst>,<example obj>) should fail", function(_test) {
            var _instance = instance_create_depth(0, 0, 0, obj_DogfoodObjExample);
            instance_destroy(_instance);
            assert_is_object_instance(_instance, obj_DogfoodObjExample);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be obj_DogfoodObjExample, but got ref ref instance", string_starts_with);
        
        when_case_processed("assert_is_object_instance(\"<example>\",<example obj>) should fail", function(_test) {
            assert_is_object_instance("obj_DogfoodObjExample", obj_DogfoodObjExample);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be obj_DogfoodObjExample, but got string", string_starts_with);
    }
}
