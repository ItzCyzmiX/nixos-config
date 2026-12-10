function gacp
    if test (count $argv) -eq 0
        echo "usage: gacp <commit message>"
        return 1
    end
    git add -A && git commit -m "$argv" && git push
end
