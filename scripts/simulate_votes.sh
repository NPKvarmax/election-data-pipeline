#!/bin/bash
# Simulates a single random vote being cast
VOTER="VOTER-$(od -vAn -N4 -tu4 < /dev/urandom | tr -d ' ')"
CANDIDATE=$((1 + $RANDOM % 10))
STATION=$((100 + $RANDOM % 50))

docker compose exec -T postgres psql -U election_user -d election_db -c "INSERT INTO votes (voter_id, candidate_id, polling_station_id) VALUES ('$VOTER', $CANDIDATE, $STATION);"
echo "Vote cast for Candidate $CANDIDATE by $VOTER"