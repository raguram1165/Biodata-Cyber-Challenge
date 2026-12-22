/* =========================================
   ELEMENTS
========================================= */

const canvas =
    document.getElementById(
        "particleCanvas"
    );

const ctx =
    canvas.getContext("2d");


const lotusVideo =
    document.getElementById(
        "lotusBloomVideo"
    );


const butterfly =
    document.getElementById(
        "butterflyFlight"
    );


/* =========================================
   SETTINGS
========================================= */

const SESSION_KEY =
    "cyber_bio_challenge_session";


/*
 * How long Page 2 stays visible
 * before starting the next batch.
 *
 * 10 seconds.
 */

const NEXT_BATCH_DELAY =
    10000;


/* =========================================
   CANVAS
========================================= */

function resizeCanvas() {

    canvas.width =
        window.innerWidth;

    canvas.height =
        window.innerHeight;
}


resizeCanvas();


window.addEventListener(
    "resize",
    resizeCanvas
);


/* =========================================
   PARTICLES
========================================= */

let particles = [];


/* =========================================
   CREATE EXPLOSION
========================================= */

function createExplosion() {

    const centerX =
        window.innerWidth / 2;


    const centerY =
        window.innerHeight * 0.38;


    /* Main burst */

    for (
        let i = 0;
        i < 350;
        i++
    ) {

        const angle =
            Math.random() *
            Math.PI *
            2;


        const speed =
            2 +
            Math.random() *
            12;


        particles.push({

            x: centerX,

            y: centerY,

            vx:
                Math.cos(angle) *
                speed,

            vy:
                Math.sin(angle) *
                speed,

            size:
                1 +
                Math.random() *
                5,

            life:
                70 +
                Math.random() *
                100,

            maxLife: 170,

            gravity:
                0.03 +
                Math.random() *
                0.05,

            type:
                Math.random() > 0.5
                    ? "spark"
                    : "glitter",

            color:
                Math.random() > 0.5
                    ? "#ffd700"
                    : "#ff3030"
        });
    }


    /* Floating glitter */

    for (
        let i = 0;
        i < 150;
        i++
    ) {

        const angle =
            Math.random() *
            Math.PI *
            2;


        const distance =
            50 +
            Math.random() *
            220;


        particles.push({

            x:
                centerX +
                Math.cos(angle) *
                distance,

            y:
                centerY +
                Math.sin(angle) *
                distance,

            vx:
                (Math.random() - 0.5) *
                2,

            vy:
                -1 -
                Math.random() *
                2,

            size:
                1 +
                Math.random() *
                3,

            life:
                100 +
                Math.random() *
                150,

            maxLife: 250,

            gravity: 0.005,

            type: "glitter",

            color:
                Math.random() > 0.6
                    ? "#ffffff"
                    : "#ffd700"
        });
    }
}


/* =========================================
   DRAW SPARK
========================================= */

function drawSpark(
    x,
    y,
    size,
    color
) {

    ctx.beginPath();


    ctx.moveTo(
        x - size,
        y
    );


    ctx.lineTo(
        x + size,
        y
    );


    ctx.moveTo(
        x,
        y - size
    );


    ctx.lineTo(
        x,
        y + size
    );


    ctx.strokeStyle =
        color;


    ctx.lineWidth =
        1.5;


    ctx.stroke();
}


/* =========================================
   PARTICLE ANIMATION
========================================= */

function animateParticles() {

    ctx.clearRect(
        0,
        0,
        canvas.width,
        canvas.height
    );


    for (
        let i =
            particles.length - 1;

        i >= 0;

        i--
    ) {

        const particle =
            particles[i];


        particle.x +=
            particle.vx;


        particle.y +=
            particle.vy;


        particle.vy +=
            particle.gravity;


        particle.vx *=
            0.985;


        particle.life--;


        if (
            particle.life <= 0
        ) {

            particles.splice(
                i,
                1
            );

            continue;
        }


        const alpha =
            particle.life /
            particle.maxLife;


        ctx.save();


        ctx.globalAlpha =
            alpha;


        ctx.shadowBlur =
            18;


        ctx.shadowColor =
            particle.color;


        if (
            particle.type ===
            "spark"
        ) {

            drawSpark(
                particle.x,
                particle.y,
                particle.size * 2,
                particle.color
            );

        } else {

            ctx.beginPath();


            ctx.arc(
                particle.x,
                particle.y,
                particle.size,
                0,
                Math.PI * 2
            );


            ctx.fillStyle =
                particle.color;


            ctx.fill();
        }


        ctx.restore();
    }


    requestAnimationFrame(
        animateParticles
    );
}


