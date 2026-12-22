const loginForm =
    document.getElementById("loginForm");

const usernameInput =
    document.getElementById("username");

const passwordInput =
    document.getElementById("password");

const loginButton =
    document.getElementById("loginButton");

const message =
    document.getElementById("message");

const statusText =
    document.getElementById("statusText");

const attemptCount =
    document.getElementById("attemptCount");

const timer =
    document.getElementById("timer");

const timerDisplay =
    document.getElementById("timerDisplay");


/* ==========================================
   SETTINGS
========================================== */

const CHALLENGE_DURATION =
    30 * 60 * 1000; // 30 minutes

const SESSION_KEY =
    "cyber_bio_challenge_session";


let attempts = 0;
let timerInterval = null;
let challengeCompleted = false;
let timeRemaining = 0;


/* ==========================================
   TIMER
========================================== */

function startTimer(startedAt) {

    console.log(
        "CHALLENGE START:",
        startedAt
    );

    clearInterval(timerInterval);

    const startTime =
        new Date(startedAt).getTime();

    if (isNaN(startTime)) {

        console.error(
            "Invalid start time:",
            startedAt
        );

        timerDisplay.textContent =
            "30:00";

        return;
    }


    function updateTimer() {

        if (challengeCompleted) {

            clearInterval(
                timerInterval
            );

            return;
        }


        const remaining =
            CHALLENGE_DURATION -
            (
                Date.now() -
                startTime
            );


        timeRemaining =
            remaining;


        /* ==================================
           TIMER EXPIRED
        ================================== */

        if (remaining <= 0) {

            clearInterval(
                timerInterval
            );

            timeRemaining = 0;

            timerDisplay.textContent =
                "00:00";

            statusText.textContent =
                "TIME EXPIRED";

            message.textContent =
                "⏰ CHALLENGE TIME EXPIRED";

            message.className =
                "message error";

            usernameInput.disabled =
                true;

            passwordInput.disabled =
                true;

            loginButton.disabled =
                true;

            return;
        }


        /* ==================================
           DISPLAY TIMER
        ================================== */

        const totalSeconds =
            Math.floor(
                remaining / 1000
            );


        const minutes =
            Math.floor(
                totalSeconds / 60
            );


        const seconds =
            totalSeconds % 60;


        timerDisplay.textContent =
            String(minutes).padStart(2, "0") +
            ":" +
            String(seconds).padStart(2, "0");


        /* ==================================
           WARNING
        ================================== */

        if (totalSeconds <= 10 * 60) {

            timer.classList.add(
                "warning"
            );
        }


        /* ==================================
           DANGER
        ================================== */

        if (totalSeconds <= 5 * 60) {

            timer.classList.remove(
                "warning"
            );

            timer.classList.add(
                "danger"
            );
        }
    }


    updateTimer();


    timerInterval =
        setInterval(
            updateTimer,
            1000
        );
}


/* ==========================================
   START NEW CHALLENGE
========================================== */

async function startNewChallenge() {

    console.log(
        "Starting new challenge..."
    );


    try {

        /*
         * IMPORTANT:
         * Use relative URL.
         *
         * This works on Render and localhost.
         */

        const response =
            await fetch(
                "/api/challenge/start",
                {
                    method: "POST",

                    headers: {
                        "Content-Type":
                            "application/json"
                    }
                }
            );


        const data =
            await response.json();


        console.log(
            "Challenge start response:",
            data
        );


        if (!response.ok || !data.success) {

            throw new Error(
                data.message ||
                `Server returned ${response.status}`
            );
        }


        /*
         * Save new challenge session.
         */

        localStorage.setItem(
            SESSION_KEY,
            data.session_token
        );


        /*
         * Start 30-minute timer.
         */

        startTimer(
            data.challenge.started_at
        );


        statusText.textContent =
            "CHALLENGE ACTIVE";


        message.textContent =
            "";


    } catch (error) {

        console.error(
            "Challenge start error:",
            error
        );


        statusText.textContent =
            "ERROR";


        message.textContent =
            "⚠ Unable to start challenge";


        message.className =
            "message error";
    }
}


/* ==========================================
   LOAD EXISTING CHALLENGE
========================================== */

