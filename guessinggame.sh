#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel.

# Compte les fichiers ordinaires non cachés du répertoire actuel
function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

total=$(count_files)

echo "Bienvenue dans le jeu de devinette !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while true
do
    read -r -p "Votre réponse : " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
        continue
    fi

    # 10# force la base 10 (évite une erreur avec 08 ou 09)
    if (( 10#$guess < total ))
    then
        echo "Votre estimation est trop basse. Essayez encore."
    elif (( 10#$guess > total ))
    then
        echo "Votre estimation est trop haute. Essayez encore."
    else
        echo "Félicitations ! Il y a bien $total fichier(s)."
        break
    fi
done
