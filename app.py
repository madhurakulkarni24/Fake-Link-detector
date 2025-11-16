"""
Flask Web Application for Fake Message and Link Detection
Modern web interface for the AI detection system
"""

from flask import Flask, render_template, request, jsonify
from fake_detector import FakeDetector
import os

app = Flask(__name__)
app.config['SECRET_KEY'] = 'fake-detection-secret-key-2024'

# Initialize detector
detector = FakeDetector()

@app.route('/')
def index():
    """Main page"""
    return render_template('index.html')

@app.route('/detect/url', methods=['POST'])
def detect_url():
    """API endpoint for URL detection"""
    try:
        data = request.get_json()
        url = data.get('url', '').strip()
        
        if not url:
            return jsonify({
                'success': False,
                'error': 'URL is required'
            }), 400
        
        # Detect using AI
        result = detector.detect_url(url)
        
        return jsonify({
            'success': True,
            'is_fake': result['is_fake'],
            'confidence': round(result['confidence'] * 100, 2),
            'reasons': result['reasons'],
            'url': url
        })
    except Exception as e:
        return jsonify({
            'success': False,
            'error': str(e)
        }), 500

@app.route('/detect/message', methods=['POST'])
def detect_message():
    """API endpoint for message detection"""
    try:
        data = request.get_json()
        message = data.get('message', '').strip()
        
        if not message:
            return jsonify({
                'success': False,
                'error': 'Message is required'
            }), 400
        
        # Detect using AI
        result = detector.detect_message(message)
        
        return jsonify({
            'success': True,
            'is_fake': result['is_fake'],
            'confidence': round(result['confidence'] * 100, 2),
            'reasons': result['reasons'],
            'message': message
        })
    except Exception as e:
        return jsonify({
            'success': False,
            'error': str(e)
        }), 500

if __name__ == '__main__':
    # Check if models exist
    if not os.path.exists('models/url_model.pkl'):
        print("Warning: Models not found. Please run 'python train_models.py' first.")
    
    app.run(debug=True, host='0.0.0.0', port=5000)
