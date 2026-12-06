assert () {
	if ! test "$@"
	then
		for arg
		do
			shift

			case "$arg" in
			*[[:space:]]*)
				arg="'$arg'"
			esac

			set -- "$@" "$arg"
		done

		echo "assertion failed: $@"

		return 1
	fi
}

assert_equal () {
	# $1 - expected value
	# $2 - actual value
	if test "$1" != "$2"
	then
		printf "expected: '%s'\n  actual: '%s'\n\n" \
			"$(__shtest_show_whitespace "$1")" \
			"$(__shtest_show_whitespace "$2")"
		return 1
	fi
}

__shtest_show_whitespace () {
	# $1 - string in which to make spaces and tabs visible
	#
	# Spaces become '·' and tabs become '»' padded to 8 columns.
	printf '%s\n' "$1" | sed "s/ /·/g; s/$(printf '\t')/»       /g"
}

assert_exit_code () {
	# $1 - expected exit code
	# $2 - command to be executed
	( eval "$2" )

	set -- "$@" $?  # $3 - actual exit code of command

	if test "$3" -ne "$1"
	then
		printf "expected: '%s'\nactual: '%s'\n" "$1" "$3"
		return 1
	fi
}