async function loadExistingChallenge(
    sessionToken
) {

    console.log(
        "Loading existing challenge..."
    );


    try {

        /*
         * IMPORTANT:
         * Relative URL for Render.
         */

        const response =
            await fetch(
                "/api/challenge/session/" +
                encodeURIComponent(
                    sessionToken
                )
            );


        /*
         * Session no longer exists.
         */

        if (!response.ok) {

            console.log(
                "Old session invalid. Starting new challenge."
            );


            localStorage.removeItem(
                SESSION_KEY
            );


            await startNewChallenge();

            return;
        }


        const data =
            await response.json();


        console.log(
            "Existing challenge:",
            data
        );


        if (
            !data.success ||
            !data.challenge ||
            !data.challenge.started_at
        ) {

            localStorage.removeItem(
                SESSION_KEY
            );


            await startNewChallenge();

            return;
        }


        /* ==================================
           ALREADY COMPLETED
        ================================== */

        if (
            data.challenge.completed
        ) {

            /*
             * Remove completed session.
             * This allows the next batch to
             * create a completely new session.
             */

            localStorage.removeItem(
                SESSION_KEY
            );


            challengeCompleted =
                true;


            statusText.textContent =
                "COMPLETED";


            timerDisplay.textContent =
                "DONE";


            usernameInput.disabled =
                true;

            passwordInput.disabled =
                true;

            loginButton.disabled =
                true;


            /*
             * Start a fresh challenge.
             */

            setTimeout(() => {

                window.location.reload();

            }, 1000);


            return;
        }


        /* ==================================
           RESUME EXISTING TIMER
        ================================== */

        startTimer(
            data.challenge.started_at
        );


        statusText.textContent =
            "CHALLENGE ACTIVE";


    } catch (error) {

        console.error(
            "Challenge loading error:",
            error
        );


        statusText.textContent =
            "ERROR";


        message.textContent =
            "⚠ Unable to connect to challenge server";


        message.className =
            "message error";
    }
}


/* ==========================================
   PAGE LOAD
========================================== */

async function initializeChallenge() {

    timerDisplay.textContent =
        "30:00";


    statusText.textContent =
        "STARTING";


    const existingSession =
        localStorage.getItem(
            SESSION_KEY
        );


    if (existingSession) {

        /*
         * Existing browser session.
         * Resume it.
         */

        await loadExistingChallenge(
            existingSession
        );

    } else {

        /*
         * New batch.
         * Start a new 30-minute session.
         */

        await startNewChallenge();
    }
}


/* ==========================================
   LOGIN
========================================== */

loginForm.addEventListener(
    "submit",
    async (event) => {

        event.preventDefault();


        const username =
            usernameInput.value.trim();


        const password =
            passwordInput.value;


        if (
            !username ||
            !password
        ) {

            return;
        }


        /*
         * Don't allow login after timer expires.
         */

        if (
            timeRemaining <= 0
        ) {

            message.textContent =
                "⏰ Challenge time has expired";


            message.className =
                "message error";


            return;
        }


        const sessionToken =
            localStorage.getItem(
                SESSION_KEY
            );


        if (!sessionToken) {

            message.textContent =
                "⚠ Challenge session missing";


            message.className =
                "message error";


            return;
        }


        loginButton.disabled =
            true;


        loginButton.textContent =
            "AUTHENTICATING...";


        statusText.textContent =
            "PROCESSING";


        message.textContent =
            "";


        try {

            /*
             * IMPORTANT:
             * Relative URL for Render.
             */

            const response =
                await fetch(
                    "/api/login",
                    {
                        method: "POST",

                        headers: {
                            "Content-Type":
                                "application/json"
                        },

                        body:
                            JSON.stringify({

                                username:
                                    username,

                                password:
                                    password,

                                session_token:
                                    sessionToken

                            })
                    }
                );


            const data =
                await response.json();


            console.log(
                "Login response:",
                data
            );


            /* =================================
               SUCCESS
            ================================= */

            if (
                response.ok &&
                data.success
            ) {

                challengeCompleted =
                    true;


                clearInterval(
                    timerInterval
                );


                statusText.textContent =
                    "COMPLETED";


                message.textContent =
                    "✓ CHALLENGE COMPLETED — ACCESS GRANTED";


                message.className =
                    "message success";


                loginButton.textContent =
                    "COMPLETED";


                usernameInput.disabled =
                    true;


                passwordInput.disabled =
                    true;


                loginButton.disabled =
                    true;


                /*
                 * Go to Page 2.
                 *
                 * DO NOT reload here.
                 */

                setTimeout(
                    () => {

                        window.location.href =
                            "success.html";

                    },
                    1000
                );


                return;
            }


            /* =================================
               WRONG CREDENTIALS
            ================================= */

            attempts++;


            attemptCount.textContent =
                attempts;


            statusText.textContent =
                "FAILED";


            message.textContent =
                "✕ INVALID CREDENTIALS";


            message.className =
                "message error";


            loginButton.disabled =
                false;


            loginButton.textContent =
                "AUTHENTICATE";


            passwordInput.value =
                "";


            passwordInput.focus();

        } catch (error) {

            console.error(
                "Login error:",
                error
            );


            statusText.textContent =
                "ERROR";


            message.textContent =
                "⚠ Unable to connect to challenge server";


            message.className =
                "message error";


            loginButton.disabled =
                false;


            loginButton.textContent =
                "AUTHENTICATE";
        }
    }
);


/* ==========================================
   START APPLICATION
========================================== */

initializeChallenge();