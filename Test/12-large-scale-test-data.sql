-- ========================================
-- CollabSphere - Large Scale Test Data
-- Additional data for stress testing and performance evaluation
-- Fixed to match actual database schema
-- ========================================

-- Additional 200 Students for stress testing
INSERT IGNORE INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES
    -- Computer Science Students (50 more)
    (
        'cs.student101@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Liam Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student102@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Olivia Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student103@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Noah Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student104@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Emma Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student105@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'William Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    );
-- Continue with more CS students
INSERT IGNORE INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES (
        'cs.student106@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ava Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student107@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'James Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student108@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Isabella Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student109@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Benjamin Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student110@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Sophia Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student111@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Lucas Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student112@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Mia Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student113@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Henry White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student114@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Charlotte Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student115@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Alexander Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student116@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Amelia Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student117@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Sebastian Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student118@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Harper Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student119@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Owen Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student120@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Evelyn Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student121@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Daniel Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student122@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Abigail Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student123@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Matthew Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student124@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Emily Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student125@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Jackson Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student126@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Elizabeth Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student127@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'David White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student128@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Sofia Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student129@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Joseph Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student130@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Avery Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student131@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Samuel Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student132@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ella Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student133@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'John Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student134@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Scarlett Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student135@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Carter Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student136@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Grace Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student137@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Luke Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student138@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Chloe Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student139@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Wyatt Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student140@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Victoria Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student141@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Julian White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student142@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Penelope Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student143@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Grayson Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student144@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Layla Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student145@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Leo Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student146@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Nora Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student147@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Jayden Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student148@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Hazel Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student149@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Gabriel Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'cs.student150@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Aurora Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    );
-- Information Technology Students (50 more)
INSERT IGNORE INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES (
        'it.student051@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Adrian Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student052@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Luna Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student053@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Asher Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student054@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Stella Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student055@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Eli White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student056@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Violet Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student057@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Levi Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student058@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Nova Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student059@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Mason Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student060@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ivy Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student061@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ethan Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student062@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Willow Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student063@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Logan Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student064@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Emilia Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student065@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Hudson Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student066@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Zoe Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student067@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Axel Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student068@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Camila Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student069@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Maverick White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student070@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Aria Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student071@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Jaxon Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student072@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Genesis Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student073@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Cooper Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student074@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Serenity Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student075@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Lincoln Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student076@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Athena Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student077@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Hunter Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student078@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Adeline Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student079@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Parker Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student080@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ariana Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student081@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Connor Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student082@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Eliana Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student083@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Easton White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student084@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Elena Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student085@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Colton Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student086@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Naomi Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student087@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Carson Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student088@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Skylar Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student089@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Nolan Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student090@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Paisley Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student091@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Brayden Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student092@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Savannah Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student093@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ian Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student094@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Brooklyn Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student095@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Jordan Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student096@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Everleigh Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student097@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Jeremiah White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student098@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Kinsley Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student099@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Greyson Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'it.student100@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Allison Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    );
-- Software Engineering Students (50 more)
INSERT IGNORE INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES (
        'se.student051@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Kai Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student052@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Delilah Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student053@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Rowan Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student054@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Clara Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student055@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Finn Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student056@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Margot Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student057@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Felix Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student058@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Juniper Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student059@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Beckett Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student060@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Magnolia Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student061@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ryder White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student062@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ophelia Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student063@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Knox Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student064@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Rosalie Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student065@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Phoenix Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student066@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Daphne Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student067@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Orion Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student068@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Celeste Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student069@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Atlas Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student070@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Sage Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student071@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Zander Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student072@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Clementine Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student073@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Maddox Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student074@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Evangeline Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student075@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'River White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student076@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Marigold Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student077@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Sterling Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student078@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Wren Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student079@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Caspian Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student080@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Indigo Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student081@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Jasper Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student082@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Cordelia Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student083@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Silas Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student084@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Persephone Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student085@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Crew Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student086@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Seraphina Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student087@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Bodhi Thomas',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student088@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Lyra Jackson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student089@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Enzo White',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student090@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Calliope Harris',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student091@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Leander Martin',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student092@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Isadora Thompson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student093@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Cleo Garcia',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student094@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Thaddeus Martinez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student095@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Octavia Rodriguez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student096@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Ambrose Lopez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student097@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Beatrice Hernandez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student098@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Lysander Gonzalez',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student099@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Araminta Wilson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    ),
    (
        'se.student100@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Evander Anderson',
        'STUDENT',
        true,
        NOW(),
        NOW()
    );
-- Additional 10 Lecturers for more courses
INSERT IGNORE INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES (
        'lecturer16@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Dr. Rachel Green',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer17@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Prof. Kevin Lee',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer18@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Dr. Amanda Clark',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer19@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Prof. Steven Hall',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer20@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Dr. Jennifer Young',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer21@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Prof. Christopher King',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer22@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Dr. Michelle Wright',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer23@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Prof. Daniel Scott',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer24@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Dr. Lisa Adams',
        'LECTURER',
        true,
        NOW(),
        NOW()
    ),
    (
        'lecturer25@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Prof. Mark Baker',
        'LECTURER',
        true,
        NOW(),
        NOW()
    );

-- Additional 5 Staff Members
INSERT IGNORE INTO
    users (
        email,
        password,
        full_name,
        role,
        active,
        created_at,
        updated_at
    )
VALUES (
        'staff6@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Library Staff Manager',
        'STAFF',
        true,
        NOW(),
        NOW()
    ),
    (
        'staff7@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Facilities Staff',
        'STAFF',
        true,
        NOW(),
        NOW()
    ),
    (
        'staff8@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Security Staff',
        'STAFF',
        true,
        NOW(),
        NOW()
    ),
    (
        'staff9@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Maintenance Staff',
        'STAFF',
        true,
        NOW(),
        NOW()
    ),
    (
        'staff10@collabsphere.com',
        '$2a$10$kNjwXpBkMO7HtshNFgych.pfin.pOWWOadIvXnWXLUTI4YqOG3YRe',
        'Administrative Staff',
        'STAFF',
        true,
        NOW(),
        NOW()
    );

-- Additional 25 Classrooms for larger scale testing
INSERT IGNORE INTO
    classrooms (
        name,
        code,
        lecturer_id,
        created_at,
        updated_at
    )
VALUES (
        'Advanced Algorithms',
        'CS301-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer16@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Computer Graphics',
        'CS302-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer17@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Network Security',
        'IT301-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer18@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Distributed Systems',
        'CS303-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer19@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Human-Computer Interaction',
        'IT302-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer20@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Compiler Design',
        'CS304-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer21@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Operating Systems II',
        'CS305-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer22@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Software Testing',
        'SE301-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer23@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Game Development',
        'CS306-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer24@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Blockchain Technology',
        'IT303-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer25@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Cloud Computing',
        'IT304-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer1@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'DevOps Engineering',
        'SE302-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer2@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Internet of Things',
        'IT305-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer3@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Quantum Computing',
        'CS307-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer4@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Bioinformatics',
        'CS308-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer5@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Robotics',
        'CS309-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer6@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Virtual Reality',
        'CS310-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer7@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Big Data Analytics',
        'IT306-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer8@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Computer Vision',
        'CS311-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer9@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Natural Language Processing',
        'CS312-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer10@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Embedded Systems',
        'CS313-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer11@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Digital Signal Processing',
        'CS314-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer12@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Information Retrieval',
        'IT307-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer13@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Parallel Computing',
        'CS315-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer14@collabsphere.com'
        ),
        NOW(),
        NOW()
    ),
    (
        'Software Architecture',
        'SE303-2024',
        (
            SELECT id
            FROM users
            WHERE
                email = 'lecturer15@collabsphere.com'
        ),
        NOW(),
        NOW()
    );
