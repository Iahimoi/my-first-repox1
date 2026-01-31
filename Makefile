README.md:
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "Generated on: $$(date)" >> README.md
	echo "" >> README.md
	echo "Lines of code in guessinggame.sh:" >> README.md
	wc -l guessinggame.sh | awk '{print $$1}' >> README.md

