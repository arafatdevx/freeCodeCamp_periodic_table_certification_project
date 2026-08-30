#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
if [[ -z $1 ]]
then 
  echo "Please provide an element as an argument."
  else
  if [[ $1 =~ ^[0-9]+$ ]]
  then
      ELEMENT_DATA="$($PSQL "SELECT e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
      FROM elements e
      INNER JOIN properties p USING(atomic_number)
      INNER JOIN types t USING(type_id)
      WHERE e.atomic_number=$1;")"
  else
      ELEMENT_DATA="$($PSQL "SELECT e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
      FROM elements e
      INNER JOIN properties p USING(atomic_number)
      INNER JOIN types t USING(type_id)
      WHERE e.symbol='$1' OR e.name='$1';")"
  fi
  if [[ -z $ELEMENT_DATA ]]
  then 
    echo "I could not find that element in the database."
  else
    echo "$ELEMENT_DATA" | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    done
  fi
fi