-- Enroll students in new classrooms (realistic distribution)
-- Advanced Algorithms (25 students)
INSERT IGNORE INTO
    classroom_students (classroom_id, student_id)
SELECT (
        SELECT id
        FROM classrooms
        WHERE
            code = 'CS301-2024'
    ) as classroom_id, u.id as student_id
FROM users u
WHERE
    u.email IN (
        'cs.student101@collabsphere.com',
        'cs.student102@collabsphere.com',
        'cs.student103@collabsphere.com',
        'cs.student104@collabsphere.com',
        'cs.student105@collabsphere.com',
        'cs.student106@collabsphere.com',
        'cs.student107@collabsphere.com',
        'cs.student108@collabsphere.com',
        'cs.student109@collabsphere.com',
        'cs.student110@collabsphere.com',
        'se.student051@collabsphere.com',
        'se.student052@collabsphere.com',
        'se.student053@collabsphere.com',
        'se.student054@collabsphere.com',
        'se.student055@collabsphere.com',
        'it.student051@collabsphere.com',
        'it.student052@collabsphere.com',
        'it.student053@collabsphere.com',
        'it.student054@collabsphere.com',
        'it.student055@collabsphere.com',
        'cs.student111@collabsphere.com',
        'cs.student112@collabsphere.com',
        'cs.student113@collabsphere.com',
        'cs.student114@collabsphere.com',
        'cs.student115@collabsphere.com'
    );

-- Computer Graphics (30 students)
INSERT IGNORE INTO
    classroom_students (classroom_id, student_id)
SELECT (
        SELECT id
        FROM classrooms
        WHERE
            code = 'CS302-2024'
    ) as classroom_id, u.id as student_id
FROM users u
WHERE
    u.email IN (
        'cs.student116@collabsphere.com',
        'cs.student117@collabsphere.com',
        'cs.student118@collabsphere.com',
        'cs.student119@collabsphere.com',
        'cs.student120@collabsphere.com',
        'cs.student121@collabsphere.com',
        'cs.student122@collabsphere.com',
        'cs.student123@collabsphere.com',
        'cs.student124@collabsphere.com',
        'cs.student125@collabsphere.com',
        'it.student056@collabsphere.com',
        'it.student057@collabsphere.com',
        'it.student058@collabsphere.com',
        'it.student059@collabsphere.com',
        'it.student060@collabsphere.com',
        'se.student056@collabsphere.com',
        'se.student057@collabsphere.com',
        'se.student058@collabsphere.com',
        'se.student059@collabsphere.com',
        'se.student060@collabsphere.com',
        'cs.student126@collabsphere.com',
        'cs.student127@collabsphere.com',
        'cs.student128@collabsphere.com',
        'cs.student129@collabsphere.com',
        'cs.student130@collabsphere.com',
        'it.student061@collabsphere.com',
        'it.student062@collabsphere.com',
        'it.student063@collabsphere.com',
        'it.student064@collabsphere.com',
        'it.student065@collabsphere.com'
    );

-- Network Security (20 students)
INSERT IGNORE INTO
    classroom_students (classroom_id, student_id)
SELECT (
        SELECT id
        FROM classrooms
        WHERE
            code = 'IT301-2024'
    ) as classroom_id, u.id as student_id
FROM users u
WHERE
    u.email IN (
        'it.student066@collabsphere.com',
        'it.student067@collabsphere.com',
        'it.student068@collabsphere.com',
        'it.student069@collabsphere.com',
        'it.student070@collabsphere.com',
        'cs.student131@collabsphere.com',
        'cs.student132@collabsphere.com',
        'cs.student133@collabsphere.com',
        'cs.student134@collabsphere.com',
        'cs.student135@collabsphere.com',
        'se.student061@collabsphere.com',
        'se.student062@collabsphere.com',
        'se.student063@collabsphere.com',
        'se.student064@collabsphere.com',
        'se.student065@collabsphere.com',
        'it.student071@collabsphere.com',
        'it.student072@collabsphere.com',
        'it.student073@collabsphere.com',
        'it.student074@collabsphere.com',
        'it.student075@collabsphere.com'
    );

-- Additional 15 Large-Scale Projects for stress testing
INSERT IGNORE INTO
    projects (
        title,
        description,
        deadline,
        status,
        classroom_id,
        created_at,
        updated_at
    )
VALUES (
        'Enterprise Resource Planning System',
        'Full-scale ERP system with multiple modules',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS301-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        '3D Game Engine Development',
        'Custom 3D game engine with physics simulation',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS302-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Cybersecurity Framework',
        'Comprehensive security framework for enterprises',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'IT301-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Distributed Database System',
        'Multi-node distributed database with replication',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS303-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'AI-Powered User Interface',
        'Intelligent UI that adapts to user behavior',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'IT302-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Programming Language Compiler',
        'Complete compiler for a new programming language',
        '2024-12-31 23:59:59',
        'PENDING',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS304-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Real-Time Operating System',
        'Custom RTOS for embedded applications',
        '2024-12-31 23:59:59',
        'PENDING',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS305-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Automated Testing Platform',
        'Comprehensive testing platform with AI analysis',
        '2024-12-31 23:59:59',
        'PENDING',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'SE301-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Multiplayer Online Game',
        'Large-scale multiplayer game with real-time features',
        '2024-12-31 23:59:59',
        'DRAFT',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS306-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Blockchain-Based Voting System',
        'Secure electronic voting using blockchain',
        '2024-12-31 23:59:59',
        'DRAFT',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'IT303-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Cloud Infrastructure Manager',
        'Multi-cloud management and orchestration platform',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'IT304-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'DevOps Automation Suite',
        'Complete CI/CD pipeline with monitoring',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'SE302-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'IoT Smart City Platform',
        'Comprehensive IoT platform for smart cities',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'IT305-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Quantum Algorithm Simulator',
        'Quantum computing simulation environment',
        '2024-12-31 23:59:59',
        'REJECTED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS307-2024'
        ),
        NOW(),
        NOW()
    ),
    (
        'Bioinformatics Analysis Pipeline',
        'Genomic data processing and analysis system',
        '2024-12-31 23:59:59',
        'APPROVED',
        (
            SELECT id
            FROM classrooms
            WHERE
                code = 'CS308-2024'
        ),
        NOW(),
        NOW()
    );
