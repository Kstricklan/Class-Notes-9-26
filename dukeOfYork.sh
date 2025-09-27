#! /usr/bin/bash

# sed 's/old/new' filename
sed 's/the/THE/' dukeofyork.txt

nl dukeofyork.txt | sed 's/the/THE/'

sed 's/the/THE/' < dukeofyork.txt >> output.txt

sed 's/thousand/$1000/'  dukeofyork.txt 

sed "s/were/weren't/" dukeofyork.txt

sed s/were/weren\'t/ dukeofyork.txt

sed 's/the/THE/g' dukeofyork.txt

#sed 's/aba/---/g' 

sed 's/the/THE/2' dukeofyork.txt

sed 's;the;THE;g' dukeofyork.txt

sed 's/half/1\/2/g' dukeofyork.txt

# /abc/
# metacharacters
# . matches a single character
# /a.c/
# /a.c/ will not match ac but will match acc
# /a.c/ will not match axxc

sed 's/he./HEX/g' dukeofyork.txt

# ^ $ ^ matches the beginning of the line $ matches teh end of the oine
# /^abc matches the abc at begiining of line
# /abc$ matches the abc only at the end of line

sed 's/down/FRED/g' dukeofyork.txt

sed 's/down$/FRED/g' dukeofyork.txt
# /a[xyz]c axc

sed 's/the[way]/YOU/g' dukeofyork.txt

sed 's/[Tt]he[my]/YOU/g' dukeofyork.txt 
#/a[a-z]c/ abv aac adc axc
#/a[a-zA-Z]c/ abv aac adc axc
sed 's/[A-Z][a-z][a-z]/FROG/g' dukeofyork.txt
# /a[^a-z]c abc will ot match ut aBc wil match
sed "s/the[^ ]/YOU/g" dukeofyork.txt
# * /ab*c/ matches abc or abbbbbbbbc or ac
sed 's/e./zzz/g' dukeofyork.txt
sed 's/t.*/ZOO/g' dukeofyork.txt
# /(ab)*c/ matches abababababc but not abbbbbbbbbc
# & matches input 1 and duplicates
sed 's/the/(&)/g' dukeofyork.txt
#\n means the nth value
sed 's/\(they\)\(were\)/\2\1/g' dukeofyork.txt