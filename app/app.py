from flask import Flask, render_template
app = Flask(__name__)

@app.route("/")
def home():
    return render_template("index.html")

if __name__ == "__main__":
    # listen on 0.0.0.0 so container host can access it
    app.run(host="0.0.0.0", port=5000)
