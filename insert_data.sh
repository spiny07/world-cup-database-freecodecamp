#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo $($PSQL "TRUNCATE teams, games")
# Reading the games.csv file
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # Eliminatting the header
  if [[ $YEAR != "year" ]]
  then
    # Checking is the winner team name already exist or not
    TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER' " )
    # if the winner team name is not there 
    if [[ -z $TEAM_ID ]]
    then
      # Inserting the winner team name
      INSERT_TEAM_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')" )
      if [[ $INSERT_TEAM_RESULT = "INSERT 0 1" ]]
      then
        echo "Inserted into teams, $WINNER."
      fi
    fi


    # Checking is the opponent team name already exist or not
    TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT' " )
    # If opponent team name is not there
    if [[ -z $TEAM_ID ]]
    then
      # Inserting the opponet team name
      INSERT_TEAM_RESULT=$($PSQL "INSERT INTO teams(name)  VALUES('$OPPONENT') " )
      if [[ $INSERT_TEAM_RESULT = "INSERT 0 1" ]]
      then
      echo "Inserted into teams, $OPPONENT."
      fi
    fi

    #echo "$TEAM_ID"
    WTEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER' " )
    OTEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT' " )
    INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES('$YEAR', '$ROUND', $WTEAM_ID, $OTEAM_ID, $WINNER_GOALS, $OPPONENT_GOALS)" )
    if [[ $INSERT_GAME_RESULT = "INSERT 0 1" ]]
    then
    echo "Inserted into games, $YEAR, $ROUND, $WTEAM_ID, $OTEAM_ID, $WINNER_GOALS, $OPPONENT_GOALS."
    fi
  fi
done

#INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES('$YEAR', '$ROUND', $TEAM_ID, $TEAM_ID, '$WINNER_GOALS', '$OPPONENT_GOALS')" )
