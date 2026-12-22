const express = require("express");
const cors = require("cors");
const path = require("path");
require("dotenv").config();

const db = require("./db");
const authRoutes = require("./routes/auth");

const app = express();

app.use(cors());
app.use(express.json());

/* ==========================================
   FRONTEND
========================================== */

app.use(express.static(path.join(__dirname, "../frontend")));


/* ==========================================
   DATABASE TEST
========================================== */

app.get("/api/test-db", (req, res) => {
    db.query("SELECT 1 AS test", (err, results) => {

        if (err) {
            console.error("Database error:", err);

            return res.status(500).json({
                success: false,
                message: "Database connection failed"
            });
        }

        res.json({
            success: true,
            message: "Database connection working",
            result: results
        });
    });
});


/* ==========================================
   API ROUTES
========================================== */

app.use("/api", authRoutes);


/* ==========================================
   FRONTEND HOMEPAGE
========================================== */

app.get("/", (req, res) => {
    res.sendFile(
        path.join(__dirname, "../frontend/index.html")
    );
});


/* ==========================================
   SERVER
========================================== */

const PORT = process.env.PORT || 5000;

app.listen(PORT, "0.0.0.0", () => {
    console.log(`🚀 Server running on port ${PORT}`);
});