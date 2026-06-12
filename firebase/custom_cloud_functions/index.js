const admin = require("firebase-admin/app");
admin.initializeApp();

const getUserNotifications = require("./get_user_notifications.js");
exports.getUserNotifications = getUserNotifications.getUserNotifications;
const ping = require("./ping.js");
exports.ping = ping.ping;