-- Create 25 additional teams for the new projects
INSERT IGNORE INTO
    teams (
        name,
        project_id,
        created_at,
        updated_at
    )
VALUES
    -- ERP System Teams (5 teams)
    (
        'ERP Core Team',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'ERP Finance Team',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'ERP HR Team',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'ERP Inventory Team',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'ERP Integration Team',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),

-- 3D Game Engine Teams (4 teams)
(
    'Engine Core Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = '3D Game Engine Development'
    ),
    NOW(),
    NOW()
),
(
    'Graphics Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = '3D Game Engine Development'
    ),
    NOW(),
    NOW()
),
(
    'Physics Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = '3D Game Engine Development'
    ),
    NOW(),
    NOW()
),
(
    'Audio Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = '3D Game Engine Development'
    ),
    NOW(),
    NOW()
),

-- Cybersecurity Framework Teams (3 teams)
(
    'Security Core Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Cybersecurity Framework'
    ),
    NOW(),
    NOW()
),
(
    'Threat Detection Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Cybersecurity Framework'
    ),
    NOW(),
    NOW()
),
(
    'Incident Response Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Cybersecurity Framework'
    ),
    NOW(),
    NOW()
),

-- Distributed Database Teams (4 teams)
(
    'Database Core Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Distributed Database System'
    ),
    NOW(),
    NOW()
),
(
    'Replication Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Distributed Database System'
    ),
    NOW(),
    NOW()
),
(
    'Query Optimization Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Distributed Database System'
    ),
    NOW(),
    NOW()
),
(
    'Performance Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Distributed Database System'
    ),
    NOW(),
    NOW()
),

-- AI UI Teams (3 teams)
(
    'AI Core Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'AI-Powered User Interface'
    ),
    NOW(),
    NOW()
),
(
    'UI/UX Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'AI-Powered User Interface'
    ),
    NOW(),
    NOW()
),
(
    'Machine Learning Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'AI-Powered User Interface'
    ),
    NOW(),
    NOW()
),

-- Cloud Infrastructure Teams (3 teams)
(
    'Infrastructure Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Cloud Infrastructure Manager'
    ),
    NOW(),
    NOW()
),
(
    'Orchestration Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Cloud Infrastructure Manager'
    ),
    NOW(),
    NOW()
),
(
    'Monitoring Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'Cloud Infrastructure Manager'
    ),
    NOW(),
    NOW()
),

-- DevOps Teams (3 teams)
(
    'Pipeline Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'DevOps Automation Suite'
    ),
    NOW(),
    NOW()
),
(
    'Deployment Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'DevOps Automation Suite'
    ),
    NOW(),
    NOW()
),
(
    'DevOps Monitoring Team',
    (
        SELECT id
        FROM projects
        WHERE
            title = 'DevOps Automation Suite'
    ),
    NOW(),
    NOW()
);

-- Assign team members to new teams (5-6 members per team)
-- ERP Core Team
INSERT IGNORE INTO
    team_members (team_id, user_id)
SELECT (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Core Team'
    ) as team_id, u.id as user_id
FROM users u
WHERE
    u.email IN (
        'cs.student101@collabsphere.com',
        'cs.student102@collabsphere.com',
        'cs.student103@collabsphere.com',
        'cs.student104@collabsphere.com',
        'cs.student105@collabsphere.com'
    );

-- ERP Finance Team
INSERT IGNORE INTO
    team_members (team_id, user_id)
SELECT (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ) as team_id, u.id as user_id
FROM users u
WHERE
    u.email IN (
        'se.student051@collabsphere.com',
        'se.student052@collabsphere.com',
        'se.student053@collabsphere.com',
        'se.student054@collabsphere.com',
        'se.student055@collabsphere.com'
    );

-- Graphics Team
INSERT IGNORE INTO
    team_members (team_id, user_id)
SELECT (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ) as team_id, u.id as user_id
FROM users u
WHERE
    u.email IN (
        'cs.student116@collabsphere.com',
        'cs.student117@collabsphere.com',
        'cs.student118@collabsphere.com',
        'cs.student119@collabsphere.com',
        'cs.student120@collabsphere.com',
        'cs.student121@collabsphere.com'
    );

-- Security Core Team
INSERT IGNORE INTO
    team_members (team_id, user_id)
SELECT (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ) as team_id, u.id as user_id
FROM users u
WHERE
    u.email IN (
        'it.student066@collabsphere.com',
        'it.student067@collabsphere.com',
        'it.student068@collabsphere.com',
        'it.student069@collabsphere.com',
        'it.student070@collabsphere.com'
    );
-- Additional 100 Tasks for stress testing
INSERT IGNORE INTO
    messages (
        content,
        timestamp,
        sender_id,
        team_id,
        created_at
    )
