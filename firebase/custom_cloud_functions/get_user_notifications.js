const functions = require("firebase-functions");
const admin = require("firebase-admin");
const { Filter } = require("firebase-admin/firestore");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.getUserNotifications = functions
  .region("us-central1")
  .https.onRequest((req, res) => {
    const cors = require("cors")({ origin: true });
    cors(req, res, async () => {
      try {
        const page = parseInt(req.query.page) || 1; // Default to page 1 if not provided
        const limit = 10; // You can make this dynamic if needed
        const offset = (page - 1) * limit;
        const notificationsSnapshot = await admin
          .firestore()
          .collection("ff_push_notifications")
          .where("status", "==", "succeeded")
          .orderBy("timestamp", "desc")
          .offset(offset)
          .limit(limit)
          .get();

        const notifications = [];
        notificationsSnapshot.forEach((doc) => {
          const data = doc.data();
          // Filter: only include if 'users_refs' does NOT exist
          if (!("user_refs" in data)) {
            notifications.push({
              id: doc.id,
              ...data,
            });
          }
        });

        function formatDate(timestamp) {
          const date = new Date(timestamp._seconds * 1000);
          const yyyy = date.getFullYear();
          const mm = String(date.getMonth() + 1).padStart(2, "0");
          const dd = String(date.getDate()).padStart(2, "0");
          return `${yyyy}-${mm}-${dd}`;
        }

        function groupNotificationsByDate(notifications) {
          const grouped = {};

          notifications.forEach((notification) => {
            const dateKey = formatDate(notification.timestamp);
            if (!grouped[dateKey]) {
              grouped[dateKey] = [];
            }
            grouped[dateKey].push(notification);
          });

          // Convert grouped object into desired array format
          return Object.entries(grouped).map(([date, list]) => ({
            date,
            list,
          }));
        }
        const groupedNotifications = groupNotificationsByDate(notifications);
        res.status(200).send(groupedNotifications);
      } catch (error) {
        console.error(error);
        res.status(500).send({ error: error.message });
      }
    });
  });
