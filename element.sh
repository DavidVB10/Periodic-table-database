#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

# if no input is provided
if [[ -z $1 ]]
then
	echo "Please provide an element as an argument."
	exit
fi

# if input is the atomic number
if [[ $1 =~ ^[0-9]+$ ]]
then
	ATOMIC_NUMBER=$1
	# check if element exists
	ELEMENT_EXISTS="$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number=$ATOMIC_NUMBER")"
	if [[ -z $ELEMENT_EXISTS ]]
	then
		echo "I could not find that element in the database."
		exit
	fi
	# asign symbol and name
	$PSQL "SELECT e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius \
FROM types as t FULL JOIN properties as p USING (type_id) FULL JOIN elements as e USING (atomic_number) WHERE \
atomic_number=$ATOMIC_NUMBER" | while IFS="|" read ELEMENT_SYMBOL ELEMENT_NAME ELEMENT_TYPE ATOMIC_MASS \
MELTING_POINT BOILING_POINT
	do
		echo "The element with atomic number $ATOMIC_NUMBER is $ELEMENT_NAME ($ELEMENT_SYMBOL). It's a \
$ELEMENT_TYPE, with a mass of $ATOMIC_MASS amu. $ELEMENT_NAME has a melting point of $MELTING_POINT \
celsius and a boiling point of $BOILING_POINT celsius."
	done
# if input is the atomic symbol
elif [[ $1 =~ ^[A-Z][a-z]{0,1}$ ]]
then
	ELEMENT_SYMBOL=$1
	# check if element exists
	ELEMENT_EXISTS="$($PSQL "SELECT symbol FROM elements WHERE symbol='$ELEMENT_SYMBOL'")"
	if [[ -z $ELEMENT_EXISTS ]]
	then
		echo "I could not find that element in the database."
		exit
	fi
	# asign atomic_number and symbol
	$PSQL "SELECT e.atomic_number, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius \
FROM types as t FULL JOIN properties as p USING (type_id) FULL JOIN elements as e USING (atomic_number) WHERE \
symbol='$ELEMENT_SYMBOL'" | while IFS="|" read ATOMIC_NUMBER ELEMENT_NAME ELEMENT_TYPE ATOMIC_MASS \
MELTING_POINT BOILING_POINT
	do
		echo "The element with atomic number $ATOMIC_NUMBER is $ELEMENT_NAME ($ELEMENT_SYMBOL). It's a \
$ELEMENT_TYPE, with a mass of $ATOMIC_MASS amu. $ELEMENT_NAME has a melting point of $MELTING_POINT \
celsius and a boiling point of $BOILING_POINT celsius."
	done
# if input is the atomic name
elif [[ $1 =~ ^[A-Z][a-z]+$ ]]
then
	ELEMENT_NAME=$1
	# check if element exists
	ELEMENT_EXISTS="$($PSQL "SELECT name FROM elements WHERE name='$ELEMENT_NAME'")"
	if [[ -z $ELEMENT_EXISTS ]]
	then
		echo "I could not find that element in the database."
		exit
	fi
	# asign atomic_number and symbol
	$PSQL "SELECT e.atomic_number, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius \
FROM types as t FULL JOIN properties as p USING (type_id) FULL JOIN elements as e USING (atomic_number) WHERE \
name='$ELEMENT_NAME'" | while IFS="|" read ATOMIC_NUMBER ELEMENT_SYMBOL ELEMENT_TYPE ATOMIC_MASS \
MELTING_POINT BOILING_POINT
	do
		echo "The element with atomic number $ATOMIC_NUMBER is $ELEMENT_NAME ($ELEMENT_SYMBOL). It's a \
$ELEMENT_TYPE, with a mass of $ATOMIC_MASS amu. $ELEMENT_NAME has a melting point of $MELTING_POINT \
celsius and a boiling point of $BOILING_POINT celsius."
	done
else
	echo "I could not find that element in the database."
fi

