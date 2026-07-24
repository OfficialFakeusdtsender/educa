
-- ── LEVELS 131–180: WORLD HISTORY ──
INSERT INTO quiz_levels (level_number, title, description) VALUES
(131,'Ancient Egypt','Pharaohs, pyramids, hieroglyphics, and the Nile'),
(132,'Ancient Greece','City-states, democracy, philosophy, and mythology'),
(133,'Ancient Rome','The Republic, the Empire, Julius Caesar, and Roman law'),
(134,'Ancient China','Dynasties, the Great Wall, silk, and Confucius'),
(135,'Ancient India','Indus Valley, Maurya Empire, and early religions'),
(136,'Mesopotamia','The cradle of civilization: Sumer, Babylon, and writing'),
(137,'The Stone Age','Early humans, tools, cave paintings, and the Ice Age'),
(138,'The Bronze Age','Metalworking, trade networks, and early cities'),
(139,'The Iron Age','Iron tools, Celtic peoples, and early warfare'),
(140,'The Persian Empire','Cyrus the Great, Darius, Xerxes, and the Persian Wars'),
(141,'Alexander the Great','Macedonian conquests and the spread of Greek culture'),
(142,'The Roman Republic','Senate, consuls, Punic Wars, and Julius Caesar'),
(143,'The Fall of Rome','Invasions, economic decline, and the split of the empire'),
(144,'The Byzantine Empire','Constantinople, Justinian, and Eastern Roman heritage'),
(145,'The Islamic Golden Age','Science, mathematics, trade, and the caliphates'),
(146,'The Viking Age','Norse explorers, raids, settlements, and mythology'),
(147,'The Feudal System','Lords, vassals, serfs, and medieval social structure'),
(148,'The Crusades','Religious wars, knights, and the Holy Land'),
(149,'The Mongol Empire','Genghis Khan, conquests, and the Silk Road'),
(150,'The Black Death','Plague, population collapse, and social upheaval'),
(151,'The Renaissance','Art, science, humanism, and the rebirth of learning'),
(152,'The Age of Exploration','Columbus, Vasco da Gama, Magellan, and new trade routes'),
(153,'The Protestant Reformation','Luther, Calvin, Henry VIII, and religious revolution'),
(154,'The Ottoman Empire','Suleiman the Magnificent, Istanbul, and Islamic rule'),
(155,'The Scientific Revolution','Copernicus, Galileo, Newton, and the new worldview'),
(156,'The Slave Trade','Triangular trade, the Middle Passage, and abolition'),
(157,'The American Revolution','Liberty, the Declaration of Independence, and the new nation'),
(158,'The French Revolution','Liberty, equality, the guillotine, and Napoleon'),
(159,'The Industrial Revolution','Steam power, factories, urbanization, and child labor'),
(160,'The Napoleonic Wars','Napoleon''s rise, conquests, and final defeat'),
(161,'Imperialism and Colonialism','European powers carving up Africa and Asia'),
(162,'World War I','Assassination, trenches, alliances, and the Treaty of Versailles'),
(163,'The Russian Revolution','Tsar Nicholas, Lenin, the Bolsheviks, and communism'),
(164,'The Great Depression','Wall Street Crash, unemployment, and the New Deal'),
(165,'World War II','Hitler, the Holocaust, D-Day, and the atomic bomb'),
(166,'The Cold War','USA vs USSR, nuclear race, and the Iron Curtain'),
(167,'The Korean War','Division of Korea, UN forces, and ceasefire'),
(168,'The Vietnam War','Guerrilla warfare, the draft, and US withdrawal'),
(169,'The Civil Rights Movement','MLK, Rosa Parks, segregation, and the March on Washington'),
(170,'The Space Race','Sputnik, Moon landing, and the race to orbit'),
(171,'The End of the Cold War','Reagan, Gorbachev, the Berlin Wall, and USSR collapse'),
(172,'Nelson Mandela and Apartheid','South African segregation and its end'),
(173,'The Gulf Wars','Desert Storm, Iraq invasion, and Middle East conflict'),
(174,'Ancient Civilizations Quiz','Mixed questions on early civilizations'),
(175,'Medieval History','Knights, castles, feudalism, and the Church'),
(176,'Modern History Mix','20th-century events, leaders, and turning points'),
(177,'Famous Historical Figures','Leaders, scientists, and revolutionaries'),
(178,'Historical Geography','Where key events happened on the map'),
(179,'Inventions That Changed History','Printing press, steam engine, internet'),
(180,'Timeline Challenge','Put major events in correct chronological order');

