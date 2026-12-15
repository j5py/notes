#!/usr/bin/env zsh

# The shebang above may not match your environment
# In Unix or GNU/Linux, enter `which zsh` to find the path of your interpreter
# Then, execute this file with `<interpreter> <path/filename>.sh` or `./<filename>.sh`



# Checking for the presence of a directory path as an argument
# Or, find the repositories in the current directory

if [ -n "$1" ]; then
	repositories=("$1"/*(/N:t))
else
	repositories=(./*(/N:t))
fi

# The syntax /*(/N:t) is a feature of Zsh that allows you to list directories, N avoids an error when there are none



directory=${1:-$(pwd)}

# "The :- operator (parameter expansion or default value operator)
# returns the command argument or the current working directory



for repository in $repositories
do
	echo "Pulling from $repository:"
	(cd "$directory/$repository" && git pull)
done

# Each pull finishes before the loop moves on to the next repository



: <<'END_COPY_ALIAS_SETUP_INSTRUCTIONS'
cat >> ~/.zshrc << 'EOF'

alias pp='(cd ~/<path/to/the/directory> && ./<filename>.sh)'
EOF
END_COPY_ALIAS_SETUP_INSTRUCTIONS

# Replace the placeholders, then paste it in your terminal to add the pp alias and run <filename>.sh from any directory