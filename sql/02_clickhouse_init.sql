CREATE TABLE kafka_votes_queue (
    message String
) ENGINE = Kafka('kafka:29092', 'election_server.public.votes', 'clickhouse_consumer_group', 'JSONAsString');

CREATE TABLE election_analytics (
    id Int32,
    voter_id String,
    candidate_id Int32,
    polling_station_id Int32
) ENGINE = MergeTree()
ORDER BY (candidate_id, polling_station_id);

CREATE MATERIALIZED VIEW mv_votes_to_analytics TO election_analytics AS
SELECT
    JSONExtractInt(message, 'payload', 'after', 'id') AS id,
    JSONExtractString(message, 'payload', 'after', 'voter_id') AS voter_id,
    JSONExtractInt(message, 'payload', 'after', 'candidate_id') AS candidate_id,
    JSONExtractInt(message, 'payload', 'after', 'polling_station_id') AS polling_station_id
FROM kafka_votes_queue
WHERE JSONExtractString(message, 'payload', 'op') != 'd';