-- User
insert into User (username, email, "password") values 
('William Rover', 'willierove@gmail.com', 'uiauia3534'),
('Pirates of the Carribean', 'cubanBoy@gmail.com', 'veryStrongPassword'),
('terrarian immigrant', 'coolBoi4567@yahoo.com', 'xXCOOLXx'),
(' ', 'noname@gmail.com', 'iAmnullLL'),
('LUT Student', 'Student.Name@student.lut.fi', '$Cubits$'),
('MangaReader4444', 'user3432943@gmail.com', 'heh?'),
('EyeOfCthulu', 'gogogog@gmail.com', 'Mui2323'),
('Lämpö ja sähkö', 'physicsNightmare@ohysics.com', 'thermalElectrical'),
('NorwegianBoi', 'nauy2320@gmail.com', '1290123902391092'),
('Yharim', 'theGreatDragon@gmail.com', 'finalBossuiua'),
('Zu Xuan Jhin', 'theGreatChineseDumpling@gmail.com', 'teoteoteo');

-- Author
insert into Author (authorName, authorCountry) values
('Uda Nozomi', 'Japan'),
('Yukimori Nene', 'Japan'),
('Kirioka Sana', 'Japan'),
('Shiro Manta', 'Japan'),
('Humon', 'Denmark'),
('Morris', 'Belgium'),
('Achdé', 'France'),
('Brownie (布朗尼)', 'China'),
('Karoliina Korhonen', 'Finland'),
('Hata Kenjiro', 'Japan'),
('Ogata Akane', 'Japan');

-- Donation
insert into Donation (dateDonate, amount, additionalNote, fk_userID) values
('29/02/2026', 2.96, 'keep up the website :D', 3),
('22/01/2024', 25.55, '真他妈好的网站', 11),
('24/05/2025', 120.96, '这个网站现在成了我的童年回忆。', 11),
('11/12/1990', 15, 'hyvää netti', 8),
('21/10/2008', 4.24, 'Good ol days', 4),
('13/2/2026', 0.2, 'Im poor, plz accept', 1),
('30/04/1942', 20.2, 'GOOD SITE BUT WE NEED REINFORCEMENT ON THE WESTERN FRONT', 9),
('21/10/2008', 9.99, 'Blitz!', 7);
insert into Donation (dateDonate, amount, fk_userID) values
('01/03/2017', 1.13, 5),
('12/12/2015', 5.6, 10);

