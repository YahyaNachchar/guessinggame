README.md: guessinggame.sh
	echo "# Guessing Game" > README.md
	echo "Date of make: $$(date)  " >> README.md
	echo "Lines of code: $$(grep -c "" guessinggame.sh)" >> README.md
