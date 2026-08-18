function jp
    if test (count $argv) -lt 1
        echo "Usage: jp <session-id>"
        return 1
    end

    jules remote pull --session $argv[1] --apply
end
