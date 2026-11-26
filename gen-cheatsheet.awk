#!/usr/bin/env -S awk -f

BEGIN {
    FS = "="
    max_alias = length("Alias")
    max_command = length("Command")
}

/^alias / {
    sub(/[[:space:]]*#.*/, "")
    alias[++n] = substr($1, 7)
    command[n] = substr($2, 2, length($2) - 2)

    if (length(alias[n]) > max_alias) max_alias = length(alias[n])
    if (length(command[n]) > max_command) max_command = length(command[n])
}

END {
    printf "| %-*s | %-*s |\n", max_alias, "Alias", max_command, "Command"

    for (i = 0; i < max_alias + 2; i++) sep_alias = sep_alias "-"
    for (i = 0; i < max_command + 2; i++) sep_command = sep_command "-"

    printf "|%s|%s|\n", sep_alias, sep_command

    for (i = 1; i <= n; i++)
        printf "| %-*s | %-*s |\n", max_alias, alias[i], max_command, command[i]
}