-- Comic
insert into Comic (comicName, comicCountry, "format", sypnopsis, genre, dateCreated, dateEnded) values
('Tanaka-kun is Always Listless', 'Japan', 'Manga', 'Sighing, leaning on his elbows, sleepy eyes. Tanaka-kun is a boy that basically doesn''t try but isn''t disliked. This is a laid-back youth comedy about Tanaka-kun and the quiet Oota who can''t leave him alone.', 'Comedy', '02/05/2015', '03/06/2019'),
('Kubo Won''t Let Me Be Invisible', 'Japan', 'Manga', 'First year high schooler Junta Shiraishi is a mob character who goes unnoticed even when he''s standing right next to you. But his classmate, "heroine-level beauty" Kubo, always notices him and is there to tease him. Anyone can become special to someone, but it might be a little too early to call these feelings "love." Perhaps this story is still two-steps from being a romantic comedy! A sweet comedy where a background character becomes visible!', 'Romance', '14/02/2019', '23/04/2022'),
('Taishou Otome Otogibanashi', 'Japan', 'Manga', 'In this story set in the early 1920s, Tamahiko is the son of a wealthy family, but his life is changed forever when an accident cripples his right arm. No longer considered by his father as an heir, he is shuffled off into the country, to live out of sight. The teenage Tamahiko shuts himself in his new home, bitterly thinking of it as the place where he will die. One day, he learns that his father has ''bought'' him a bride to take care of him, when the young teen girl named Yuzuki arrives at his door. She comes into his life like an innocent ray of sunshine, and Tamahiko''s view of the world and his life starts changing bit-by-bit.', 'Historical', '16/11/2015', '22/12/2017'),
('Senpai ga Uzai Kouhai no Hanashi', 'Japan', 'Manga', 'Futaba Igarashi is a diminutive office lady who finds that her towering and boisterous work senpai Harumi Takeda always gets in her hair, but he always has her back, he always keeps her company, and she starts noticing that her heart is slowly veering towards him…', 'Romance', '02/03/2017', '05/09/2019');
insert into Comic (comicName, comicCountry, "format", sypnopsis, genre, dateCreated) values
('Scandinavia and the world', 'Denmark', 'Webcomic', 'A webcomic about the countries of the world, their interactions, and shenanigans.', 'Slice of life', '30/06/2009'),
('Lucky Luke', 'US', 'Comics album', 'The man who shot faster than his shadow', 'Western', '01/10/1946'),
('Nan Hao and Shang Feng', 'China', 'Webcomic', 'A comedy about two ordinary high school boys.', 'Comedy', '01/01/2019'),
('Suomalaisten painajaisia', 'Finland', 'Coloured book', 'Meet Matti, a stereotypical Finn who appreciates peace, quiet and personal space. Matti tries his best to do unto others as he wishes to be done unto him: to give space, be polite and not bother with unnecessary chit chat. As you might''ve guessed, it can''t always go that way.', 'Slice of life', '02/09/2015'),
('Tonikaku Kawaii', 'Japan', 'Manga', 'Described as a story full of "love" and "dreams", Tonikaku Kawaii follows a protagonist whose name is written with the characters for "Hoshizora" ("Starry Sky" in Japanese), but whose name is pronounced as "Nasa". On the day of his high school entrance exams, Nasa encounters a beautiful girl. For Nasa, it feels like destiny is finally calling out to him that he will have a girl friend, but…', 'Historical', '01/02/2018'),
('The Wakaba Home''s Blue Loves', 'Japan', 'Manga', 'Youth romcom about 4 sisters who are all experiencing their first love at the same time. While the eldest has a crush on the guy at her part-time work, the other three are dealing with their first romantic experiences with boys in their classes and school clubs. Every night, the four have heart-to-heart girls talks as they navigate their respective first loves.', 'Romance', '29/08/2024');
update Comic set comicStatus = 'Completed' where dateEnded is not null;

-- Library
insert into Library (libraryName) values
('The fluff library'),
('Great China Collection'),
('Minun kirjasto'),
('great manga'),
('Collections of the physicians'),
('Nordic union'),
('Library #2'),
('Terrarian community'),
('MY LIBRARY DONT TOUCH IT'),
('the good ol comics'),
('Library #1');

-- Translation Group
insert into TranslationGroup (groupName, "description") values
('Mattari', 'We translates into eng'), -- en
('Vergilium', null), --rus

('MangaPlus', 'Upon the release of the latest episode, Japanese manga readers have gotten excited about the latest performance of their heroes and have been able to share their experiences with friends and colleagues. If you too want to get excited over manga heroes'' great performances with other readers all over the world, “MANGA Plus by SHUEISHA” is the best place for you. With this service, you can read a many attractive manga series “Anywhere in the World”, “in English and Spanish”, and “Totally Free of Charge”. There is no time lag either. You can enjoy the latest and greatest performances of manga heroes simultaneously with other fans on the globe, sharing your excitement with them. “MANGA Plus by SHUEISHA” is under the direct control of SHUEISHA, a Japanese publisher that has been creating manga directly with the artists. Reading Manga through this official service - “MANGA Plus by SHUEISHA” - will also help support manga artists produce sequels and new works.'),
('Ngomik!', 'Kami scanlation dari Indonesia ikut meramaikan dunia translasi'),

('Sea Otter Scans', null),
('Tashike Team', 'Siamo un team che si occupa della traduzione in italiano di manga inediti in Italia. In caso in cui i manga da noi tradotti venissero licenziati in Italia, smetteremo di tradurli ed elimineremo le scan. Potete trovarci sulla nostra pagina Facebook "Tashike Team" e sul canale telegram t.me/TashikeTeam'),

('Fap it Scans', 'Hello Darkness my old friend ~'),
('Les Poroïniens', 'Groupe de Scantrad français !Traduction Nsfw & Sfw ! Toujours à la recherche de membre ou de nouvelle oeuvre, n''hésitez pas à passer sur le discord !'),

