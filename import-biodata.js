const fs = require("fs");
const path = require("path");
const csv = require("csv-parser");
const bcrypt = require("bcrypt");
const db = require("./db");

const CSV_FILE = path.join(
    __dirname,
    "..",
    "biodata_processing",
    "biodata_29_processed.csv"
);

const participants = [];

console.log("📂 Reading biodata CSV...");

fs.createReadStream(CSV_FILE)
    .pipe(csv())
    .on("data", (row) => {
        participants.push(row);
    })
    .on("end", async () => {

        console.log(`✅ Loaded ${participants.length} records`);

        try {

            for (const person of participants) {

                if (!person.name) {
                    console.log(
                        "⚠️ Skipping record without name:",
                        person.source_file
                    );

                    continue;
                }

                /*
                ==========================================
                1. HASH PASSWORD
                ==========================================
                */

                const passwordHash =
                    await bcrypt.hash(
                        person.challenge_password,
                        10
                    );


                /*
                ==========================================
                2. INSERT PARTICIPANT
                ==========================================
                */

                const participantSql = `
                    INSERT INTO participants
                    (
                        participant_name,
                        username,
                        password_hash,
                        challenge_id,
                        attempt_count,
                        status
                    )
                    VALUES (?, ?, ?, ?, 0, 'ACTIVE')
                `;

                const participantValues = [
                    person.name,
                    person.username,
                    passwordHash,
                    person.challenge_id
                ];

                const participantResult =
                    await query(
                        participantSql,
                        participantValues
                    );

                const participantId =
                    participantResult.insertId;


                /*
                ==========================================
                3. INSERT BIODATA
                ==========================================
                */

                const biodataSql = `
                    INSERT INTO biodata
                    (
                        participant_id,
                        position_desired,
                        biodata_name,
                        city_address,
                        email,
                        date_of_birth,
                        college,
                        degree_received,
                        special_skills
                    )
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
                `;

                const biodataValues = [
                    participantId,
                    person.position || null,
                    person.name || null,
                    person.city || null,
                    person.email || null,
                    convertDate(person.dob),
                    person.college || null,
                    person.degree || null,
                    person.skills || null
                ];

                await query(
                    biodataSql,
                    biodataValues
                );


                /*
                ==========================================
                SUCCESS
                ==========================================
                */

                console.log(
                    `✅ ${person.challenge_id} | ${person.name}`
                );
            }


            console.log("");
            console.log("=================================");
            console.log("🎉 BIODATA IMPORT COMPLETED");
            console.log("=================================");


            /*
            ==========================================
            VERIFY
            ==========================================
            */

            const participantsCount =
                await query(
                    "SELECT COUNT(*) AS total FROM participants"
                );

            const biodataCount =
                await query(
                    "SELECT COUNT(*) AS total FROM biodata"
                );

            console.log(
                `Participants: ${participantsCount[0].total}`
            );

            console.log(
                `Biodata: ${biodataCount[0].total}`
            );

            process.exit(0);

        } catch (error) {

            console.error("");
            console.error("❌ IMPORT FAILED");
            console.error(error);

            process.exit(1);
        }
    });


/*
==========================================
MYSQL PROMISE WRAPPER
==========================================
*/

function query(sql, values = []) {

    return new Promise((resolve, reject) => {

        db.query(
            sql,
            values,
            (error, results) => {

                if (error) {
                    reject(error);
                } else {
                    resolve(results);
                }

            }
        );

    });
}


/*
==========================================
DATE CONVERSION
==========================================
*/

function convertDate(value) {

    if (!value) {
        return null;
    }

    const date = new Date(value);

    if (isNaN(date.getTime())) {
        return null;
    }

    return date
        .toISOString()
        .split("T")[0];
}