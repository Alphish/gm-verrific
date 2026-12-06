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
    
    // --------------
    // assert_is_bool
    // --------------
    
    with (create_suite("assert_is_bool tests")) {
        when_case_processed("assert_is_bool(true) should pass", function(_test) {
            assert_is_bool(true);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_bool(false) should pass", function(_test) {
            assert_is_bool(false);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_bool(-1) should fail", function(_test) {
            assert_is_bool(-1);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a boolean, but got number -1 instead.");
        
        when_case_processed("assert_is_bool(0) should fail", function(_test) {
            assert_is_bool(0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a boolean, but got number 0 instead.");
        
        when_case_processed("assert_is_bool(1) should fail", function(_test) {
            assert_is_bool(1);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a boolean, but got number 1 instead.");
        
        when_case_processed("assert_is_bool(2) should fail", function(_test) {
            assert_is_bool(2);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a boolean, but got number 2 instead.");
    }
    
    // --------------
    // assert_is_real
    // --------------
    
    with (create_suite("assert_is_real tests")) {
        when_case_processed("assert_is_real(123) should pass", function(_test) {
            assert_is_real(123);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_real(-456.789) should pass", function(_test) {
            assert_is_real(-456.789);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_real(infinity) should pass", function(_test) {
            assert_is_real(infinity);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_real(NaN) should pass", function(_test) {
            assert_is_real(NaN);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_real(99999999999999999) should fail as int64", function(_test) {
            assert_is_real(99999999999999999);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a real number, but got int64 99999999999999999 instead.");
        
        when_case_processed("assert_is_real(\"42\") should fail", function(_test) {
            assert_is_real("42");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a real number, but got string 42 instead.");
    }
    
    // -----------------
    // assert_is_numeric
    // -----------------
    
    with (create_suite("assert_is_numeric tests")) {
        when_case_processed("assert_is_numeric(123) should pass", function(_test) {
            assert_is_numeric(123);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_numeric(-456.789) should pass", function(_test) {
            assert_is_numeric(-456.789);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_numeric(infinity) should pass", function(_test) {
            assert_is_numeric(infinity);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_numeric(NaN) should pass", function(_test) {
            assert_is_numeric(NaN);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_numeric(99999999999999999) should pass", function(_test) {
            assert_is_numeric(99999999999999999);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_numeric(\"42\") should fail", function(_test) {
            assert_is_numeric("42");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be numeric, but got string 42 instead.");
    }
    
    // ----------------
    // assert_is_handle
    // ----------------
    
    with (create_suite("assert_is_handle tests")) {
        when_case_processed("assert_is_handle(obj_DogfoodObjChild) should pass", function(_test) {
            assert_is_handle(obj_DogfoodObjChild);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_handle(application_surface) should pass", function(_test) {
            assert_is_handle(application_surface);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_handle(handle_parse(\"ref sprite 123\")) should pass", function(_test) {
            assert_is_handle(handle_parse("ref sprite 123"));
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_handle(123) should fail", function(_test) {
            assert_is_handle(123);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a handle, but got number 123 instead.");
        
        when_case_processed("assert_is_handle(noone) should fail", function(_test) {
            assert_is_handle(noone);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a handle, but got number -4 instead.");
        
        when_case_processed("assert_is_handle(\"ref sprite 123\") should fail", function(_test) {
            assert_is_handle("ref sprite 123");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a handle, but got string ref sprite 123 instead.");
    }
    
    // -------------------
    // assert_is_handle_of
    // -------------------
    
    with (create_suite("assert_is_handle_of tests")) {
        when_case_processed("assert_is_handle_of(obj_DogfoodObjChild, \"object\") should pass", function(_test) {
            assert_is_handle_of(obj_DogfoodObjChild, "object");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_handle_of(application_surface, \"surface\") should pass", function(_test) {
            assert_is_handle_of(application_surface, "surface");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_handle_of(handle_parse(\"ref sprite 123\"), \"sprite\") should pass", function(_test) {
            assert_is_handle_of(handle_parse("ref sprite 123"), "sprite");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_handle_of(obj_DogfoodObjChild, \"sprite\") should pass", function(_test) {
            assert_is_handle_of(obj_DogfoodObjChild, "sprite");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a sprite handle, but got ref ref object", string_starts_with);
        
        when_case_processed("assert_is_handle_of(application_surface, \"sprite\") should pass", function(_test) {
            assert_is_handle_of(application_surface, "object");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a object handle, but got ref ref surface", string_starts_with);
        
        when_case_processed("assert_is_handle_of(handle_parse(\"ref sprite 123\"), \"sprite\") should pass", function(_test) {
            assert_is_handle_of(handle_parse("ref sprite 123"), "surface");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a surface handle, but got ref ref sprite", string_starts_with);
        
        when_case_processed("assert_is_handle_of(\"ref sprite 123\") should fail", function(_test) {
            assert_is_handle_of("ref sprite 123", "sprite");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a sprite handle, but got string ref sprite 123 instead.");
    }
    
    // ----------------
    // assert_is_string
    // ----------------
    
    with (create_suite("assert_is_string tests")) {
        when_case_processed("assert_is_string(\"\") should pass", function(_test) {
            assert_is_string("");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_string(\"Lorem\") should pass", function(_test) {
            assert_is_string("Lorem");
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_string(0) should fail", function(_test) {
            assert_is_string(0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a string, but got number 0 instead.");
    }
    
    // ---------------
    // assert_is_array
    // ---------------
    
    with (create_suite("assert_is_array tests")) {
        when_case_processed("assert_is_array([]) should pass", function(_test) {
            assert_is_array([]);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_array([1, 2, 3]) should pass", function(_test) {
            assert_is_array([1, 2, 3]);
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_array(0) should fail", function(_test) {
            assert_is_array(0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be an array, but got number 0 instead.");
        
        when_case_processed("assert_is_array(\"array\") should fail", function(_test) {
            assert_is_array("array");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be an array, but got string array instead.");
        
        when_case_processed("assert_is_array({}) should fail", function(_test) {
            assert_is_array({});
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be an array, but got struct", string_starts_with);
    }
    
    // ----------------
    // assert_is_struct
    // ----------------
    
    with (create_suite("assert_is_struct tests")) {
        when_case_processed("assert_is_struct({}) should pass", function(_test) {
            assert_is_struct({});
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_struct({ lorem: 12, ipsum: 34 }) should pass", function(_test) {
            assert_is_struct({ lorem: 12, ipsum: 34 });
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_struct(new DogfoodCtorExample()) should pass", function(_test) {
            assert_is_struct(new DogfoodCtorExample());
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_struct(static_get(DogfoodCtorExample)) should pass", function(_test) {
            assert_is_struct(static_get(DogfoodCtorExample));
        }).then_expect_status(VerrificStatus.Passed).then_expect_no_failure();
        
        when_case_processed("assert_is_struct(0) should fail", function(_test) {
            assert_is_struct(0);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a struct, but got number 0 instead.");
        
        when_case_processed("assert_is_struct(\"struct\") should fail", function(_test) {
            assert_is_struct("struct");
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a struct, but got string struct instead.");
        
        when_case_processed("assert_is_struct([]) should fail", function(_test) {
            assert_is_struct([]);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a struct, but got array", string_starts_with);
        
        when_case_processed("assert_is_struct(DogfoodCtorExample) should fail", function(_test) {
            assert_is_struct(DogfoodCtorExample);
        }).then_expect_status(VerrificStatus.Failed).then_expect_failure("Expected the value to be a struct, but got ref ref script DogfoodCtorExample instead.");
    }
}
