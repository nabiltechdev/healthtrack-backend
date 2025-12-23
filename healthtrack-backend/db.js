const mysql = require("mysql2");

const db = mysql.createConnection({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  port: process.env.DB_PORT || 3306,
});

console.log("🔌 Attempting DB connection...");
console.log("Host:", process.env.DB_HOST);
console.log("User:", process.env.DB_USER);
console.log("Database:", process.env.DB_NAME);

db.connect((err) => {
  if (err) {
    console.error("❌ DB Connection Failed:", err.message);
    return;
  }
  console.log("✅ MySQL connected successfully");
});

module.exports = db;