VALUES
    -- ERP Core Team Messages
    (
        'Starting the ERP architecture design phase. Let''s schedule a meeting to discuss the overall system structure.',
        NOW(),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student101@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'I''ve completed the initial authentication module. Ready for code review.',
        DATE_SUB(NOW(), INTERVAL 2 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student102@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'Database schema draft is ready. Please review the entity relationships.',
        DATE_SUB(NOW(), INTERVAL 4 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student103@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'API Gateway is 70% complete. Need help with rate limiting implementation.',
        DATE_SUB(NOW(), INTERVAL 6 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student104@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'Frontend framework is set up. Starting work on the main dashboard.',
        DATE_SUB(NOW(), INTERVAL 8 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student105@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'Great progress everyone! Let''s sync up tomorrow morning.',
        DATE_SUB(NOW(), INTERVAL 10 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student101@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'I can help with the rate limiting. Let''s pair program on it.',
        DATE_SUB(NOW(), INTERVAL 12 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student102@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),
    (
        'Updated the database schema based on feedback. Version 2.0 is ready.',
        DATE_SUB(NOW(), INTERVAL 14 HOUR),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student103@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW()
    ),

-- ERP Finance Team Messages
(
    'Financial reporting module architecture is complete. Starting implementation.',
    DATE_SUB(NOW(), INTERVAL 1 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student051@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),
(
    'Researching best practices for accounting system integration.',
    DATE_SUB(NOW(), INTERVAL 3 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student052@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),
(
    'Budget management wireframes are ready for review.',
    DATE_SUB(NOW(), INTERVAL 5 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student053@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),
(
    'Invoice generation is working! Testing with sample data.',
    DATE_SUB(NOW(), INTERVAL 7 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student054@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),
(
    'Payment gateway integration is challenging. Need to handle multiple currencies.',
    DATE_SUB(NOW(), INTERVAL 9 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student055@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),
(
    'I have experience with multi-currency systems. Happy to help!',
    DATE_SUB(NOW(), INTERVAL 11 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student051@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),
(
    'Excellent! Let''s schedule a knowledge sharing session.',
    DATE_SUB(NOW(), INTERVAL 13 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student055@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    NOW()
),

-- Graphics Team Messages
(
    '3D rendering pipeline design is complete. Starting vertex shader implementation.',
    DATE_SUB(NOW(), INTERVAL 30 MINUTE),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student116@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Shader system architecture looks good. Should we use HLSL or GLSL?',
    DATE_SUB(NOW(), INTERVAL 2 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student117@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Let''s go with GLSL for better cross-platform compatibility.',
    DATE_SUB(NOW(), INTERVAL 4 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student116@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Lighting system research is done. PBR seems like the way to go.',
    DATE_SUB(NOW(), INTERVAL 6 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student118@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Texture loading is optimized. 50% faster than previous version!',
    DATE_SUB(NOW(), INTERVAL 8 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student119@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Model loader supports FBX and OBJ formats now.',
    DATE_SUB(NOW(), INTERVAL 10 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student120@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Animation system design is ready. Bone hierarchy is working.',
    DATE_SUB(NOW(), INTERVAL 12 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student121@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),
(
    'Amazing progress! Our engine is really taking shape.',
    DATE_SUB(NOW(), INTERVAL 14 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student116@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    NOW()
),

-- Security Core Team Messages
(
    'Threat detection engine is using machine learning for pattern recognition.',
    DATE_SUB(NOW(), INTERVAL 45 MINUTE),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student066@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Vulnerability scanner found 15 potential issues in the test environment.',
    DATE_SUB(NOW(), INTERVAL 2 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student067@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Encryption module is using AES-256 with RSA key exchange.',
    DATE_SUB(NOW(), INTERVAL 4 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student068@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Access control system supports role inheritance and permissions.',
    DATE_SUB(NOW(), INTERVAL 6 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student069@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Security audit logger is capturing all events with timestamps.',
    DATE_SUB(NOW(), INTERVAL 8 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student070@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Great work team! Our security framework is becoming robust.',
    DATE_SUB(NOW(), INTERVAL 10 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student066@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Should we add two-factor authentication to the access control?',
    DATE_SUB(NOW(), INTERVAL 12 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student069@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
),
(
    'Definitely! 2FA is essential for enterprise security.',
    DATE_SUB(NOW(), INTERVAL 14 HOUR),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student066@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    NOW()
);
-- Additional Whiteboard Data for collaboration testing
INSERT IGNORE INTO
    whiteboard_data (team_id, data_json)
VALUES (
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        '{"elements":[{"type":"rectangle","x":100,"y":100,"width":200,"height":100,"text":"Authentication Service"},{"type":"rectangle","x":350,"y":100,"width":200,"height":100,"text":"API Gateway"},{"type":"rectangle","x":100,"y":250,"width":200,"height":100,"text":"Database Layer"},{"type":"rectangle","x":350,"y":250,"width":200,"height":100,"text":"Business Logic"},{"type":"arrow","startX":200,"startY":200,"endX":200,"endY":250},{"type":"arrow","startX":450,"startY":200,"endX":450,"endY":250}]}'
    ),
    (
        (
            SELECT id
            FROM teams
            WHERE
                name = 'Graphics Team'
        ),
        '{"elements":[{"type":"rectangle","x":50,"y":50,"width":150,"height":80,"text":"Vertex Shader"},{"type":"rectangle","x":250,"y":50,"width":150,"height":80,"text":"Geometry Shader"},{"type":"rectangle","x":450,"y":50,"width":150,"height":80,"text":"Fragment Shader"},{"type":"rectangle","x":250,"y":180,"width":150,"height":80,"text":"Rasterizer"},{"type":"arrow","startX":200,"startY":90,"endX":250,"endY":90},{"type":"arrow","startX":400,"startY":90,"endX":450,"endY":90},{"type":"arrow","startX":325,"startY":130,"endX":325,"endY":180}]}'
    ),
    (
        (
            SELECT id
            FROM teams
            WHERE
                name = 'Security Core Team'
        ),
        '{"elements":[{"type":"rectangle","x":150,"y":80,"width":180,"height":60,"text":"Threat Detection"},{"type":"rectangle","x":150,"y":180,"width":180,"height":60,"text":"Vulnerability Scanner"},{"type":"rectangle","x":150,"y":280,"width":180,"height":60,"text":"Access Control"},{"type":"rectangle","x":400,"y":180,"width":150,"height":60,"text":"Audit Logger"},{"type":"arrow","startX":330,"startY":210,"endX":400,"endY":210}]}'
    ),
    (
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Finance Team'
        ),
        '{"elements":[{"type":"rectangle","x":100,"y":100,"width":160,"height":70,"text":"Invoice Generation"},{"type":"rectangle","x":300,"y":100,"width":160,"height":70,"text":"Payment Processing"},{"type":"rectangle","x":500,"y":100,"width":160,"height":70,"text":"Financial Reports"},{"type":"rectangle","x":300,"y":220,"width":160,"height":70,"text":"Accounting Integration"},{"type":"arrow","startX":260,"startY":135,"endX":300,"endY":135},{"type":"arrow","startX":460,"startY":135,"endX":500,"endY":135},{"type":"arrow","startX":380,"startY":170,"endX":380,"endY":220}]}'
    ),
    (
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP HR Team'
        ),
        '{"elements":[{"type":"rectangle","x":80,"y":120,"width":120,"height":40,"text":"Week 1-2: Setup"},{"type":"rectangle","x":220,"y":120,"width":120,"height":40,"text":"Week 3-4: Core"},{"type":"rectangle","x":360,"y":120,"width":120,"height":40,"text":"Week 5-6: Testing"},{"type":"rectangle","x":500,"y":120,"width":120,"height":40,"text":"Week 7-8: Deploy"},{"type":"line","startX":80,"startY":100,"endX":620,"endY":100},{"type":"arrow","startX":200,"startY":140,"endX":220,"endY":140},{"type":"arrow","startX":340,"startY":140,"endX":360,"endY":140},{"type":"arrow","startX":480,"startY":140,"endX":500,"endY":140}]}'
    ),
    (
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Inventory Team'
        ),
        '{"elements":[{"type":"rectangle","x":150,"y":80,"width":100,"height":80,"text":"Users"},{"type":"rectangle","x":300,"y":80,"width":100,"height":80,"text":"Projects"},{"type":"rectangle","x":450,"y":80,"width":100,"height":80,"text":"Teams"},{"type":"rectangle","x":150,"y":220,"width":100,"height":80,"text":"Tasks"},{"type":"rectangle","x":300,"y":220,"width":100,"height":80,"text":"Messages"},{"type":"line","startX":250,"startY":120,"endX":300,"endY":120},{"type":"line","startX":400,"startY":120,"endX":450,"endY":120},{"type":"line","startX":200,"startY":160,"endX":200,"endY":220},{"type":"line","startX":350,"startY":160,"endX":350,"endY":220}]}'
    );

-- Performance testing data - Additional milestones
INSERT IGNORE INTO
    milestones (
        title,
        due_date,
        project_id,
        created_at,
        updated_at
    )
VALUES (
        'Phase 1: Architecture Design',
        DATE_ADD(NOW(), INTERVAL 30 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'Phase 2: Core Development',
        DATE_ADD(NOW(), INTERVAL 60 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'Phase 3: Testing & Integration',
        DATE_ADD(NOW(), INTERVAL 90 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        ),
        NOW(),
        NOW()
    ),
    (
        'Alpha Release',
        DATE_ADD(NOW(), INTERVAL 45 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = '3D Game Engine Development'
        ),
        NOW(),
        NOW()
    ),
    (
        'Beta Release',
        DATE_ADD(NOW(), INTERVAL 75 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = '3D Game Engine Development'
        ),
        NOW(),
        NOW()
    ),
    (
        'Security Audit',
        DATE_ADD(NOW(), INTERVAL 40 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Cybersecurity Framework'
        ),
        NOW(),
        NOW()
    ),
    (
        'Penetration Testing',
        DATE_ADD(NOW(), INTERVAL 70 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Cybersecurity Framework'
        ),
        NOW(),
        NOW()
    ),
    (
        'Database Design',
        DATE_ADD(NOW(), INTERVAL 35 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Distributed Database System'
        ),
        NOW(),
        NOW()
    ),
    (
        'Replication Implementation',
        DATE_ADD(NOW(), INTERVAL 65 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Distributed Database System'
        ),
        NOW(),
        NOW()
    ),
    (
        'UI Prototype',
        DATE_ADD(NOW(), INTERVAL 25 DAY),
        (
            SELECT id
            FROM projects
            WHERE
                title = 'AI-Powered User Interface'
        ),
        NOW(),
        NOW()
    );

-- Additional submissions for grading workflow testing
INSERT IGNORE INTO
    submissions (
        link,
        submitted_at,
        milestone_id,
        team_id,
        created_at,
        updated_at
    )
VALUES (
        'https://github.com/erp-core/architecture-docs',
        DATE_SUB(NOW(), INTERVAL 2 DAY),
        (
            SELECT id
            FROM milestones
            WHERE
                title = 'Phase 1: Architecture Design'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW(),
        NOW()
    ),
    (
        'https://github.com/graphics-team/engine-alpha',
        DATE_SUB(NOW(), INTERVAL 1 DAY),
        (
            SELECT id
            FROM milestones
            WHERE
                title = 'Alpha Release'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'Graphics Team'
        ),
        NOW(),
        NOW()
    ),
    (
        'https://github.com/security-team/framework-v1',
        NOW(),
        (
            SELECT id
            FROM milestones
            WHERE
                title = 'Security Audit'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'Security Core Team'
        ),
        NOW(),
        NOW()
    ),
    (
        'https://github.com/finance-team/module-beta',
        DATE_SUB(NOW(), INTERVAL 3 DAY),
        (
            SELECT id
            FROM milestones
            WHERE
                title = 'Phase 1: Architecture Design'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Finance Team'
        ),
        NOW(),
        NOW()
    ),
    (
        'https://github.com/erp-core/auth-system',
        DATE_SUB(NOW(), INTERVAL 1 DAY),
        (
            SELECT id
            FROM milestones
            WHERE
                title = 'Phase 2: Core Development'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        NOW(),
        NOW()
    );

-- Summary statistics for the large-scale test data
SELECT 'Large-Scale Test Data Summary' as 'Data Type', 'Additional 150 students, 10 lecturers, 5 staff, 25 classrooms, 15 projects, 25 teams, 25+ tasks, 25+ messages, 6 whiteboards, 10 milestones, 5 submissions' as 'Description';

-- Verification queries
SELECT 'Total Users' as 'Metric', COUNT(*) as 'Count'
FROM users
UNION ALL
SELECT 'Total Students', COUNT(*)
FROM users
WHERE
    role = 'STUDENT'
UNION ALL
SELECT 'Total Lecturers', COUNT(*)
FROM users
WHERE
    role = 'LECTURER'
UNION ALL
SELECT 'Total Classrooms', COUNT(*)
FROM classrooms
UNION ALL
SELECT 'Total Projects', COUNT(*)
FROM projects
UNION ALL
SELECT 'Total Teams', COUNT(*)
FROM teams
UNION ALL
SELECT 'Total Tasks', COUNT(*)
FROM tasks
UNION ALL
SELECT 'Total Messages', COUNT(*)
FROM messages
UNION ALL
SELECT 'Total Whiteboards', COUNT(*)
FROM whiteboard_data
UNION ALL
SELECT 'Total Milestones', COUNT(*)
FROM milestones
UNION ALL
SELECT 'Total Submissions', COUNT(*)
FROM submissions;

-- =====================================================
-- RUBRICS DATA
-- =====================================================
INSERT IGNORE INTO
    rubrics (name, description, project_id)
VALUES (
        'ERP System Evaluation Rubric',
        'Comprehensive evaluation criteria for Enterprise Resource Planning System development including architecture, implementation, testing, and documentation quality.',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Enterprise Resource Planning System'
        )
    ),
    (
        'Game Engine Assessment Rubric',
        'Technical assessment criteria for 3D Game Engine development focusing on graphics pipeline, performance optimization, and engine architecture.',
        (
            SELECT id
            FROM projects
            WHERE
                title = '3D Game Engine Development'
        )
    ),
    (
        'Cybersecurity Framework Rubric',
        'Security-focused evaluation criteria covering threat detection, vulnerability assessment, encryption implementation, and security audit compliance.',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Cybersecurity Framework'
        )
    ),
    (
        'Database System Evaluation Rubric',
        'Database design and implementation assessment including data modeling, query optimization, replication, and distributed system architecture.',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'Distributed Database System'
        )
    ),
    (
        'AI Interface Assessment Rubric',
        'User interface and AI integration evaluation covering usability, machine learning implementation, user experience, and accessibility.',
        (
            SELECT id
            FROM projects
            WHERE
                title = 'AI-Powered User Interface'
        )
    );

-- =====================================================
-- RUBRIC CRITERIA DATA
-- =====================================================
INSERT IGNORE INTO
    rubric_criteria (
        name,
        description,
        max_score,
        weight,
        rubric_id
    )
VALUES
    -- ERP System Rubric Criteria
    (
        'System Architecture',
        'Quality of overall system design, modularity, scalability, and architectural patterns implementation.',
        100,
        0.25,
        (
            SELECT id
            FROM rubrics
            WHERE
                name = 'ERP System Evaluation Rubric'
        )
    ),
    (
        'Code Quality',
        'Code organization, documentation, testing coverage, and adherence to coding standards.',
        100,
        0.20,
        (
            SELECT id
            FROM rubrics
            WHERE
                name = 'ERP System Evaluation Rubric'
        )
    ),
    (
        'Functionality',
        'Feature completeness, business logic implementation, and requirement fulfillment.',
        100,
        0.30,
        (
            SELECT id
            FROM rubrics
            WHERE
                name = 'ERP System Evaluation Rubric'
        )
    ),
    (
        'User Interface',
        'UI/UX design quality, responsiveness, accessibility, and user experience.',
        100,
        0.15,
        (
            SELECT id
            FROM rubrics
            WHERE
                name = 'ERP System Evaluation Rubric'
        )
    ),
    (
        'Documentation',
        'Technical documentation quality, API documentation, and user guides completeness.',
        100,
        0.10,
        (
            SELECT id
            FROM rubrics
            WHERE
                name = 'ERP System Evaluation Rubric'
        )
    ),

-- Game Engine Rubric Criteria
(
    'Graphics Pipeline',
    'Rendering pipeline implementation, shader system, and graphics optimization techniques.',
    100,
    0.35,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Game Engine Assessment Rubric'
    )
),
(
    'Performance Optimization',
    'Frame rate optimization, memory management, and resource loading efficiency.',
    100,
    0.25,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Game Engine Assessment Rubric'
    )
),
(
    'Engine Architecture',
    'Component system design, scene management, and engine modularity.',
    100,
    0.25,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Game Engine Assessment Rubric'
    )
),
(
    'Cross-Platform Support',
    'Multi-platform compatibility and platform-specific optimizations.',
    100,
    0.15,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Game Engine Assessment Rubric'
    )
),

-- Cybersecurity Framework Criteria
(
    'Threat Detection',
    'Machine learning implementation for threat pattern recognition and anomaly detection.',
    100,
    0.30,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Cybersecurity Framework Rubric'
    )
),
(
    'Vulnerability Assessment',
    'Security scanning capabilities, vulnerability identification, and risk assessment.',
    100,
    0.25,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Cybersecurity Framework Rubric'
    )
),
(
    'Encryption Implementation',
    'Cryptographic algorithm implementation, key management, and data protection.',
    100,
    0.25,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Cybersecurity Framework Rubric'
    )
),
(
    'Security Compliance',
    'Industry standard compliance, audit trail implementation, and security policies.',
    100,
    0.20,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Cybersecurity Framework Rubric'
    )
),

-- Database System Criteria
(
    'Data Modeling',
    'Database schema design, normalization, and relationship modeling quality.',
    100,
    0.25,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Database System Evaluation Rubric'
    )
),
(
    'Query Optimization',
    'SQL query performance, indexing strategies, and database optimization techniques.',
    100,
    0.25,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Database System Evaluation Rubric'
    )
),
(
    'Distributed Architecture',
    'Replication implementation, sharding strategies, and distributed system design.',
    100,
    0.30,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Database System Evaluation Rubric'
    )
),
(
    'Data Consistency',
    'ACID properties implementation, transaction management, and data integrity.',
    100,
    0.20,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'Database System Evaluation Rubric'
    )
),

-- AI Interface Criteria
(
    'AI Integration',
    'Machine learning model integration, AI-driven features, and intelligent automation.',
    100,
    0.35,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'AI Interface Assessment Rubric'
    )
),
(
    'User Experience',
    'Interface usability, user interaction design, and accessibility compliance.',
    100,
    0.30,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'AI Interface Assessment Rubric'
    )
),
(
    'Personalization',
    'User preference learning, adaptive interface, and personalized recommendations.',
    100,
    0.20,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'AI Interface Assessment Rubric'
    )
),
(
    'Performance',
    'Response time optimization, AI model inference speed, and system responsiveness.',
    100,
    0.15,
    (
        SELECT id
        FROM rubrics
        WHERE
            name = 'AI Interface Assessment Rubric'
    )
);

-- =====================================================
-- RUBRIC SCORES DATA
-- =====================================================
-- RUBRIC SCORES DATA
-- =====================================================
INSERT IGNORE INTO
    rubric_scores (
        score,
        feedback,
        criteria_id,
        graded_by,
        team_id
    )
VALUES
    -- ERP Core Team Scores
    (
        85,
        'Excellent modular architecture with clear separation of concerns. Well-implemented microservices pattern.',
        (
            SELECT id
            FROM rubric_criteria
            WHERE
                name = 'System Architecture'
                AND rubric_id = (
                    SELECT id
                    FROM rubrics
                    WHERE
                        name = 'ERP System Evaluation Rubric'
                )
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'prof.johnson@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        )
    ),
    (
        78,
        'Good code organization and documentation. Could improve test coverage from 65% to 80%+.',
        (
            SELECT id
            FROM rubric_criteria
            WHERE
                name = 'Code Quality'
                AND rubric_id = (
                    SELECT id
                    FROM rubrics
                    WHERE
                        name = 'ERP System Evaluation Rubric'
                )
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'prof.johnson@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        )
    ),
    (
        92,
        'Outstanding functionality implementation. All core business requirements met with additional features.',
        (
            SELECT id
            FROM rubric_criteria
            WHERE
                name = 'Functionality'
                AND rubric_id = (
                    SELECT id
                    FROM rubrics
                    WHERE
                        name = 'ERP System Evaluation Rubric'
                )
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'prof.johnson@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        )
    ),
    (
        80,
        'Clean and responsive UI design. Good accessibility features, minor improvements needed in mobile view.',
        (
            SELECT id
            FROM rubric_criteria
            WHERE
                name = 'User Interface'
                AND rubric_id = (
                    SELECT id
                    FROM rubrics
                    WHERE
                        name = 'ERP System Evaluation Rubric'
                )
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'prof.johnson@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        )
    ),
    (
        75,
        'Comprehensive API documentation. Technical docs are good but user guides need more detail.',
        (
            SELECT id
            FROM rubric_criteria
            WHERE
                name = 'Documentation'
                AND rubric_id = (
                    SELECT id
                    FROM rubrics
                    WHERE
                        name = 'ERP System Evaluation Rubric'
                )
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'prof.johnson@collabsphere.com'
        ),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        )
    ),

-- Graphics Team Scores
(
    95,
    'Exceptional graphics pipeline implementation. Advanced shader techniques and excellent optimization.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Graphics Pipeline'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Game Engine Assessment Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.chen@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    )
),
(
    88,
    'Great performance optimization. Consistent 60+ FPS with complex scenes. Memory usage could be optimized further.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Performance Optimization'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Game Engine Assessment Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.chen@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    )
),
(
    82,
    'Solid component-based architecture. Scene management is well-designed with room for improvement in modularity.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Engine Architecture'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Game Engine Assessment Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.chen@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    )
),
(
    79,
    'Good cross-platform support for Windows and Linux. Mac support needs additional work.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Cross-Platform Support'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Game Engine Assessment Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.chen@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    )
),

-- Security Core Team Scores
(
    90,
    'Advanced ML-based threat detection with high accuracy. Excellent pattern recognition capabilities.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Threat Detection'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Cybersecurity Framework Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.davis@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    )
),
(
    87,
    'Comprehensive vulnerability scanning with detailed reporting. Good integration with existing tools.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Vulnerability Assessment'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Cybersecurity Framework Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.davis@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    )
),
(
    93,
    'Excellent encryption implementation using industry standards. Robust key management system.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Encryption Implementation'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Cybersecurity Framework Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.davis@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    )
),
(
    85,
    'Strong compliance framework with comprehensive audit trails. Documentation meets industry standards.',
    (
        SELECT id
        FROM rubric_criteria
        WHERE
            name = 'Security Compliance'
            AND rubric_id = (
                SELECT id
                FROM rubrics
                WHERE
                    name = 'Cybersecurity Framework Rubric'
            )
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.davis@collabsphere.com'
    ),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    )
);

-- =====================================================
-- =====================================================
-- NOTIFICATIONS DATA
-- =====================================================
INSERT IGNORE INTO
    notifications (
        title,
        content,
        type,
        action_url,
        is_read,
        user_id
    )
VALUES
    -- Project Assignment Notifications
    (
        'New Project Assignment',
        'You have been assigned to the Enterprise Resource Planning System project. Please review the project requirements and join your team.',
        'PROJECT_ASSIGNMENT',
        '/projects/1',
        false,
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student101@collabsphere.com'
        )
    ),
    (
        'Team Formation Complete',
        'Your team "ERP Core Team" has been formed successfully. You can now start collaborating on your project.',
        'TEAM_UPDATE',
        '/teams/1',
        true,
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student101@collabsphere.com'
        )
    ),
    (
        'New Task Assigned',
        'You have been assigned a new task: "Implement Authentication Module". Due date: Next Friday.',
        'TASK_ASSIGNMENT',
        '/tasks/1',
        false,
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student102@collabsphere.com'
        )
    ),
    (
        'Milestone Deadline Approaching',
        'Reminder: The "Phase 1: Architecture Design" milestone is due in 3 days. Please ensure your submission is ready.',
        'DEADLINE_REMINDER',
        '/milestones/1',
        false,
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student103@collabsphere.com'
        )
    ),
    (
        'Submission Graded',
        'Your team\'s submission for "Phase 1: Architecture Design" has been graded. Overall score: 85/100.',
        'GRADE_NOTIFICATION',
        '/submissions/1/grades',
        false,
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student104@collabsphere.com'
        )
    ),