animateParticles();


/* =========================================
   SCREEN FLASH
========================================= */

function screenFlash() {

    const flash =
        document.createElement(
            "div"
        );


    flash.style.position =
        "fixed";


    flash.style.inset =
        "0";


    flash.style.background =
        "radial-gradient(circle, rgba(255,215,0,0.85), rgba(255,0,0,0.25), transparent 70%)";


    flash.style.zIndex =
        "100";


    flash.style.pointerEvents =
        "none";


    flash.style.opacity =
        "1";


    flash.style.transition =
        "opacity 0.7s ease";


    document.body.appendChild(
        flash
    );


    requestAnimationFrame(
        () => {

            flash.style.opacity =
                "0";
        }
    );


    setTimeout(
        () => {

            flash.remove();

        },
        800
    );
}


/* =========================================
   START LOTUS
========================================= */

function startLotusBloom() {

    if (!lotusVideo) {

        console.error(
            "❌ Lotus video not found"
        );

        return;
    }


    console.log(
        "🌸 Lotus bloom starting..."
    );


    lotusVideo.currentTime =
        0;


    lotusVideo.playbackRate =
        1.15;


    lotusVideo.classList.add(
        "blooming"
    );


    const playPromise =
        lotusVideo.play();


    if (
        playPromise !==
        undefined
    ) {

        playPromise.catch(
            error => {

                console.error(
                    "❌ Lotus video could not play:",
                    error
                );
            }
        );
    }
}


/* =========================================
   START BUTTERFLY JOURNEY
========================================= */

function startButterflyJourney() {

    if (!butterfly) {

        console.error(
            "❌ Butterfly not found"
        );

        return;
    }


    console.log(
        "🦋 Lotus is fully bloomed."
    );


    console.log(
        "🦋 Butterfly starting journey..."
    );


    butterfly.classList.remove(
        "butterfly-hidden"
    );


    butterfly.classList.add(
        "butterfly-journey"
    );
}


/* =========================================
   BUTTERFLY HITS LOTUS
========================================= */

function butterflyHitsLotus() {

    console.log(
        "🦋💥 Butterfly hit the lotus!"
    );


    screenFlash();


    createExplosion();


    setTimeout(
        () => {

            createExplosion();

        },
        180
    );


    setTimeout(
        () => {

            createExplosion();

        },
        400
    );


    setTimeout(
        () => {

            createExplosion();

        },
        700
    );


    lotusVideo.classList.add(
        "impact"
    );
}


/* =========================================
   START NEXT BATCH
========================================= */

function startNextBatch() {

    console.log(
        "🔄 Starting next challenge batch..."
    );


    /*
     * IMPORTANT:
     *
     * The previous challenge is already
     * completed in the database.
     *
     * Remove its browser session so Page 1
     * creates a NEW challenge session.
     */

    localStorage.removeItem(
        SESSION_KEY
    );


    /*
     * Go back to Page 1.
     *
     * Change index.html only if your
     * Page 1 has a different filename.
     */

    window.location.replace(
        "index.html"
    );
}


/* =========================================
   LOTUS VIDEO FINISHED
========================================= */

if (lotusVideo) {

    lotusVideo.addEventListener(
        "ended",
        () => {

            console.log(
                "🌸🌸🌸 LOTUS FULLY BLOOMED 🌸🌸🌸"
            );


            lotusVideo.classList.remove(
                "blooming"
            );


            lotusVideo.classList.add(
                "bloomed"
            );


            setTimeout(
                () => {

                    startButterflyJourney();

                },
                300
            );
        }
    );


    lotusVideo.addEventListener(
        "error",
        () => {

            console.error(
                "❌ Lotus video failed to load."
            );


            console.error(
                "Make sure lotus_bloom_clean.mp4 is inside frontend/"
            );
        }
    );
}


/* =========================================
   BUTTERFLY FINISHED FLIGHT
========================================= */

if (butterfly) {

    butterfly.addEventListener(
        "animationend",
        event => {

            if (
                event.animationName !==
                "butterflyJourney"
            ) {

                return;
            }


            butterflyHitsLotus();
        },
        {
            once: true
        }
    );
}


/* =========================================
   START CELEBRATION
========================================= */

window.addEventListener(
    "load",
    () => {

        console.log(
            "🚀 Celebration sequence started"
        );


        /*
         * Start lotus.
         */

        setTimeout(
            () => {

                startLotusBloom();

            },
            700
        );


        /*
         * After 10 seconds,
         * return to Page 1.
         */

        setTimeout(
            () => {

                startNextBatch();

            },
            NEXT_BATCH_DELAY
        );
    }
);