#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guessing_game -t --no-align -c"

echo "Enter your username: "
read NAME_USER
USER_NAME=$($PSQL "SELECT id, username, games_played, best_game FROM regites_name WHERE username='$NAME_USER'" --tuples-only --no-align)
if [[ -z $USER_NAME ]]
then
  echo "Welcome, $NAME_USER! It looks like this is your first time here."
  INSERT_NAME=$($PSQL "INSERT INTO regites_name(username, games_played, best_game) VALUES('$NAME_USER', 0, 0)")
else
  IFS="|" read ID USERNAME GAMES_PLAYED BEST_GAME <<< "$USER_NAME"
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo "Guess the secret number between 1 and 1000:"
SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))
NUMBER_OF_TRIES=0
GUESS=-1
while [[ $GUESS -ne $SECRET_NUMBER ]]
do
  read GUESS
  NUMBER_OF_TRIES=$(( $NUMBER_OF_TRIES + 1 ))
  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  fi
done
echo "You guessed it in $NUMBER_OF_TRIES tries. The secret number was $SECRET_NUMBER. Nice job!"
if [[ -z $USER_NAME ]]
then
  INSERT_GAMES_PLAYED=$($PSQL "UPDATE regites_name SET games_played=1, best_game=$NUMBER_OF_TRIES WHERE username='$NAME_USER'")
else
  if [[ -z $BEST_GAME || $NUMBER_OF_TRIES -lt $BEST_GAME ]]
  then
    UPDATE_BEST_GAME=$($PSQL "UPDATE regites_name SET best_game=$NUMBER_OF_TRIES WHERE username='$NAME_USER'")
  fi
  UPDATE_GAMES_PLAYED=$($PSQL "UPDATE regites_name SET games_played=games_played+1 WHERE username='$NAME_USER'")
fi
exit 0
