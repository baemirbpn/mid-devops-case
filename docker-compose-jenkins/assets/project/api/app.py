from flask import Flask, jsonify
import os
import redis

app = Flask(__name__)
r = redis.Redis(host=os.getenv("REDIS_HOST", "redis"), port=6379, decode_responses=True)

@app.route("/")
def index():
    count = r.incr("hits")
    return f"Hello from API! Hits={count}\n"

@app.route("/health")
def health():
    try:
        r.ping()
        return jsonify(status="ok"), 200
    except Exception as e:
        return jsonify(status="fail", error=str(e)), 500

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
