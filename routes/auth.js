const express = require("express");
const crypto = require("crypto");
const bcrypt = require("bcrypt");

const router = express.Router();

const db = require("../db");


/* ==========================================
   START CHALLENGE
   Called immediately when Page 1 opens
========================================== */

router.post("/challenge/start", (req, res) => {

    const token = crypto.randomUUID();

    const sql = `
        INSERT INTO challenge_sessions
        (
            session_token,
            started_at
        )
        VALUES (?, NOW())
    `;

    db.query(
        sql,
        [token],
        (err) => {

            if (err) {

                console.error(
                    "Challenge start error:",
                    err
                );

                return res.status(500).json({
                    success: false,
                    message:
                        "Unable to start challenge"
                });
            }

            /*
             * Get the exact database start time.
             */

            db.query(
                `
                SELECT started_at
                FROM challenge_sessions
                WHERE session_token = ?
                `,
                [token],
                (timeErr, results) => {

                    if (timeErr) {

                        console.error(
                            "Start time error:",
                            timeErr
                        );

                        return res.status(500).json({
                            success: false,
                            message:
                                "Unable to get challenge time"
                        });
                    }

                    res.json({

                        success: true,

                        session_token: token,

                        challenge: {

                            duration_minutes: 30,

                            started_at:
                                results[0].started_at

                        }

                    });

                }
            );

        }
    );

});


/* ==========================================
   GET EXISTING CHALLENGE SESSION

   Used when participant refreshes/reopens
   the same browser.
========================================== */

router.get(
    "/challenge/session/:token",
    (req, res) => {

        const token =
            req.params.token;

        db.query(
            `
            SELECT
                session_token,
                started_at,
                username,
                completed
            FROM challenge_sessions
            WHERE session_token = ?
            `,
            [token],
            (err, results) => {

                if (err) {

                    console.error(err);

                    return res.status(500).json({
                        success: false,
                        message:
                            "Database error"
                    });
                }


                if (results.length === 0) {

                    return res.status(404).json({
                        success: false,
                        message:
                            "Challenge session not found"
                    });
                }


                res.json({

                    success: true,

                    challenge: {

                        duration_minutes: 30,

                        started_at:
                            results[0].started_at,

                        username:
                            results[0].username,

                        completed:
                            results[0].completed

                    }

                });

            }
        );

    }
);


/* ==========================================
   LOGIN
========================================== */

router.post("/login", (req, res) => {

    const {
        username,
        password,
        session_token
    } = req.body;


    if (
        !username ||
        !password ||
        !session_token
    ) {

        return res.status(400).json({

            success: false,

            message:
                "Username, password and challenge session are required"

        });

    }


    /* =======================================
       FIND ACTIVE SESSION
    ======================================= */

    db.query(
        `
        SELECT
            id,
            started_at,
            completed
        FROM challenge_sessions
        WHERE session_token = ?
        `,
        [session_token],
        (sessionErr, sessionResults) => {

            if (sessionErr) {

                console.error(sessionErr);

                return res.status(500).json({
                    success: false,
                    message:
                        "Server error"
                });
            }


            if (sessionResults.length === 0) {

                return res.status(400).json({

                    success: false,

                    message:
                        "Challenge session expired or invalid"

                });

            }


            const challengeSession =
                sessionResults[0];


            if (
                challengeSession.completed
            ) {

                return res.status(400).json({

                    success: false,

                    message:
                        "Challenge already completed"

                });

            }


            /* =================================
               FIND PARTICIPANT
            ================================= */

            db.query(
                `
                SELECT
                    id,
                    participant_name,
                    username,
                    password_hash,
                    challenge_id,
                    status,
                    attempt_count
                FROM participants
                WHERE username = ?
                `,
                [username],
                async (
                    participantErr,
                    results
                ) => {

                    if (participantErr) {

                        console.error(
                            participantErr
                        );

                        return res.status(500).json({
                            success: false,
                            message:
                                "Database error"
                        });
                    }


                    if (results.length === 0) {

                        return res.status(401).json({

                            success: false,

                            message:
                                "Invalid username or password"

                        });

                    }


                    const participant =
                        results[0];


                    try {

                        const passwordMatch =
                            await bcrypt.compare(
                                password,
                                participant.password_hash
                            );


                        /* ==========================
                           RECORD ATTEMPT
                        ========================== */

                        db.query(
                            `
                            INSERT INTO login_attempts
                            (
                                participant_id,
                                username_attempted,
                                success
                            )
                            VALUES (?, ?, ?)
                            `,
                            [
                                participant.id,
                                username,
                                passwordMatch
                            ],
                            (attemptErr) => {

                                if (attemptErr) {

                                    console.error(
                                        "Attempt logging error:",
                                        attemptErr
                                    );

                                }

                            }
                        );


                        /* ==========================
                           WRONG CREDENTIALS
                        ========================== */

                        if (!passwordMatch) {

                            db.query(
                                `
                                UPDATE participants
                                SET attempt_count =
                                    attempt_count + 1
                                WHERE id = ?
                                `,
                                [participant.id]
                            );


                            return res.status(401).json({

                                success: false,

                                message:
                                    "Invalid username or password"

                            });

                        }


                        /* ==========================
                           CORRECT CREDENTIALS
                        ========================== */

                        db.query(
                            `
                            UPDATE challenge_sessions
                            SET
                                username = ?,
                                completed = 1
                            WHERE session_token = ?
                            `,
                            [
                                username,
                                session_token
                            ]
                        );


                        return res.json({

                            success: true,

                            message:
                                "Challenge completed!",

                            participant: {

                                id:
                                    participant.id,

                                name:
                                    participant.participant_name,

                                username:
                                    participant.username,

                                challenge_id:
                                    participant.challenge_id

                            },

                            challenge: {

                                duration_minutes: 30,

                                started_at:
                                    challengeSession.started_at

                            }

                        });

                    } catch (error) {

                        console.error(
                            "Authentication error:",
                            error
                        );

                        return res.status(500).json({

                            success: false,

                            message:
                                "Authentication error"

                        });

                    }

                }
            );

        }
    );

});


module.exports = router;