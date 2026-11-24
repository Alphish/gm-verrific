/// @desc A test session setup used for testing Verrific functionality.
function DogfoodSession() : VerrificTestSession() constructor {
    using_logger(ui_VerrificLogView);
    with_processor_instance(new DogfoodSessionProcessor(self));
}