-- ── LEVELS 181–220: GEOGRAPHY ──
INSERT INTO quiz_levels (level_number, title, description) VALUES
(181,'Continents and Oceans','The 7 continents and 5 oceans'),
(182,'Countries of Africa','Nations, capitals, and landmarks of Africa'),
(183,'Countries of Europe','Nations, capitals, and geography of Europe'),
(184,'Countries of Asia','Nations, capitals, and geography of Asia'),
(185,'Countries of the Americas','North, Central, and South America'),
(186,'Countries of Oceania','Australia, New Zealand, and Pacific islands'),
(187,'World Capitals','Match countries with their capital cities'),
(188,'Mountain Ranges','Himalayas, Alps, Andes, Rockies, and more'),
(189,'Rivers of the World','Nile, Amazon, Yangtze, Mississippi, and Congo'),
(190,'Deserts of the World','Sahara, Gobi, Atacama, and Arabian deserts'),
(191,'Rainforests','Amazon, Congo, and Southeast Asian rainforests'),
(192,'World Flags','Identify countries by their flags'),
(193,'Time Zones','How time zones work around the world'),
(194,'Climate Zones','Tropical, temperate, polar, and arid zones'),
(195,'Natural Wonders','Grand Canyon, Great Barrier Reef, Victoria Falls'),
(196,'Human Geography','Population, migration, and urbanization'),
(197,'Physical Geography','Plate tectonics, erosion, and landforms'),
(198,'Economic Geography','Trade, resources, and GDP by region'),
(199,'Map Reading Skills','Scales, keys, coordinates, and compass'),
(200,'World Geography Mix','Mixed geography challenge');

-- ── LEVELS 201–220: ADVANCED MATH ──
INSERT INTO quiz_levels (level_number, title, description) VALUES
(201,'Linear Equations','Solving equations with one variable'),
(202,'Simultaneous Equations','Two equations, two unknowns'),
(203,'Quadratic Equations','Factoring, completing the square, and the formula'),
(204,'Indices and Powers','Laws of indices and scientific notation'),
(205,'Surds and Irrationals','Simplifying square roots and irrational numbers'),
(206,'Coordinate Geometry','Plotting points, gradient, and straight-line equations'),
(207,'Trigonometry Basics','Sine, cosine, tangent, and right-angled triangles'),
(208,'Pythagoras Theorem','Finding the hypotenuse and missing sides'),
(209,'Circles','Area, circumference, arc length, and sectors'),
(210,'Volume and Surface Area','Cubes, cylinders, cones, and spheres'),
(211,'Statistics','Mean, median, mode, range, and frequency tables'),
(212,'Probability Advanced','Tree diagrams, conditional probability, and combinations'),
(213,'Sets and Venn Diagrams','Union, intersection, and set notation'),
(214,'Sequences and Series','Arithmetic and geometric sequences'),
(215,'Functions','Domain, range, and function notation'),
(216,'Inequalities','Solving and graphing linear inequalities'),
(217,'Financial Mathematics','Interest, tax, profit, loss, and budgeting'),
(218,'Vectors','Direction, magnitude, and vector operations'),
(219,'Matrices','Addition, multiplication, and determinants'),
(220,'Calculus Introduction','Limits, derivatives, and basic integration');

-- ── NOW INSERT QUESTIONS FOR ALL NEW LEVELS ──