-- Graphics Team Notifications
(
    'Graphics Project Assignment',
    'Welcome to the 3D Game Engine Development project! Your expertise in computer graphics will be valuable.',
    'PROJECT_ASSIGNMENT',
    '/projects/2',
    true,
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student116@collabsphere.com'
    )
),
(
    'Code Review Request',
    'Your teammate has requested a code review for the shader system implementation. Please review when possible.',
    'CODE_REVIEW',
    '/code-reviews/1',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student117@collabsphere.com'
    )
),
(
    'Performance Milestone Achieved',
    'Congratulations! Your team has achieved the 60+ FPS performance milestone for complex scenes.',
    'ACHIEVEMENT',
    '/achievements/graphics-performance',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student118@collabsphere.com'
    )
),

-- Security Team Notifications
(
    'Security Framework Project',
    'You have been selected for the Cybersecurity Framework project based on your IT security background.',
    'PROJECT_ASSIGNMENT',
    '/projects/3',
    true,
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student066@collabsphere.com'
    )
),
(
    'Vulnerability Scan Complete',
    'The automated vulnerability scan has completed. 15 potential issues identified for review.',
    'SYSTEM_ALERT',
    '/security/vulnerabilities',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student067@collabsphere.com'
    )
),
(
    'Security Audit Scheduled',
    'A security audit has been scheduled for next week. Please prepare your documentation and access logs.',
    'AUDIT_NOTIFICATION',
    '/audits/security-2024',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student068@collabsphere.com'
    )
),

