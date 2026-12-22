from flask import Flask, jsonify, send_from_directory
import datetime

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        "message": "DevSecOps Pipeline Demo App",
        "status": "running",
        "timestamp": str(datetime.datetime.now())
    })

@app.route('/health')
def health():
    return jsonify({"status": "healthy"}), 200

@app.route('/version')
def version():
    return jsonify({"version": "1.0.0"})

# Vulnerability Dashboard
@app.route('/dashboard/')
@app.route('/dashboard')
def dashboard():
    return send_from_directory('dashboard', 'index.html')

# Trivy Scan History
@app.route('/history/scan-history.json')
def scan_history():
    return send_from_directory('history', 'scan-history.json')

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
