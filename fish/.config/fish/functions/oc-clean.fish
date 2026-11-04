function oc-clean --description 'Delete all OpenCode sessions in the current project'
    set -l force 0
    if contains -- --yes $argv; or contains -- -y $argv
        set force 1
    end

    set -l json (opencode session list --format json)
    set -l ids (string join \n -- $json | jq -r '.[].id')

    if test (count $ids) -eq 0
        echo 'No OpenCode sessions to delete.'
        return 0
    end

    if test $force -eq 0
        set -l n (count $ids)
        set -l titles (string join \n -- $json | jq -r '.[].title')
        echo "Found $n OpenCode session(s):"
        for i in (seq $n)
            printf '  %2d. %s\n' $i "$titles[$i]"
        end
        read -l -P "Delete all $n session(s)? [y/N] " answer
        or return 1
        string match -qi 'y*' -- $answer; or return 1
    end

    for id in $ids
        echo "Deleting $id"
        opencode session delete $id
    end
end
