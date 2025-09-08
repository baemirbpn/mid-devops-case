from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route('/')
def index():
    return 'hello\n', 200

@app.route('/health')
def health():
    unhealthy_flag = '/tmp/unhealthy'
    if os.path.exists(unhealthy_flag):
        return 'FAIL\n', 500
    return 'OK\n', 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