('Suomi Translation', null),
('Matti', null);

-- Chapter
insert into Chapter (fk_comicID, fk_translationGroupID, lang, chapterName, chapterNumber) values
(1, 1, 'en', 'Chapter 1', 1),
(1, 2, 'ru', 'Ch 1', 1),
(1, 1, 'en', 'Chapter 2', 2),

(2, 3, 'en', 'Bullet Train and Sitting Together', 130),
(2, 4, 'ind', 'Mencari dan Bantuan', 135),
(3, 5, 'en', 'Chapter 14', 14),
(3, 6, 'it', 'Ch 15', 15),
(4, 7, 'en', 'Chapter 216', 216),

(4, 8, 'fr', 'Chp 210', 210),
(8, 9, 'en', 'Old post', null);

-- ComicByAuthor
insert into ComicByAuthor (fk_comicID, fk_authorID) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(7, 8),
(8, 9),
(9, 10),
(10, 11);
insert into ComicByAuthor (fk_comicID, fk_authorID, authorGroupName) values
(6, 6, 'Lucky Luke artists'),
(6, 7, 'Lucky Luke artists');

-- User with library
insert into UserWithLibrary (fk_userID, fk_libraryID) values
(2, 9),
(1, 7),
(10, 2),
(11, 2),
(5, 9),
(7, 8),
(10, 8),
(3, 8),
(1, 1),
(6, 1),
(8, 3),
(4, 11),
(6, 4),
(8, 5),
(9, 6),
(8, 6),
(2, 10);

-- Comic in library
insert into ComicInLibrary (fk_libraryID, fk_comicID, userStatus, comicRating, dateAdded) values
(1, 2, 'Completed', 4.5, '24/02/2025'),
(1, 9, 'Reading', 3.2, '09/03/2018'),
(1, 1, 'Reading', 4.5, '15/05/2020'),
(1, 10, 'Reading', 4.7, '14/02/2026'),
(2, 6, 'Dropped', 2.3, '10/10/2019'),
(3, 10, 'Reading', null, '03/11/2025'),
(3, 8, 'Plan to read', null, '06/03/2016'),
(4, 2, 'Reading', 3.8, '10/10/2022'),
(5, 8, 'On-Hold', 2.5, '05/06/2019'),
(7, 6, 'Dropped', 1.0, '12/11/1950'),
(8, 9, 'Reading', 4.2, '15/02/2020'),
(9, 4, 'On-Hold', 3.5, '18/09/2021'),
(10, 7, 'Completed', 4.8, '25/12/2021'),
(11, 1, 'Plan to read', null, '30/08/2022'),
(3, 5, 'Completed', 5.0, '11/11/2015'),
(4, 8, 'On-Hold', null, '22/07/2020'),
(2, 5, 'Reading', 4.2, '15/01/2024'),
(2, 8, 'Completed', 4.9, '20/12/2023'),
(5, 2, 'Reading', 4.1, '01/04/2023'),
(6, 9, 'Completed', 3.9, '10/12/2024'),
(7, 4, 'Plan to read', null, '05/05/2022'),
(8, 6, 'Reading', 3.0, '28/06/1960'),
(9, 7, 'On-Hold', 2.8, '14/03/2022'),
(10, 1, 'Completed', 4.9, '11/09/2021'),
(11, 10, 'Reading', 5.0, '13/02/2026'),
(1, 5, 'Dropped', 1.5, '10/01/2012'),
(2, 2, 'Reading', 4.7, '10/05/2025'),
(2, 7, 'Completed', 5.0, '20/05/2025'),
(2, 10, 'Reading', 4.4, '28/04/2025'),
(2, 1, 'Completed', 4.5, '05/05/2025'),
(2, 3, 'Reading', 3.8, '15/05/2025'),
(3, 7, 'Reading', 4.3, '09/01/2020'),
(4, 9, 'On-Hold', 3.2, '02/02/2025'),
(5, 4, 'Completed', 4.6, '29/10/2020'),
(6, 6, 'Unfollow', null, '14/07/1975'),
(5, 3, 'Completed', 4.7, '22/11/1990'),
(5, 5, 'Reading', 3.9, '02/12/1990'),
(6, 10, 'Completed', 4.8, '28/04/1942'),
(6, 3, 'Reading', 4.1, '12/04/1942'),
(6, 2, 'Reading', 4.7, '22/04/1942'),
(7, 3, 'Reading', 3.7, '08/08/2018'),
(2, 9, 'Completed', 4.8, '14/05/2025'),
(8, 8, 'Plan to read', null, '12/12/2024');

