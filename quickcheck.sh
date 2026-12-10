#!bin/bash
for script in scripts/*.sh scripts/lib/*.sh; do
    if bash -n "$script"; then
        echo "PASS: $script"
    else
        echo "FAIL: $script"
    fi
done
