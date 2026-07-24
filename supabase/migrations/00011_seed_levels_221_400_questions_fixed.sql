
-- Level 222: Nervous System
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the main function of the nervous system?','Digest food','Pump blood','Produce hormones','Send and receive signals to control body functions','D','The nervous system transmits electrical signals to coordinate all body functions.'),
  ('What is the largest part of the human brain?','Cerebellum','Brainstem','Medulla','Cerebrum','D','The cerebrum is the largest part of the brain, responsible for thinking, memory, and voluntary actions.'),
  ('What covers and protects nerve fibres, speeding up signal transmission?','Synapse','Axon terminal','Dendrite','Myelin sheath','D','The myelin sheath is a fatty layer around axons that insulates and speeds up nerve impulses.'),
  ('What is a reflex action?','A learned response','A voluntary movement','A digestive process','An automatic, rapid response to a stimulus that bypasses the brain','D','Reflex arcs pass through the spinal cord, producing a fast response without waiting for brain processing.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=222;

-- Level 223: Cardiovascular System
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does blood carry to cells throughout the body?','Carbon dioxide only','Waste only','Oxygen and nutrients','Hormones only','C','Blood transports oxygen, nutrients, hormones, and removes carbon dioxide and waste.'),
  ('What type of blood vessels carry blood away from the heart?','Capillaries','Venules','Veins','Arteries','D','Arteries carry oxygenated blood away from the heart to the body.'),
  ('What type of blood vessels carry blood back to the heart?','Arteries','Capillaries','Arterioles','Veins','D','Veins carry deoxygenated blood back to the heart.'),
  ('What is the normal resting heart rate for an adult?','40–50 bpm','100–120 bpm','60–100 bpm','150–180 bpm','C','A normal adult resting heart rate is 60–100 beats per minute.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=223;

-- Level 229: Ecology Advanced
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a trophic level?','A type of organism','A feeding position in a food chain or food web','A geographic zone','A soil layer','B','Trophic levels describe feeding positions: producers (level 1), primary consumers (level 2), etc.'),
  ('What percentage of energy is typically passed from one trophic level to the next?','100%','50%','75%','10%','D','The 10% rule: only about 10% of energy transfers between trophic levels; the rest is lost as heat.'),
  ('What is the term for all the food chains in an ecosystem connected together?','Energy pyramid','Food web','Biomass chain','Nutrient cycle','B','A food web shows all the interconnected feeding relationships in an ecosystem.'),
  ('Which biome has the highest biodiversity?','Tundra','Desert','Temperate forest','Tropical rainforest','D','Tropical rainforests have the greatest biodiversity of any biome on Earth.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=229;

-- Level 235: Meteorology
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What instrument measures air pressure?','Thermometer','Hygrometer','Anemometer','Barometer','D','A barometer measures atmospheric (air) pressure.'),
  ('What is the difference between weather and climate?','No difference','Climate is daily; weather is long-term','Weather is daily conditions; climate is long-term patterns','Climate is local; weather is global','C','Weather is what you experience day to day; climate is the average pattern over 30+ years.'),
  ('What causes wind?','The Moon''s gravity','Differences in air pressure','Ocean currents','The rotation of Earth only','B','Wind blows from areas of high pressure to areas of low pressure.'),
  ('What is the name of a large rotating storm system with very low pressure at its centre?','Tornado','Blizzard','Cyclone/Hurricane/Typhoon','Monsoon','C','These powerful storms are called hurricanes (Atlantic), typhoons (Pacific), or cyclones (Indian Ocean).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=235;

-- Level 242: Romeo and Juliet
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which two families are feuding in Romeo and Juliet?','Capulet and Montague','Tudor and Plantagenet','Verona and Mantua','Benvolio and Tybalt','A','The Capulets and Montagues are the rival families whose feud drives the tragedy.'),
  ('In which city is Romeo and Juliet set?','Venice','Florence','Rome','Verona','D','Romeo and Juliet is set in Verona, Italy.'),
  ('Who performs the secret marriage of Romeo and Juliet?','The Prince','Friar John','Nurse','Friar Lawrence','D','Friar Lawrence secretly marries Romeo and Juliet, hoping to end the families'' feud.'),
  ('How does Juliet die?','She drowns','She is poisoned by her family','She stabs herself with Romeo''s dagger','She drinks the poison','C','Finding Romeo dead, Juliet stabs herself with his dagger rather than live without him.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=242;

-- Level 243: Macbeth
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who propels Macbeth to murder King Duncan?','Banquo','The witches and Lady Macbeth','Macduff','Malcolm','B','The three witches'' prophecy and Lady Macbeth''s ambition push Macbeth to murder.'),
  ('What do the three witches tell Macbeth at the start of the play?','He will die in battle','He will become King of Scotland','He will marry a queen','He will live forever','B','The witches prophesy that Macbeth will become Thane of Cawdor, then King.'),
  ('What famous line shows Lady Macbeth''s guilt?','Something wicked this way comes','Out, damned spot!','Is this a dagger which I see before me?','Double, double toil and trouble','B','"Out, damned spot!" is Lady Macbeth''s tortured cry as she hallucinates bloodstains she cannot wash away.'),
  ('Who ultimately kills Macbeth?','Banquo''s ghost','Malcolm','Macduff','Fleance','C','Macduff kills Macbeth in the final battle, fulfilling the witches'' prophecy.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=243;

-- Level 248: Harper Lee
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who is the narrator of "To Kill a Mockingbird"?','Tom Robinson','Boo Radley','Atticus Finch','Scout Finch','D','Scout Finch (Jean Louise) narrates the story as an adult, recalling her childhood.'),
  ('Who does Atticus Finch defend in the trial?','Boo Radley','Bob Ewell','Dill Harris','Tom Robinson','D','Atticus Finch, a lawyer, defends Tom Robinson, a Black man falsely accused of assaulting a white woman.'),
  ('What does the mockingbird symbolize in the novel?','Evil','Racism','Injustice','Innocence','D','The mockingbird symbolizes innocence — "it''s a sin to kill a mockingbird" because it only sings.'),
  ('In which US state is the story set?','Mississippi','Georgia','Tennessee','Alabama','D','The novel is set in the fictional town of Maycomb, Alabama during the 1930s.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=248;

-- Level 262: Mental Health
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is anxiety?','Permanent happiness','A state of extreme hunger','Excessive worry or fear that is hard to control','A type of physical illness only','C','Anxiety is a mental health condition characterised by excessive, persistent worry and fear.'),
  ('Which of these is a healthy way to manage stress?','Bottle up your feelings','Exercise and deep breathing','Avoid all challenges','Sleep only','B','Exercise, deep breathing, and talking to someone are healthy evidence-based stress management strategies.'),
  ('What is mindfulness?','Thinking about the future only','Ignoring your feelings','Being fully present and aware of your thoughts and surroundings without judgment','A type of medication','C','Mindfulness is the practice of present-moment awareness — proven to reduce stress and anxiety.'),
  ('What should you do if you feel overwhelmed or depressed?','Ignore the feeling','Talk to a trusted person or mental health professional','Stay silent and alone','Pretend everything is fine','B','Seeking help from a trusted adult, counsellor, or helpline is the right action when feeling overwhelmed.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=262;

-- Level 268: Financial Literacy
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a budget?','A type of bank loan','A plan for managing income and expenses','A tax form','An investment account','B','A budget is a financial plan that tracks income and allocates money for expenses and savings.'),
  ('What does "saving" mean?','Spending all your money','Investing in stocks','Setting aside money for future use instead of spending it now','Taking out a loan','C','Saving means keeping a portion of your income for future needs or emergencies.'),
  ('What is compound interest?','Interest paid once only','Interest on the original amount only','Tax on savings','Interest earned on both the original amount and previously earned interest','D','Compound interest grows faster than simple interest because you earn interest on your interest.'),
  ('What is a credit score?','The amount of cash you have','A number representing your creditworthiness based on borrowing history','The interest rate on a loan','Your annual income','B','A credit score shows lenders how reliably you repay debts — higher scores get better loan terms.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=268;

-- Level 283: Cybersecurity Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is phishing?','A type of computer virus','A firewall setting','A gaming technique','A scam where attackers trick you into revealing personal information','D','Phishing uses fake emails or websites to steal passwords, credit card numbers, or other data.'),
  ('What makes a password strong?','Your name and birthday','A mix of upper/lowercase letters, numbers, and symbols','A single word','Your phone number','B','Strong passwords use a combination of character types and are long, unique, and unpredictable.'),
  ('What does HTTPS indicate in a web address?','High-traffic page','The website is encrypted and secure','A fast website','The page uses HD graphics','B','HTTPS (with the padlock icon) means data between your browser and the website is encrypted.'),
  ('What is malware?','A type of antivirus program','Software designed to damage or gain unauthorised access to computer systems','A network cable','A type of programming language','B','Malware (malicious software) includes viruses, ransomware, spyware, and trojans.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=283;

-- Level 289: Python Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which function is used to display output in Python?','display()','write()','echo()','print()','D','print() outputs text or values to the console in Python.'),
  ('How do you create a comment in Python?','// comment','/* comment */','-- comment','# comment','D','Python uses # to start a single-line comment.'),
  ('What does the len() function do in Python?','Converts to lowercase','Returns the number of items in a sequence','Adds numbers together','Prints a list','B','len() returns the length (number of items) of a string, list, or other sequence.'),
  ('Which keyword is used to define a function in Python?','function','def','fun','define','B','def is used to define a function in Python: def my_function():')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=289;

-- Level 302: World Religions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c,d, ans, expl FROM quiz_levels, (VALUES
  ('What is the holy book of Islam?','The Bible','The Torah','The Vedas','The Quran','D','The Quran is the holy scripture of Islam, believed to be the word of Allah as revealed to Muhammad.'),
  ('What is the holy book of Christianity?','The Torah','The Quran','The Bible','The Vedas','C','The Bible (comprising the Old and New Testaments) is the central sacred text of Christianity.'),
  ('Who is the founder of Buddhism?','Muhammad','Jesus','Guru Nanak','Siddhartha Gautama (the Buddha)','D','Siddhartha Gautama, who became the Buddha, founded Buddhism in ancient India in the 5th century BC.'),
  ('Which religion is associated with the concept of karma and reincarnation?','Christianity','Judaism','Buddhism and Hinduism','Islam','C','Both Buddhism and Hinduism teach karma (actions have consequences) and reincarnation (rebirth).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=302;

-- Level 322: General Knowledge II
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the smallest planet in our solar system?','Pluto','Earth','Venus','Mercury','D','Mercury is the smallest planet in the solar system (Pluto is now a dwarf planet).'),
  ('What gas makes up most of Earth''s atmosphere?','Oxygen','Carbon dioxide','Argon','Nitrogen','D','Nitrogen makes up about 78% of Earth''s atmosphere; oxygen is about 21%.'),
  ('What is the chemical formula for table salt?','NaOH','KCl','CaCO₃','NaCl','D','Table salt is sodium chloride — NaCl.'),
  ('How many sides does a hexagon have?','5','8','7','6','D','A hexagon has 6 sides.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=322;

-- Level 323: General Knowledge III
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which river is the longest in the world?','Amazon','Mississippi','Congo','Nile','D','The Nile (approximately 6,650 km) is generally considered the world''s longest river.'),
  ('Which country has the largest population?','United States','India','Russia','China','D','China has the world''s largest population at over 1.4 billion people.'),
  ('What is the capital of Canada?','Toronto','Vancouver','Montreal','Ottawa','D','Ottawa is the capital of Canada — not Toronto, which is the largest city.'),
  ('In which year did the Berlin Wall fall?','1985','1992','1987','1989','D','The Berlin Wall fell on November 9, 1989, a pivotal moment ending the Cold War.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=323;

-- Level 324: General Knowledge IV
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a synonym for "brave"?','Cowardly','Timid','Nervous','Courageous','D','"Courageous" is a synonym for brave — both mean showing courage in the face of danger.'),
  ('What is an antonym for "ancient"?','Old','Historic','Modern','Antique','C','"Modern" is the opposite of "ancient".'),
  ('Which punctuation mark introduces a list?','Semi-colon','Comma','Full stop','Colon','D','A colon (:) is used to introduce a list or explanation.'),
  ('What literary device is used in "The wind howled angrily"?','Simile','Alliteration','Metaphor','Personification','D','Personification gives wind the human quality of howling angrily.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=324;

-- Level 325: General Knowledge V
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is 7 × 8?','54','48','64','56','D','7 × 8 = 56.'),
  ('What is 25% of 80?','15','25','30','20','D','25% of 80 = 0.25 × 80 = 20.'),
  ('If a = 3 and b = 4, what is a² + b²?','25','14','20','12','A','3² + 4² = 9 + 16 = 25.'),
  ('What is the perimeter of a square with side 9 cm?','81 cm','36 cm','45 cm','18 cm','B','Perimeter = 4 × 9 = 36 cm.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=325;

-- Level 351: World Records
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the tallest building in the world?','Shanghai Tower','One World Trade Center','Burj Khalifa','Taipei 101','C','The Burj Khalifa in Dubai, UAE (828 m) is the world''s tallest building.'),
  ('What is the largest country by land area?','China','Canada','USA','Russia','D','Russia is the largest country in the world, covering over 17 million km².'),
  ('What is the deepest lake in the world?','Lake Superior','Caspian Sea','Lake Victoria','Lake Baikal','D','Lake Baikal in Russia (1,642 m deep) is the world''s deepest lake.'),
  ('What is the longest river in South America?','Orinoco','Paraná','Rio de la Plata','Amazon','D','The Amazon River is the world''s largest by discharge and one of its longest rivers.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=351;

-- Level 365: Climate Change
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the primary cause of current climate change?','Solar flares','Volcanic eruptions','Ocean currents','Human burning of fossil fuels releasing greenhouse gases','D','Scientific consensus: burning fossil fuels releases CO₂, intensifying the greenhouse effect.'),
  ('What is global warming?','Cooling of the ocean floor','Increase in average global temperature due to greenhouse gases','Natural heating of the Earth','The warming of the Sun','B','Global warming is the long-term rise in average global temperatures driven by human activities.'),
  ('What international agreement aimed to limit global warming to 1.5°C?','Kyoto Accord','Copenhagen Treaty','Montreal Protocol','Paris Agreement','D','The Paris Agreement (2015) set a global target to limit warming to 1.5–2°C above pre-industrial levels.'),
  ('Which of these is NOT a greenhouse gas?','Methane','Nitrous oxide','Oxygen','Carbon dioxide','C','Oxygen (O₂) is not a greenhouse gas. CO₂, methane, and nitrous oxide are major greenhouse gases.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=365;

-- Level 380: Endangered Species
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does "endangered" mean for a species?','Very common','Fully protected','Extinct','At serious risk of extinction','D','An endangered species faces a very high risk of extinction in the near future.'),
  ('Which animal is critically endangered and known for its black and white coat?','Polar bear','Snow leopard','African elephant','Giant panda','D','The giant panda has been critically endangered due to habitat loss, though conservation has helped numbers recover.'),
  ('What is the main cause of most species becoming endangered?','Natural disasters','Space weather','Climate change only','Habitat destruction by humans','D','Habitat destruction (deforestation, urban development) is the leading cause of species endangerment.'),
  ('What organisation maintains the "Red List" of threatened species?','WWF','Greenpeace','IUCN (International Union for Conservation of Nature)','United Nations','C','The IUCN Red List is the world''s most comprehensive inventory of threatened plant and animal species.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=380;

-- Level 392: Ultimate Maths Challenge
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Solve: 2x² - 8 = 0','x = ±4','x = ±2','x = 4','x = 2','B','2x² = 8; x² = 4; x = ±2.'),
  ('What is the sum of interior angles of a pentagon?','360°','450°','540°','720°','C','Sum of interior angles = (n−2)×180° = (5−2)×180° = 3×180° = 540°.'),
  ('If sin(30°) = 0.5, what is sin(150°)?','0','−0.5','1','0.5','D','sin(150°) = sin(180°−30°) = sin(30°) = 0.5.'),
  ('What is the derivative of x³?','x²','2x','3x²','3x','C','d/dx(x³) = 3x² by the power rule.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=392;

-- Level 395: MEGA Mix I
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the speed of light in a vacuum?','200,000 km/s','150,000 km/s','250,000 km/s','300,000 km/s','D','Light travels at approximately 299,792 km/s — often rounded to 300,000 km/s.'),
  ('Who was the first woman to win a Nobel Prize?','Rosalind Franklin','Dorothy Hodgkin','Ada Lovelace','Marie Curie','D','Marie Curie won the Nobel Prize in Physics (1903) and Chemistry (1911).'),
  ('What is the cube of 5?','25','15','75','125','D','5³ = 5 × 5 × 5 = 125.'),
  ('In which country did the Renaissance begin?','France','Spain','Germany','Italy','D','The Renaissance originated in Italy (Florence) in the 14th century.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=395;

-- Level 396: MEGA Mix II
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the capital of South Africa''s government?','Cape Town','Johannesburg','Durban','Pretoria','D','Pretoria is the executive capital of South Africa (Cape Town is the legislative capital).'),
  ('Which element is represented by the symbol Fe?','Fluorine','Francium','Iron','Fermium','C','Fe comes from the Latin word "ferrum" — it is the symbol for iron.'),
  ('What is 12! (12 factorial)?','120','479,001,600','3,628,800','39,916,800','B','12! = 479,001,600.'),
  ('Who composed the opera "The Magic Flute"?','Beethoven','Bach','Haydn','Mozart','D','Wolfgang Amadeus Mozart composed Die Zauberflöte (The Magic Flute) in 1791.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=396;

-- Level 397: MEGA Mix III
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the longest bone in the human body?','Tibia','Fibula','Humerus','Femur','D','The femur (thighbone) is the longest and strongest bone in the human body.'),
  ('Which country has the most UNESCO World Heritage Sites?','Spain','China','France','Italy','D','Italy has the most UNESCO World Heritage Sites of any country.'),
  ('What does DNA stand for?','Deoxyribonucleic Acid','Deoxyribose Nuclear Array','Digital Nucleic Analysis','Differential Nucleotide Arrangement','A','DNA = Deoxyribonucleic Acid — the molecule carrying genetic information.'),
  ('In Shakespeare''s plays, what is a "soliloquy"?','A conversation between two characters','A speech made alone on stage revealing inner thoughts','A duet performed by two actors','A fight scene','B','A soliloquy is when a character speaks their thoughts aloud while alone on stage.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=397;

-- Level 398: MEGA Mix IV
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the currency of Japan?','Yuan','Won','Baht','Yen','D','The Japanese Yen (JPY) is the currency of Japan.'),
  ('What is Avogadro''s number (approximately)?','6.02 × 10²³','1.67 × 10⁻²⁷','3.14 × 10⁸','9.81 × 10⁻³','A','Avogadro''s number ≈ 6.022 × 10²³ particles per mole of substance.'),
  ('How many keys does a standard piano have?','72','76','80','88','D','A standard piano has 88 keys — 52 white and 36 black.'),
  ('What is the study of earthquakes called?','Volcanology','Geology','Meteorology','Seismology','D','Seismology is the scientific study of earthquakes and seismic waves.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=398;

-- Level 399: MEGA Mix V
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the powerhouse of the cell?','Nucleus','Ribosome','Chloroplast','Mitochondria','D','Mitochondria produce ATP (energy) through cellular respiration.'),
  ('Who wrote "Pride and Prejudice"?','Charlotte Bronte','Mary Shelley','George Eliot','Jane Austen','D','Jane Austen published Pride and Prejudice in 1813.'),
  ('What is 0.1 + 0.2 rounded to 1 decimal place?','0.2','0.4','0.3','0.5','C','0.1 + 0.2 = 0.3 (though floating-point arithmetic gives 0.30000000000000004 in computers).'),
  ('Which planet has the most moons in our solar system?','Uranus','Neptune','Jupiter','Saturn','D','Saturn has the most confirmed moons — over 140 as of recent discovery counts.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=399;

-- Level 350: Maths Challenge Puzzles (FIXED)
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('A snail climbs 3 m up a wall each day and slides 1 m back each night. The wall is 10 m. On which day does it reach the top?','Day 8','Day 10','Day 5','Day 6','C','End of day 4 the snail is at 8 m. Day 5 it climbs 3 m to 11 m, reaching the top before sliding back.'),
  ('If 3 cats catch 3 mice in 3 minutes, how long does it take 1 cat to catch 1 mouse?','9 minutes','1 minute','6 minutes','3 minutes','D','Each cat catches 1 mouse in 3 minutes — the rate does not change with group size.'),
  ('What is the next prime number after 23?','27','25','29','31','C','29 is the next prime after 23 — it has no factors other than 1 and itself.'),
  ('A rectangle has a perimeter of 36 cm and a length of 12 cm. What is its width?','8 cm','7 cm','9 cm','6 cm','D','Perimeter = 2(L+W) → 36 = 2(12+W) → W = 6 cm.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=350;
