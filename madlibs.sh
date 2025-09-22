# nouns=("rock" "egg" "pineapple with red leaves" "block of cheese" "christmas cake" "red turtle" "Onion Bhaji")
# names=("Kay" "Louis" "Mark" "Luke" "Harry (the communist)")
# adjectives=("sad" "happy" "cool" "lonely" "red")

html_boiler_plate="<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'><meta name='viewport' content='width=device-width, initial-scale=1.0'><meta http-equiv='X-UA-Compatible' content='ie=edge'><title>Storytime</title><link rel='stylesheet' href='style.css'></head><body>\$BODY</body></html>"

# echo "At the beginning of time there was ${nouns[$RANDOM % ${#nouns[@]}]}. Underneath, living in ${nouns[$RANDOM % ${#nouns[@]}]}, was ${names[$RANDOM % ${#names[@]}]}. They were very ${adjectives[$RANDOM % ${#adjectives[@]}]} until ${names[$RANDOM % ${#names[@]}]} appeared and changed everything!"

thing=$(curl -s "https://ryi-do4_w1_stories.web.val.run/")

# thing_with_nouns=$(echo $thing | sed "s|\$NOUN|${nouns[$RANDOM % ${#nouns[@]}]}|" | sed "s|\$NOUN|${nouns[$RANDOM % ${#nouns[@]}]}|" | sed "s|\$NOUN|${nouns[$RANDOM % ${#nouns[@]}]}|" | sed "s|\$ADJECTIVE|${adjectives[$RANDOM % ${#adjectives[@]}]}|")
# thing_with_adjectives=$(echo $thing_with_nouns | sed "s|\$ADJECTIVE|${adjectives[$RANDOM % ${#adjectives[@]}]}|"| sed "s|\$ADJECTIVE|${adjectives[$RANDOM % ${#adjectives[@]}]}|"| sed "s|\$ADJECTIVE|${adjectives[$RANDOM % ${#adjectives[@]}]}|")

# echo $thing_with_adjectives

# fancy_thing=$(echo $thing | sed "s/\(\$NOUN\)/<span>$1</span>/g")

fancy_thing=$(echo $thing | sed "s/\$[A-Za-z_-]*/\<em style='color:red'\>&\<\/em\>/g")

body="<div style='font-family:verdana'><h1>My \$ADJECTIVE story</h1><p>${fancy_thing}</p></div>"

script="<script>alert('XSS')</script>"

echo $html_boiler_plate | sed "s|\$BODY|${body}${script}|"
