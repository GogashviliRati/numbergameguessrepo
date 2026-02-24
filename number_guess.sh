#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=username -t --no-align -c"

# Ask username
echo "Enter your username:"
read USERNAME

# Check if user exists
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';" | sed 's/ //g')

if [[ -z $USER_ID ]]
then
  # New user
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username, games_played) VALUES('$USERNAME', 0);" > /dev/null
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';" | sed 's/ //g')
else
  # Existing user
  GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE user_id=$USER_ID;" | sed 's/ //g')
  BEST_GAME=$($PSQL "SELECT MIN(best_game) FROM games WHERE user_id=$USER_ID;" | sed 's/ //g')
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Generate secret number
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"

# Guess loop
while read GUESS
do
  # Validate integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  # Count guess
  GUESS_COUNT=$((GUESS_COUNT + 1))

  # Compare
  if [[ $GUESS -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    # Correct guess
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"

    # Update user stats
    GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE user_id=$USER_ID;" | sed 's/ //g')
    GAMES_PLAYED=$((GAMES_PLAYED + 1))
    $PSQL "UPDATE users SET games_played=$GAMES_PLAYED WHERE user_id=$USER_ID;" > /dev/null

    # Save game result
    $PSQL "INSERT INTO games(user_id, best_game) VALUES($USER_ID, $GUESS_COUNT);" > /dev/null

    break
  fi
done