const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code
const cors = require("cors")({ origin: true });
exports.ping = functions.https.onRequest((req, res) => {
  cors(req, res, () => {
    res.status(200).send("pong");
  });
});
