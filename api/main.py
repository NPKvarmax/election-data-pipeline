from fastapi import FastAPI
import clickhouse_connect

app = FastAPI(title="Live Election Dashboard API")
client = clickhouse_connect.get_client(host='localhost', port=8123, username='default', password='')

@app.get("/api/v1/live-results")
def get_live_results():
    query = """
        SELECT candidate_id, COUNT(*) as total_votes 
        FROM election_analytics 
        GROUP BY candidate_id 
        ORDER BY total_votes DESC
    """
    result = client.query(query)
    
    # Format the data for the frontend React application
    data = [{"candidate_id": row[0], "votes": row[1]} for row in result.result_rows]
    return {"status": "success", "data": data}