-- Finance Team Notifications
(
    'ERP Finance Module Assignment',
    'You have been assigned to develop the financial reporting module for the ERP system.',
    'PROJECT_ASSIGNMENT',
    '/projects/1/modules/finance',
    true,
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student051@collabsphere.com'
    )
),
(
    'Payment Gateway Integration',
    'The payment gateway API credentials have been provided. You can now begin integration testing.',
    'SYSTEM_UPDATE',
    '/integrations/payment-gateway',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student055@collabsphere.com'
    )
),

-- Lecturer Notifications
(
    'New Student Submissions',
    'You have 5 new project submissions awaiting review and grading.',
    'GRADING_REQUIRED',
    '/lecturer/submissions/pending',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.johnson@collabsphere.com'
    )
),
(
    'Class Schedule Update',
    'Your CS301 Advanced Software Engineering class has been moved to Room B205 for next week.',
    'SCHEDULE_CHANGE',
    '/schedule/cs301',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.chen@collabsphere.com'
    )
),
(
    'Research Collaboration Request',
    'Dr. Smith from the AI department has requested collaboration on the machine learning project.',
    'COLLABORATION_REQUEST',
    '/collaborations/ai-ml-project',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'prof.davis@collabsphere.com'
    )
),

-- Staff Notifications
(
    'System Maintenance Scheduled',
    'Scheduled system maintenance will occur this weekend from 2 AM to 6 AM. Plan accordingly.',
    'MAINTENANCE_ALERT',
    '/maintenance/schedule',
    true,
    (
        SELECT id
        FROM users
        WHERE
            email = 'admin.wilson@collabsphere.com'
    )
),
(
    'New Classroom Equipment',
    'New projectors have been installed in classrooms A101-A105. Please update the equipment inventory.',
    'EQUIPMENT_UPDATE',
    '/inventory/classrooms',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'support.garcia@collabsphere.com'
    )
),
(
    'Student Registration Deadline',
    'Reminder: Student registration for next semester closes in 48 hours.',
    'DEADLINE_REMINDER',
    '/registration/deadline',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'registrar.brown@collabsphere.com'
    )
),

