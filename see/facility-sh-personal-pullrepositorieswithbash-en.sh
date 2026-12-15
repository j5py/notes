#!/usr/bin/env bash

# The shebang above may not match your environment
# In Unix or GNU/Linux, enter `which bash` to find the path of your interpreter
# Then, execute this file with `<interpreter> <path/filename>.sh` or `./<filename>.sh`



# Checking for the presence of a directory path as an argument
# Or, find the repositories in the current directory

if [ ! -z "$1" ]; then
    repositories=($(find "$1" -mindepth 1 -maxdepth 1 -type d -exec basename {} \;))
else
    repositories=($(find . -mindepth 1 -maxdepth 1 -type d -exec basename {} \;))
fi

# Search without subdirectories to retrieve each directory name without its path



directory=${1:-$(pwd)}

# "The :- operator (parameter expansion or default value operator)
# returns the command argument or the current working directory



for repository in "${repositories[@]}"; do
    echo "Pulling from $repository:"
    (cd "$directory/$repository" && git pull)
done

# Each pull finishes before the loop moves on to the next repository



: <<'END_COPY_ALIAS_SETUP_INSTRUCTIONS'
cat >> ~/.bashrc << 'EOF'

alias pp='(cd ~/<path/to/the/directory> && ./<filename>.sh)'
EOF
END_COPY_ALIAS_SETUP_INSTRUCTIONS

# Replace the placeholders, then paste it in your terminal to add the pp alias and run <filename>.sh from any directory