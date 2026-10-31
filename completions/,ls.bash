# Bash completion for ,ls

_lsplus_completion()
{
    local cur prev options sort_keys
    cur=${COMP_WORDS[COMP_CWORD]}
    prev=${COMP_WORDS[COMP_CWORD - 1]}
    options='-n --limit -s --sort -r --reverse -a --all -D --directories-first -H --human-readable -b --bytes -d --disk-usage -V --version -h --help'
    sort_keys='time name size extension type'

    case $cur in
        --sort=*)
            mapfile -t COMPREPLY < <(
                compgen -W "$sort_keys" -P '--sort=' -- "${cur#--sort=}"
            )
            return
            ;;
        --limit=*)
            mapfile -t COMPREPLY < <(
                compgen -W '0 5 10 20 50 100' -P '--limit=' -- "${cur#--limit=}"
            )
            return
            ;;
    esac

    case $prev in
        -s|--sort)
            mapfile -t COMPREPLY < <(compgen -W "$sort_keys" -- "$cur")
            return
            ;;
        -n|--limit)
            mapfile -t COMPREPLY < <(compgen -W '0 5 10 20 50 100' -- "$cur")
            return
            ;;
    esac

    if [[ $cur == -* ]]; then
        mapfile -t COMPREPLY < <(compgen -W "$options" -- "$cur")
        return
    fi

    mapfile -t COMPREPLY < <(compgen -f -- "$cur")
    compopt -o filenames 2>/dev/null || true
}

complete -F _lsplus_completion ,ls
