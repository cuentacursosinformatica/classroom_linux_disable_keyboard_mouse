
2.0 Desactiva cualquier teclado o ratón actualizado para tu aula:

# Disable real devices:

xinput list --short | awk '
/id=/ && tolower($0) ~ /(keyboard|pointer|mouse)/ &&
tolower($0) !~ /(virtual core|xtest)/ {
    if (match($0, /id=[0-9]+/))
        print substr($0, RSTART+3, RLENGTH-3)
}' | while read -r id; do
    xinput disable "$id"
done


# Enable real devices:

xinput list --short | awk '
/id=/ && tolower($0) ~ /(keyboard|pointer|mouse)/ &&
tolower($0) !~ /(virtual core|xtest)/ {
    if (match($0, /id=[0-9]+/))
        print substr($0, RSTART+3, RLENGTH-3)
}' | while read -r id; do
    xinput enable "$id"
done