-- General System Notifications
(
    'Platform Update Available',
    'A new platform update is available with improved collaboration features and bug fixes.',
    'SYSTEM_UPDATE',
    '/updates/platform-v2.1',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student105@collabsphere.com'
    )
),
(
    'Weekly Progress Report',
    'Your weekly progress report is ready for review. Check your team\'s accomplishments and upcoming tasks.',
    'PROGRESS_REPORT',
    '/reports/weekly/team-1',
    false,
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student110@collabsphere.com'
    )
);
-- Additional Tasks for stress testing
INSERT IGNORE INTO
    tasks (
        title,
        description,
        status,
        priority,
        due_date,
        team_id,
        assignee_id
    )
VALUES
    -- ERP System Tasks
    (
        'Design ERP Architecture',
        'Create comprehensive system architecture for ERP',
        'DONE',
        3,
        DATE_ADD(NOW(), INTERVAL 30 DAY),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student101@collabsphere.com'
        )
    ),
    (
        'Implement Authentication Module',
        'Develop user authentication and authorization system',
        'DOING',
        3,
        DATE_ADD(NOW(), INTERVAL 15 DAY),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student102@collabsphere.com'
        )
    ),
    (
        'Database Schema Design',
        'Design comprehensive database schema',
        'TODO',
        2,
        DATE_ADD(NOW(), INTERVAL 20 DAY),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student103@collabsphere.com'
        )
    ),
    (
        'API Gateway Implementation',
        'Implement API gateway with rate limiting',
        'DOING',
        3,
        DATE_ADD(NOW(), INTERVAL 25 DAY),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student104@collabsphere.com'
        )
    ),
    (
        'Frontend Dashboard',
        'Create main dashboard interface',
        'TODO',
        2,
        DATE_ADD(NOW(), INTERVAL 35 DAY),
        (
            SELECT id
            FROM teams
            WHERE
                name = 'ERP Core Team'
        ),
        (
            SELECT id
            FROM users
            WHERE
                email = 'cs.student105@collabsphere.com'
        )
    ),

