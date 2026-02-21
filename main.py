from flask import Flask

# Create the app object
app = Flask(__name__)

# Route = what happens when someone visits "/"
@app.route("/")
def home():
    return "Hello, Flask universe!"

# Another route
@app.route("/about")
def about():
    return "This is my first Flask app running on AWS CodeBuild 🚀"

# Run the app
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)