#[test_only]
module portfolio::portfolio_tests {
    use sui::test_scenario;
    use portfolio::portfolio;
    use std::string;
    use std::vector;

    #[test]
    fun test_create_portfolio() {
        let sender = @0xCAFE;
        let mut scenario = test_scenario::begin(sender);
        {
            portfolio::create(
                string::utf8(b"Test Name"),
                string::utf8(b"BS Computer Science"),
                string::utf8(b"Test University"),
                string::utf8(b"About me"),
                vector[string::utf8(b"Move")],
                string::utf8(b"https://linkedin.com/test"),
                string::utf8(b"https://github.com/test"),
                test_scenario::ctx(&mut scenario)
            );
        };
        test_scenario::end(scenario);
    }
}