-- Finance Module Tasks
(
    'Financial Reporting Module',
    'Develop comprehensive financial reporting system',
    'DOING',
    3,
    DATE_ADD(NOW(), INTERVAL 40 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student051@collabsphere.com'
    )
),
(
    'Invoice Generation System',
    'Create automated invoice generation',
    'TODO',
    2,
    DATE_ADD(NOW(), INTERVAL 45 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student052@collabsphere.com'
    )
),
(
    'Payment Gateway Integration',
    'Integrate multiple payment gateways',
    'TODO',
    3,
    DATE_ADD(NOW(), INTERVAL 50 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student053@collabsphere.com'
    )
),
(
    'Budget Management System',
    'Develop budget planning and tracking',
    'DOING',
    2,
    DATE_ADD(NOW(), INTERVAL 55 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student054@collabsphere.com'
    )
),
(
    'Accounting Integration',
    'Integrate with external accounting systems',
    'TODO',
    1,
    DATE_ADD(NOW(), INTERVAL 60 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student055@collabsphere.com'
    )
),

-- Graphics Engine Tasks
(
    '3D Rendering Pipeline',
    'Implement advanced 3D rendering pipeline',
    'DOING',
    3,
    DATE_ADD(NOW(), INTERVAL 35 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student116@collabsphere.com'
    )
),
(
    'Shader System Development',
    'Create flexible shader system',
    'DONE',
    3,
    DATE_ADD(NOW(), INTERVAL 20 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student117@collabsphere.com'
    )
),
(
    'Lighting System Implementation',
    'Implement PBR lighting system',
    'DOING',
    2,
    DATE_ADD(NOW(), INTERVAL 40 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student118@collabsphere.com'
    )
),
(
    'Texture Loading Optimization',
    'Optimize texture loading and management',
    'TODO',
    2,
    DATE_ADD(NOW(), INTERVAL 45 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student119@collabsphere.com'
    )
),
(
    'Animation System Design',
    'Design skeletal animation system',
    'TODO',
    3,
    DATE_ADD(NOW(), INTERVAL 50 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student120@collabsphere.com'
    )
),

-- Security Framework Tasks
(
    'Threat Detection Engine',
    'Develop ML-based threat detection',
    'DOING',
    3,
    DATE_ADD(NOW(), INTERVAL 30 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student066@collabsphere.com'
    )
),
(
    'Vulnerability Scanner',
    'Create comprehensive vulnerability scanner',
    'TODO',
    3,
    DATE_ADD(NOW(), INTERVAL 35 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student067@collabsphere.com'
    )
),
(
    'Encryption Module',
    'Implement AES-256 encryption system',
    'DONE',
    2,
    DATE_ADD(NOW(), INTERVAL 15 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student068@collabsphere.com'
    )
),
(
    'Access Control System',
    'Develop role-based access control',
    'DOING',
    3,
    DATE_ADD(NOW(), INTERVAL 40 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student069@collabsphere.com'
    )
),
(
    'Security Audit Logger',
    'Create comprehensive audit logging',
    'TODO',
    2,
    DATE_ADD(NOW(), INTERVAL 45 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student070@collabsphere.com'
    )
),

-- Additional stress testing tasks (overdue tasks for testing)
(
    'Performance Optimization',
    'Optimize system performance',
    'TODO',
    3,
    DATE_SUB(NOW(), INTERVAL 5 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student101@collabsphere.com'
    )
),
(
    'Security Audit',
    'Conduct comprehensive security audit',
    'DOING',
    3,
    DATE_SUB(NOW(), INTERVAL 2 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Security Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'it.student066@collabsphere.com'
    )
),
(
    'Code Review',
    'Review and refactor existing code',
    'TODO',
    2,
    DATE_SUB(NOW(), INTERVAL 7 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'Graphics Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student116@collabsphere.com'
    )
),
(
    'Documentation Update',
    'Update technical documentation',
    'TODO',
    1,
    DATE_SUB(NOW(), INTERVAL 10 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Finance Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'se.student051@collabsphere.com'
    )
),
(
    'Bug Fixes',
    'Fix critical bugs in production',
    'DOING',
    2,
    DATE_SUB(NOW(), INTERVAL 3 DAY),
    (
        SELECT id
        FROM teams
        WHERE
            name = 'ERP Core Team'
    ),
    (
        SELECT id
        FROM users
        WHERE
            email = 'cs.student102@collabsphere.com'
    )
);