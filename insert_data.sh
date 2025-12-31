#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
UPDATE_TEAM () {
  # $1 <- Team name
  TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$1'")
  # if not found
  if [[ -z $TEAM_ID ]]; then
    # insert team into the database
    INSERT_TEAM_RESULT=$($PSQL "INSERT INTO teams (name) VALUES ('$1')")
    TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$1'")
  fi
  # return team id
  echo $TEAM_ID
}

ADD_EACH_GAME () {
  # Year - Round - Winner - Opponent - Winner goals - Opponent goals
  #  $1.    $2.      $3.       $4.          $5.             $6. 

  # get the teams' ids
  WINNER_ID=$(UPDATE_TEAM "$3")
  OPPONENT_ID=$(UPDATE_TEAM "$4")

  # insert each game into the database
  INSERT_GAME_RESULT=$($PSQL "INSERT INTO games (year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES ($1, '$2', $WINNER_ID, $OPPONENT_ID, $5, $6)")
  echo "In $1, $3 competed with $4 and $3 won by $5 - $6 in round $2."
}

PROCESS_CSV_FILE () {
  # $1 <- file name
  # truncate all data
  TRUNCATE_ALL_RESULT=$($PSQL "TRUNCATE teams, games")
  cat $1 | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS; do
    if [[ $YEAR != "year" ]]; then
      ADD_EACH_GAME "$YEAR" "$ROUND" "$WINNER" "$OPPONENT" "$WINNER_GOALS" "$OPPONENT_GOALS"
    fi
  done
}

PROCESS_CSV_FILE games.csv