-- Page
insert into Page (fk_chapterID, pageNumber, pageLink) values
(1, 1, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-001.png'),
(1, 2, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-002.png'),
(1, 3, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-003.png'),
(1, 4, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-004.png'),
(1, 5, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-005.png'),
(1, 6, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-006.png'),
(1, 7, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-007.png'),
(1, 8, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-008.png'),
(1, 9, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-009.png'),
(1, 10, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-010.png'),
(2, 1, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-001.png'),
(2, 2, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-002.png'),
(2, 3, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-003.png'),
(2, 4, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-004.png'),
(2, 5, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-005.png'),
(2, 6, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-006.png'),
(2, 7, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-007.png'),
(2, 8, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-008.png'),
(2, 9, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-009.png'),
(2, 10, 'https://scans.lastation.ru/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0001-010.png'),
(3, 1, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-001.png'),
(3, 2, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-002.png'),
(3, 3, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-003.png'),
(3, 4, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-004.png'),
(3, 5, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-005.png'),
(3, 6, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-006.png'),
(3, 7, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-007.png'),
(3, 8, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-008.png'),
(3, 9, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-009.png'),
(3, 10, 'https://scans.lastation.us/manga/Tanaka-Kun-Wa-Itsumo-Kedaruge/0002-010.png'),

(4, 11, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-011.png'),
(4, 12, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-012.png'),
(4, 13, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-013.png'),
(4, 14, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-014.png'),
(4, 15, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-015.png'),
(4, 16, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-016.png'),
(4, 17, 'https://official.lowee.us/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0130-017.png'),
(5, 11, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-011.png'),
(5, 12, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-012.png'),
(5, 13, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-013.png'),
(5, 14, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-014.png'),
(5, 15, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-015.png'),
(5, 16, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-016.png'),
(5, 17, 'https://official.lowee.ind/manga/Kubo-san-wa-Boku-Mobu-wo-Yurusanai/0135-017.png'),

(6, 12, 'https://jloo.wowpic5.store/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/12.webp'),
(6, 13, 'https://jloo.wowpic5.store/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/13.webp'),
(6, 14, 'https://jloo.wowpic5.store/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/14.webp'),
(6, 15, 'https://jloo.wowpic5.store/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/15.webp'),
(6, 16, 'https://jloo.wowpic5.store/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/16.webp'),
(7, 12, 'https://jloo.wowpic5.italia/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/12.webp'),
(7, 13, 'https://jloo.wowpic5.italia/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/13.webp'),
(7, 14, 'https://jloo.wowpic5.italia/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/14.webp'),
(7, 15, 'https://jloo.wowpic5.italia/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/15.webp'),
(7, 16, 'https://jloo.wowpic5.italia/ii/bEqPbYfoKT0Gm0HlE0afqBJo5q0ZY/16.webp'),

(8, 5, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-005.png'),
(8, 6, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-006.png'),
(8, 7, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-007.png'),
(8, 8, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-008.png'),
(8, 9, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-009.png'),
(8, 10, 'https://official.loweefr/manga/My-Senpai-Is-Annoying/0012-010.png'),
(8, 11, 'https://official.loweefr/manga/My-Senpai-Is-Annoying/0012-011.png'),
(9, 6, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-006.png'),
(9, 7, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-007.png'),
(9, 8, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-008.png'),
(9, 9, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-009.png'),
(9, 10, 'https://official.lowee.fr/manga/My-Senpai-Is-Annoying/0012-010.png'),

(10, 1, 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjDRafQqklrv25Vo-0ri2MsiRBuzmYQV3PQBAKkai-LYgiVv_i-bgkvPZ6C5MWB8MQx-MykDIp3Ru4krLgauR_eMWRze73MIKZH-TPXclTV8hw9EMhud82yb74FaUyFHh4klYvUwmNnOJ2L/s640/bussi-taynna.jpg');