-- Level 131: Ancient Egypt
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which river was central to ancient Egyptian civilization?','Congo','Nile','Tigris','Euphrates','B','The Nile provided water, fertile soil, and transportation for ancient Egypt.'),
  ('What was the title given to ancient Egyptian rulers?','Emperor','Sultan','Pharaoh','King','C','The ruler of ancient Egypt was called a Pharaoh, believed to be a god on Earth.'),
  ('What writing system did ancient Egyptians use?','Cuneiform','Alphabet','Hieroglyphics','Sanskrit','C','Ancient Egyptians wrote using hieroglyphics — a system of picture symbols.'),
  ('What was the purpose of the pyramids?','Grain storage','Temples for worship','Tombs for pharaohs','Administrative centres','C','The great pyramids were built as tombs to protect pharaohs in the afterlife.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=131;

-- Level 132: Ancient Greece
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which city-state is known as the birthplace of democracy?','Sparta','Corinth','Athens','Thebes','C','Athens developed the world''s first democratic system of government.'),
  ('What were the ancient Greek city-states called?','Empires','Polis','Provinces','Dominions','B','A polis (plural: poleis) was a self-governing Greek city-state.'),
  ('Who was the ancient Greek philosopher who taught Alexander the Great?','Socrates','Plato','Aristotle','Homer','C','Aristotle was tutor to Alexander the Great and one of history''s greatest philosophers.'),
  ('What were the Olympic Games originally held to honor?','Ares, god of war','Zeus, king of the gods','Apollo, god of sun','Athena, goddess of wisdom','B','The ancient Olympic Games were a religious festival honoring Zeus, held in Olympia.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=132;

-- Level 133: Ancient Rome
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('According to legend, who founded Rome?','Romulus and Remus','Julius and Augustus','Mars and Venus','Brutus and Cassius','A','Roman legend says the twin brothers Romulus and Remus founded Rome in 753 BC.'),
  ('What was the governing body of the Roman Republic called?','The Forum','The Senate','The Colosseum','The Praetorium','B','The Roman Senate was the main governing council of the Roman Republic.'),
  ('Who was the first Roman Emperor?','Julius Caesar','Mark Antony','Nero','Augustus (Octavian)','D','Augustus (formerly Octavian) became Rome''s first emperor after defeating Mark Antony.'),
  ('What language did the Romans speak?','Greek','Italian','Latin','Etruscan','C','Latin was the official language of ancient Rome, and it evolved into the Romance languages.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=133;

-- Level 134: Ancient China
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which dynasty built the original Great Wall of China?','Han','Tang','Qing','Qin','D','The Qin dynasty under Emperor Qin Shi Huang began construction of the Great Wall.'),
  ('What ancient trade route connected China to the West?','The Spice Route','The Amber Road','The Silk Road','The Gold Path','C','The Silk Road was a network of trade routes connecting China with Central Asia and Europe.'),
  ('Who founded Confucianism, a major Chinese philosophy?','Laozi','Buddha','Sun Tzu','Confucius','D','Confucius (551–479 BC) developed a philosophy emphasizing morality, family, and social harmony.'),
  ('What did China invent that later revolutionized communication worldwide?','The wheel','Paper and printing','The compass only','Gunpowder only','B','China invented paper, printing, gunpowder, and the compass — four great inventions.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=134;

-- Level 141: Alexander the Great
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Where was Alexander the Great born?','Athens','Sparta','Corinth','Macedonia','D','Alexander was born in Pella, the capital of ancient Macedonia, in 356 BC.'),
  ('Who was Alexander''s father?','Aristotle','Philip II','Perseus','Darius','B','Philip II of Macedon was Alexander''s father, who first united the Greek city-states.'),
  ('Which empire did Alexander defeat to become ruler of Persia?','Roman Empire','Ottoman Empire','Achaemenid Persian Empire','Mongol Empire','C','Alexander defeated the Achaemenid Persian Empire under Darius III.'),
  ('At what age did Alexander the Great die?','36','42','28','32','D','Alexander died in Babylon in 323 BC at just 32 years of age.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=141;

-- Level 151: The Renaissance
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('The Renaissance began in which country?','France','England','Germany','Italy','D','The Renaissance originated in Italy in the 14th century, starting in Florence.'),
  ('What does "Renaissance" mean?','Revolution','Rebirth','Enlightenment','Reform','B','Renaissance is French for "rebirth" — it marked a revival of classical art and learning.'),
  ('Who painted the Mona Lisa?','Michelangelo','Raphael','Botticelli','Leonardo da Vinci','D','Leonardo da Vinci painted the Mona Lisa (c.1503–19), one of the world''s most famous artworks.'),
  ('Who painted the ceiling of the Sistine Chapel?','Leonardo da Vinci','Raphael','Donatello','Michelangelo','D','Michelangelo painted the Sistine Chapel ceiling between 1508 and 1512.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=151;

-- Level 157: American Revolution
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Against which country did the American colonies fight for independence?','France','Spain','Britain','Portugal','C','The thirteen American colonies declared independence from Great Britain in 1776.'),
  ('In which year was the Declaration of Independence signed?','1783','1789','1774','1776','D','The Declaration of Independence was adopted on July 4, 1776.'),
  ('Who was the main author of the Declaration of Independence?','Benjamin Franklin','George Washington','John Adams','Thomas Jefferson','D','Thomas Jefferson was the principal author of the Declaration of Independence.'),
  ('Who became the first President of the United States?','John Adams','Benjamin Franklin','Thomas Jefferson','George Washington','D','George Washington became the first US President in 1789.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=157;

-- Level 158: French Revolution
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which French king was executed during the Revolution?','Louis XIV','Louis XVI','Louis XVIII','Charles X','B','King Louis XVI was guillotined on January 21, 1793, during the Reign of Terror.'),
  ('What was the famous prison stormed at the start of the Revolution?','Palace of Versailles','The Louvre','The Bastille','The Panthéon','C','The storming of the Bastille on July 14, 1789 is considered the start of the Revolution.'),
  ('What were the three ideals of the French Revolution?','Faith, Hope, Charity','Liberty, Equality, Fraternity','Honor, Duty, Country','Truth, Justice, Freedom','B','Liberté, Égalité, Fraternité became the national motto of France.'),
  ('Who rose to power after the French Revolution?','Robespierre','Louis XVIII','Marie Antoinette','Napoleon Bonaparte','D','Napoleon Bonaparte seized power in 1799, eventually crowning himself Emperor in 1804.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=158;

-- Level 162: World War I
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What event triggered the start of World War I?','The sinking of the Lusitania','The invasion of Belgium','The assassination of Archduke Franz Ferdinand','The signing of the Triple Alliance','C','The assassination of Archduke Franz Ferdinand of Austria-Hungary on June 28, 1914 triggered WWI.'),
  ('Which countries formed the Allied Powers in WWI?','Germany, Austria-Hungary, Ottoman Empire','France, Britain, Russia, (later USA)','Germany, Italy, Japan','Britain, Spain, Portugal','B','The main Allied Powers were France, Britain, Russia, and later the United States.'),
  ('What was the name of the long defensive fighting lines used in WWI?','Maginot Lines','Battle Lines','Trenches','Foxholes','C','Trench warfare defined WWI — miles of muddy trenches stretched across Europe.'),
  ('In which year did WWI end?','1916','1920','1919','1918','D','World War I ended on November 11, 1918, the Armistice Day.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=162;

-- Level 165: World War II
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who was the leader of Nazi Germany?','Mussolini','Stalin','Hirohito','Adolf Hitler','D','Adolf Hitler led Nazi Germany from 1933 until his death in April 1945.'),
  ('What event brought the USA into World War II?','D-Day','The fall of France','The bombing of Pearl Harbor','The invasion of Poland','C','Japan attacked the US naval base at Pearl Harbor, Hawaii on December 7, 1941.'),
  ('What was D-Day?','The bombing of Hiroshima','The surrender of Germany','The Allied invasion of Normandy, France, on June 6, 1944','The liberation of Paris','C','D-Day (June 6, 1944) was the largest seaborne invasion in history, opening a Western Front.'),
  ('In which year did World War II end?','1944','1947','1946','1945','D','WWII ended in 1945: Germany surrendered May 8 (V-E Day) and Japan surrendered September 2 (V-J Day).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=165;

-- Level 169: Civil Rights Movement
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who delivered the "I Have a Dream" speech?','Malcolm X','Rosa Parks','John Lewis','Martin Luther King Jr.','D','Dr. Martin Luther King Jr. delivered his famous speech during the March on Washington in 1963.'),
  ('What did Rosa Parks refuse to do in 1955?','Pay a bus fare','Give up her seat on a bus to a white passenger','March in a parade','Sign a petition','B','Rosa Parks'' refusal to give up her seat triggered the Montgomery Bus Boycott in 1955.'),
  ('What was the Civil Rights Act of 1964?','A law creating new states','A law ending the Vietnam War','A law banning racial discrimination in public places and employment','A law giving women the vote','C','The Civil Rights Act of 1964 outlawed discrimination based on race, color, religion, sex, or national origin.'),
  ('What does the term "segregation" mean in this context?','Integration of races','Forced separation of people by race','Economic inequality','Political discrimination','B','Racial segregation was the enforced separation of black and white Americans in public life.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=169;

-- Level 170: The Space Race
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which country launched the first artificial satellite?','USA','China','Soviet Union','France','C','The Soviet Union launched Sputnik 1 on October 4, 1957.'),
  ('In which year did Neil Armstrong walk on the Moon?','1967','1972','1971','1969','D','Neil Armstrong and Buzz Aldrin landed on the Moon on July 20, 1969, during Apollo 11.'),
  ('What was the name of the first human spaceflight mission?','Apollo 1','Gemini 1','Mercury 3','Vostok 1','D','Yuri Gagarin orbited Earth on April 12, 1961 aboard Vostok 1.'),
  ('What famous words did Neil Armstrong say when first stepping on the Moon?','One giant leap for the USA','We came, we saw, we conquered','The Eagle has landed','That''s one small step for man, one giant leap for mankind','D','Armstrong''s famous words: "That''s one small step for man, one giant leap for mankind."')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=170;

-- Level 181: Continents and Oceans
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How many continents are there on Earth?','5','8','6','7','D','The 7 continents are: Africa, Antarctica, Asia, Australia, Europe, North America, South America.'),
  ('Which is the largest continent?','Africa','Europe','North America','Asia','D','Asia is the world''s largest continent, covering about 44.6 million km².'),
  ('Which is the largest ocean?','Atlantic','Arctic','Indian','Pacific','D','The Pacific Ocean is the largest and deepest ocean, covering more than 165 million km².'),
  ('Which continent has no permanent human population?','Arctic','Greenland','Antarctica','Sahara','C','Antarctica has no permanent residents — only scientists on temporary research stations.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=181;

-- Level 187: World Capitals
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the capital of France?','Lyon','Marseille','Nice','Paris','D','Paris is the capital and largest city of France.'),
  ('What is the capital of Australia?','Sydney','Melbourne','Brisbane','Canberra','D','Canberra is the capital of Australia — not Sydney, which is the largest city.'),
  ('What is the capital of Brazil?','Rio de Janeiro','São Paulo','Salvador','Brasília','D','Brasília is the capital of Brazil, purpose-built and inaugurated in 1960.'),
  ('What is the capital of Japan?','Osaka','Kyoto','Yokohama','Tokyo','D','Tokyo is the capital and largest city of Japan.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=187;

-- Level 195: Natural Wonders
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('On which river are the Victoria Falls located?','Congo','Nile','Zambezi','Niger','C','Victoria Falls, one of the world''s largest waterfalls, is on the Zambezi River between Zimbabwe and Zambia.'),
  ('In which country is the Grand Canyon?','Canada','Mexico','Australia','United States','D','The Grand Canyon is in Arizona, USA, carved by the Colorado River.'),
  ('The Great Barrier Reef is located off the coast of which country?','New Zealand','Indonesia','Philippines','Australia','D','The Great Barrier Reef lies off the northeast coast of Queensland, Australia.'),
  ('Which is the highest mountain in the world?','K2','Kangchenjunga','Lhotse','Mount Everest','D','Mount Everest (8,849 m) in the Himalayas is the world''s highest peak.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=195;

-- Level 201: Linear Equations
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Solve: 3x + 7 = 22','3','4','6','5','D','3x = 22 − 7 = 15; x = 5.'),
  ('Solve: 2x − 4 = 10','5','8','6','7','D','2x = 14; x = 7.'),
  ('Solve: 5x = 35','5','8','6','7','D','x = 35 ÷ 5 = 7.'),
  ('Solve: x/4 + 3 = 7','8','20','12','16','D','x/4 = 4; x = 16.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=201;

-- Level 208: Pythagoras Theorem
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('State Pythagoras'' theorem for a right triangle with sides a, b and hypotenuse c.','a+b=c','a²-b²=c²','a×b=c²','a²+b²=c²','D','Pythagoras'' theorem: a² + b² = c², where c is the hypotenuse.'),
  ('A right triangle has legs 3 and 4. What is the hypotenuse?','6','7','5','8','C','3² + 4² = 9 + 16 = 25; √25 = 5.'),
  ('A right triangle has one leg 5 and hypotenuse 13. Find the other leg.','10','11','8','12','D','13² − 5² = 169 − 25 = 144; √144 = 12.'),
  ('A ladder 10 m long leans against a wall. Its foot is 6 m from the wall. How high does it reach?','7 m','9 m','6 m','8 m','D','10² − 6² = 100 − 36 = 64; √64 = 8 m.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=208;

-- Level 209: Circles
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the formula for the circumference of a circle?','C = πr²','C = 2πr²','C = πd²','C = 2πr','D','Circumference = 2πr (or πd, where d is the diameter).'),
  ('What is the formula for the area of a circle?','A = 2πr','A = πd','A = πr','A = πr²','D','Area of circle = πr², where r is the radius.'),
  ('A circle has radius 7 cm. What is its area? (π ≈ 22/7)','132 cm²','154 cm²','141 cm²','148 cm²','B','Area = π × 7² = (22/7) × 49 = 154 cm².'),
  ('The diameter of a circle is 20 cm. What is the radius?','20 cm','5 cm','40 cm','10 cm','D','Radius = diameter ÷ 2 = 20 ÷ 2 = 10 cm.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=209;
