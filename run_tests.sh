for test_file in public_tests/*.import; do
    test_name=$(basename "$test_file" .import)
    echo "Running test: $test_name"
    
    java -cp bci-app/bci-app.jar:po-uilib/po-uilib.jar:bci-core/bci-core.jar \
         -Dimport="$test_file" \
         bci.app.App < "public_tests/${test_name}.in" > "public_tests/${test_name}.myout"
    
    # Compare with expected output
    if diff -q "public_tests/${test_name}.myout" "public_tests/expected/${test_name}.out" > /dev/null; then
        echo "$test_name: PASSED"
    else
        echo "$test_name: FAILED"
        echo "Differences:"
        diff "public_tests/${test_name}.myout" "public_tests/expected/${test_name}.out"
    fi
    echo "---"
done