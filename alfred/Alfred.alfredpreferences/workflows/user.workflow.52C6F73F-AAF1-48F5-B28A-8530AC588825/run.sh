#!/bin/zsh

# NOTES
# 
# bash was not working
# `arg` goes as output from here
# `autocomplete` needed to keep ScriptFilter result
# 

# force set PATH (https://github.com/aviaryan/alfred-clc/issues/1)
# PATH=$($(echo $SHELL) -ic 'echo $PATH'):/usr/local/bin:$PATH

query=$1
PATH=$PATH:/opt/homebrew/bin:/usr/local/bin
# numbat replaced insect (disabled in Homebrew). head -1: its errors span
# several lines, which would break the JSON below.
answer=$(numbat -e "$1" 2>&1 | head -1)

cat << EOB
{"items": [

	{
		"uid": "$query",
		"title": "$answer",
		"subtitle": "Action to copy to clipboard",
		"arg": "$answer",
		"autocomplete": "$query",
		"icon": {
			"path": "icon.png"
		}
	}

]}
EOB
