
-- Levels 31–130: Math, Science, Grammar
INSERT INTO quiz_levels (level_number, title, description) VALUES
(31,'Multiplication Basics','Multiply numbers 1 through 5'),
(32,'Division Basics','Divide simple numbers evenly'),
(33,'Even and Odd Numbers','Identify even and odd numbers'),
(34,'Place Value','Understand ones, tens, and hundreds'),
(35,'Fractions Introduction','Learn what a fraction means'),
(36,'Comparing Fractions','Which fraction is bigger or smaller?'),
(37,'Decimals Introduction','Understanding tenths and hundredths'),
(38,'Rounding Numbers','Round numbers to the nearest ten or hundred'),
(39,'Number Patterns','Complete and extend number sequences'),
(40,'Word Problems: Addition','Solve story problems using addition'),
(41,'Word Problems: Subtraction','Solve story problems using subtraction'),
(42,'Word Problems: Multiplication','Solve story problems using multiplication'),
(43,'Word Problems: Division','Solve story problems using division'),
(44,'Perimeter','Calculate the perimeter of shapes'),
(45,'Area','Calculate the area of rectangles and squares'),
(46,'Geometry: Angles','Identify acute, right, and obtuse angles'),
(47,'Geometry: Lines','Parallel, perpendicular, and intersecting lines'),
(48,'Symmetry','Identify lines of symmetry in shapes'),
(49,'Data and Graphs','Read bar graphs and pictographs'),
(50,'Probability Basics','Likely, unlikely, certain, impossible'),
(51,'Roman Numerals','Read and write Roman numerals I to XX'),
(52,'Prime Numbers','Identify prime numbers up to 20'),
(53,'Factors and Multiples','Find factors and multiples of numbers'),
(54,'Order of Operations','BODMAS/PEMDAS rules'),
(55,'Negative Numbers','Understanding numbers below zero'),
(56,'Ratios','Understanding part-to-part relationships'),
(57,'Percentages','Convert fractions and decimals to percentages'),
(58,'Speed, Distance, Time','Basic formula and word problems'),
(59,'Averages','Find mean, median, and mode'),
(60,'Algebra Basics','Solve simple one-step equations'),
(61,'The Human Body Systems','Digestive, circulatory, and nervous systems'),
(62,'Plants and Photosynthesis','How plants make their own food'),
(63,'The Solar System','Planets, moons, and the sun'),
(64,'States of Matter','Solid, liquid, gas, and plasma'),
(65,'The Water Cycle','Evaporation, condensation, and precipitation'),
(66,'Food Chains','Producers, consumers, and decomposers'),
(67,'Ecosystems','Habitats, biomes, and biodiversity'),
(68,'Rocks and Minerals','Igneous, sedimentary, and metamorphic rocks'),
(69,'Forces and Motion','Push, pull, gravity, and friction'),
(70,'Simple Machines','Levers, pulleys, inclined planes, and wheels'),
(71,'Electricity Basics','Circuits, conductors, and insulators'),
(72,'Magnetism','Magnetic poles, attraction, and repulsion'),
(73,'Light and Optics','Reflection, refraction, and shadows'),
(74,'Sound and Waves','How sound travels and its properties'),
(75,'Heat and Temperature','Conduction, convection, and radiation'),
(76,'The Atom','Protons, neutrons, electrons, and atomic structure'),
(77,'Chemical Reactions','Reactants, products, and types of reactions'),
(78,'The Periodic Table','Element symbols, groups, and periods'),
(79,'Living vs Non-Living','Characteristics that define life'),
(80,'Cell Biology','Cell parts: nucleus, membrane, mitochondria'),
(81,'Genetics and Heredity','Dominant and recessive traits'),
(82,'Evolution and Adaptation','Natural selection and survival of the fittest'),
(83,'Weather and Climate','Difference between weather and climate'),
(84,'Earth''s Layers','Crust, mantle, outer core, and inner core'),
(85,'Volcanoes and Earthquakes','Tectonic plates and natural disasters'),
(86,'Space Exploration','Satellites, rockets, and space missions'),
(87,'The Environment','Pollution, conservation, and sustainability'),
(88,'Human Impact on Nature','Deforestation, climate change, recycling'),
(89,'Energy Sources','Renewable and non-renewable energy'),
(90,'Technology and Inventions','Key inventions that changed the world'),
(91,'Nouns','Common, proper, abstract, and collective nouns'),
(92,'Pronouns','Personal, possessive, and reflexive pronouns'),
(93,'Verbs','Action verbs, linking verbs, and tenses'),
(94,'Adjectives','Describing words and comparatives'),
(95,'Adverbs','Modifying verbs, adjectives, and other adverbs'),
(96,'Prepositions','Words showing position and relationship'),
(97,'Conjunctions','Coordinating and subordinating conjunctions'),
(98,'Articles','Using a, an, and the correctly'),
(99,'Sentence Structure','Subject, predicate, and object'),
(100,'Types of Sentences','Declarative, interrogative, imperative, exclamatory'),
(101,'Punctuation: Full Stop & Comma','When and how to use . and ,'),
(102,'Punctuation: Question & Exclamation','Using ? and ! correctly'),
(103,'Punctuation: Apostrophe','Possessives and contractions'),
(104,'Punctuation: Quotation Marks','Direct speech punctuation'),
(105,'Capitalization Rules','Proper nouns, sentence starts, and titles'),
(106,'Synonyms','Words with similar meanings'),
(107,'Antonyms','Words with opposite meanings'),
(108,'Homophones','Words that sound the same but differ in meaning'),
(109,'Prefixes','un-, re-, pre-, mis-, dis-'),
(110,'Suffixes','-ing, -ed, -tion, -ly, -ful, -less'),
(111,'Root Words','Latin and Greek roots in English'),
(112,'Figurative Language','Simile, metaphor, personification, alliteration'),
(113,'Reading Comprehension','Main idea, details, inference'),
(114,'Paragraph Writing','Topic sentence, supporting sentences, conclusion'),
(115,'Essay Structure','Introduction, body paragraphs, conclusion'),
(116,'Narrative Writing','Story elements: character, setting, plot, conflict'),
(117,'Descriptive Writing','Using sensory details to paint a picture'),
(118,'Persuasive Writing','Argument, evidence, and call to action'),
(119,'Spelling Patterns','Silent letters, double consonants, vowel teams'),
(120,'Irregular Verbs','Go/went, eat/ate, see/saw and more'),
(121,'Subject-Verb Agreement','Singular and plural subject matching'),
(122,'Tense Consistency','Keeping past, present, or future tense throughout'),
(123,'Active vs Passive Voice','Identifying and converting voice'),
(124,'Direct and Indirect Speech','Converting quoted to reported speech'),
(125,'Clauses','Main clause vs subordinate clause'),
(126,'Phrases','Noun phrase, verb phrase, prepositional phrase'),
(127,'Vocabulary Building','Context clues and word inference'),
(128,'Dictionary Skills','Guide words, definitions, and pronunciation keys'),
(129,'Proofreading','Spotting and correcting errors in text'),
(130,'Creative Writing Prompts','Generate ideas from image or sentence starters');

-- ── MATH QUESTIONS ──

-- Level 31: Multiplication Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is 3 × 4?','10','12','14','11','B','3 times 4 equals 12.'),
  ('What is 5 × 5?','20','30','25','15','C','5 multiplied by itself equals 25.'),
  ('What is 2 × 7?','12','14','16','9','B','2 times 7 is 14.'),
  ('What is 4 × 3?','10','14','11','12','D','4 multiplied by 3 equals 12.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=31;

-- Level 32: Division Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is 12 ÷ 4?','2','3','4','6','B','12 divided by 4 equals 3.'),
  ('What is 20 ÷ 5?','3','5','4','6','C','20 divided by 5 is 4.'),
  ('What is 9 ÷ 3?','2','4','3','5','C','9 divided by 3 equals 3.'),
  ('What is 16 ÷ 2?','6','9','7','8','D','16 divided by 2 is 8.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=32;

-- Level 33: Even and Odd
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which of these is an even number?','7','13','4','9','C','Even numbers are divisible by 2; 4 ÷ 2 = 2.'),
  ('Which of these is an odd number?','8','12','6','15','D','15 is not divisible by 2, so it is odd.'),
  ('Is 22 even or odd?','Odd','Neither','Even','Both','C','22 ÷ 2 = 11 exactly, so 22 is even.'),
  ('Which number is odd?','10','14','21','18','C','21 divided by 2 leaves a remainder, so it is odd.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=33;

-- Level 34: Place Value
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('In the number 345, what is the value of the digit 3?','3','30','300','3000','C','The 3 is in the hundreds place, so its value is 300.'),
  ('In 672, which digit is in the tens place?','6','2','7','0','C','Reading right to left: 2=ones, 7=tens, 6=hundreds. The tens digit is 7.'),
  ('What is the ones digit in 489?','4','8','9','0','C','The ones digit is always the rightmost digit: 9.'),
  ('Which number has 5 in the hundreds place?','52','590','54','500','D','500 has 5 in the hundreds place.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=34;

-- Level 35: Fractions Introduction
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does the denominator of a fraction represent?','The whole parts','The number below the line (total parts)','The top number','How big the fraction is','B','The denominator is below the line and shows total equal parts.'),
  ('Which fraction means one half?','2/1','1/3','1/2','2/2','C','1/2 means 1 part out of 2 equal parts — one half.'),
  ('If a pizza is cut into 4 equal slices and you eat 1, what fraction did you eat?','1/3','2/4','1/4','4/1','C','You ate 1 out of 4 slices, which is 1/4.'),
  ('Which fraction is the largest?','1/8','1/2','1/4','1/6','B','The larger the denominator, the smaller the piece; 1/2 is the largest.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=35;

-- Level 36: Comparing Fractions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which is greater: 3/4 or 1/4?','1/4','They are equal','3/4','Neither','C','3/4 has more parts than 1/4 with the same denominator.'),
  ('Which is smaller: 1/3 or 1/5?','1/3','They are equal','1/5','Cannot tell','C','With the same numerator, larger denominator = smaller fraction.'),
  ('Which is greater: 2/3 or 1/2?','1/2','They are equal','2/3','Cannot tell','C','2/3 ≈ 0.667 and 1/2 = 0.5, so 2/3 is greater.'),
  ('Which fraction equals one whole?','1/2','2/3','3/4','4/4','D','4/4 means all 4 parts out of 4, which equals 1 whole.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=36;

-- Level 44: Perimeter
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('A square has sides of 5 cm. What is its perimeter?','10 cm','15 cm','20 cm','25 cm','C','Perimeter of a square = 4 × side = 4 × 5 = 20 cm.'),
  ('A rectangle is 6 m long and 4 m wide. What is its perimeter?','24 m','10 m','20 m','22 m','C','Perimeter = 2 × (length + width) = 2 × (6+4) = 20 m.'),
  ('What is the perimeter of a triangle with sides 3, 4, and 5 cm?','10 cm','12 cm','14 cm','7 cm','B','Perimeter = sum of all sides = 3 + 4 + 5 = 12 cm.'),
  ('A shape has all sides equal at 8 cm and 4 sides. What is its perimeter?','16 cm','24 cm','32 cm','28 cm','C','Perimeter = 4 × 8 = 32 cm.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=44;

-- Level 45: Area
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('A rectangle is 5 cm long and 3 cm wide. What is its area?','15 sq cm','8 sq cm','16 sq cm','10 sq cm','A','Area = length × width = 5 × 3 = 15 sq cm.'),
  ('A square has a side of 6 m. What is its area?','24 sq m','12 sq m','36 sq m','48 sq m','C','Area of square = side × side = 6 × 6 = 36 sq m.'),
  ('What is the area of a rectangle with length 10 cm and width 4 cm?','40 sq cm','28 sq cm','14 sq cm','20 sq cm','A','Area = 10 × 4 = 40 sq cm.'),
  ('Which formula gives the area of a rectangle?','L + W','2(L+W)','L × W','L - W','C','Area = Length × Width.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=45;

-- Level 54: Order of Operations
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does BODMAS stand for first? (B)','Brackets','Billions','Binary','Bold','A','BODMAS: Brackets, Orders, Division, Multiplication, Addition, Subtraction.'),
  ('Solve: 2 + 3 × 4','20','18','14','16','C','Multiplication first: 3 × 4 = 12, then 2 + 12 = 14.'),
  ('Solve: (5 + 3) × 2','13','16','10','18','B','Brackets first: 5+3=8, then 8×2=16.'),
  ('Solve: 10 - 2 × 3','24','4','8','6','B','Multiplication first: 2×3=6, then 10-6=4.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=54;

-- Level 60: Algebra Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('If x + 5 = 12, what is x?','5','6','7','8','C','x = 12 - 5 = 7.'),
  ('If 3y = 15, what is y?','3','4','5','6','C','y = 15 ÷ 3 = 5.'),
  ('If n - 4 = 9, what is n?','5','13','14','12','B','n = 9 + 4 = 13.'),
  ('If 2a = 18, what is a?','8','9','7','6','B','a = 18 ÷ 2 = 9.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=60;

-- ── SCIENCE QUESTIONS ──

-- Level 61: Human Body Systems
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which system pumps blood around the body?','Digestive','Nervous','Circulatory','Respiratory','C','The circulatory system, powered by the heart, pumps blood throughout the body.'),
  ('Which organ is the control center of the nervous system?','Heart','Lungs','Stomach','Brain','D','The brain controls all body functions via the nervous system.'),
  ('What does the digestive system break down?','Air','Water','Food','Blood','C','The digestive system breaks down food into nutrients the body can use.'),
  ('Which system brings oxygen into the body?','Circulatory','Skeletal','Respiratory','Excretory','C','The respiratory system uses lungs to take in oxygen and release carbon dioxide.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=61;

-- Level 62: Plants and Photosynthesis
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What gas do plants absorb during photosynthesis?','Oxygen','Nitrogen','Carbon dioxide','Hydrogen','C','Plants take in carbon dioxide and release oxygen during photosynthesis.'),
  ('What is the green pigment in leaves called?','Melanin','Chlorophyll','Carotene','Hemoglobin','B','Chlorophyll is the pigment that captures light energy for photosynthesis.'),
  ('Which part of the plant makes food through photosynthesis?','Root','Stem','Flower','Leaf','D','Leaves contain chlorophyll and are the main site of photosynthesis.'),
  ('What energy source do plants use for photosynthesis?','Wind','Water','Sunlight','Soil','C','Plants capture energy from sunlight to convert CO₂ and water into glucose.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=62;

-- Level 63: The Solar System
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which planet is closest to the Sun?','Venus','Mars','Mercury','Earth','C','Mercury is the innermost planet and closest to the Sun.'),
  ('Which is the largest planet in our solar system?','Saturn','Neptune','Jupiter','Uranus','C','Jupiter is the largest planet, more massive than all others combined.'),
  ('How many planets are in our solar system?','7','8','9','10','B','There are 8 recognized planets since Pluto was reclassified in 2006.'),
  ('What is the name of Earth''s natural satellite?','Sun','Mars','The Moon','Venus','C','Earth has one natural satellite: the Moon.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=63;

-- Level 64: States of Matter
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What state of matter has a definite shape and volume?','Gas','Liquid','Plasma','Solid','D','Solids have a fixed shape and fixed volume.'),
  ('What happens when a solid is heated enough?','It becomes a gas','It becomes a liquid','It disappears','It becomes plasma','B','When heated, a solid melts and becomes a liquid.'),
  ('What state of matter fills the shape of its container?','Solid','Liquid','Plasma','Both B and C','D','Liquids and gases fill their containers, but liquids have fixed volume.'),
  ('Water turning to steam is an example of?','Freezing','Condensation','Evaporation','Melting','C','When water heats up and turns to gas (steam), it is evaporation.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=64;

-- Level 65: Water Cycle
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is it called when water vapor cools and turns back into liquid?','Evaporation','Precipitation','Condensation','Transpiration','C','Condensation is when water vapor cools and forms droplets, creating clouds.'),
  ('What is precipitation?','Water evaporating','Water underground','Rain, snow, or hail falling from clouds','Water in plants','C','Precipitation is any form of water falling from clouds to the ground.'),
  ('Which process drives the water cycle?','Gravity only','The moon''s gravity','Energy from the sun','Wind alone','C','Solar energy heats water causing evaporation, which drives the water cycle.'),
  ('What do plants release into the air as part of the water cycle?','Carbon dioxide','Water vapor','Oxygen only','Nitrogen','B','Transpiration is when plants release water vapor through their leaves.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=65;

-- Level 69: Forces and Motion
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What force pulls objects toward the center of the Earth?','Magnetism','Friction','Gravity','Tension','C','Gravity is the force that pulls all objects with mass toward each other.'),
  ('What is friction?','A force that speeds objects up','A force that resists motion between surfaces','A force from magnets','The force of gravity','B','Friction is a force that opposes movement between two surfaces in contact.'),
  ('What happens to an object when an unbalanced force acts on it?','It stays still','It changes speed or direction','It always stops','Nothing happens','B','An unbalanced force causes acceleration — change in speed or direction.'),
  ('Which of these is a contact force?','Gravity','Magnetic force','Friction','Electrostatic force','C','Friction requires physical contact between surfaces, making it a contact force.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=69;

-- Level 71: Electricity Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a material that allows electricity to flow through it?','Insulator','Conductor','Resistor','Capacitor','B','Conductors (like copper) allow electrical current to flow freely.'),
  ('Which of these is a good electrical insulator?','Copper','Iron','Rubber','Aluminium','C','Rubber does not allow electricity to flow, making it a good insulator.'),
  ('What does a switch do in a circuit?','Stores electricity','Powers the circuit','Opens or closes the path for current','Changes voltage','C','A switch controls whether a circuit is open (off) or closed (on).'),
  ('What provides the energy source in a simple circuit?','A wire','A bulb','A switch','A battery','D','A battery converts chemical energy into electrical energy to power the circuit.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=71;

-- Level 76: The Atom
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the center of an atom called?','Electron cloud','Nucleus','Shell','Orbit','B','The nucleus is at the center of the atom and contains protons and neutrons.'),
  ('What charge does a proton carry?','Negative','Neutral','Positive','No charge','C','Protons carry a positive electrical charge.'),
  ('What charge does an electron carry?','Positive','Neutral','No charge','Negative','D','Electrons carry a negative electrical charge.'),
  ('What is the charge of a neutron?','Positive','Negative','Neutral','Variable','C','Neutrons have no electrical charge — they are neutral.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=76;

-- Level 80: Cell Biology
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the control center of the cell?','Mitochondria','Cell membrane','Nucleus','Ribosome','C','The nucleus contains DNA and controls cell activities.'),
  ('What organelle produces energy for the cell?','Nucleus','Mitochondria','Vacuole','Lysosome','B','Mitochondria are called the powerhouses of the cell — they produce ATP energy.'),
  ('What surrounds and protects the cell?','Nucleus','Chloroplast','Cell membrane','Endoplasmic reticulum','C','The cell membrane forms the outer boundary, controlling what enters and exits.'),
  ('What is found in plant cells but NOT animal cells?','Nucleus','Mitochondria','Cell membrane','Cell wall','D','Plant cells have a rigid cell wall made of cellulose; animal cells do not.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=80;

-- Level 83: Weather and Climate
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the difference between weather and climate?','There is no difference','Weather is long-term; climate is short-term','Weather is short-term; climate is long-term average','Climate only applies to cold places','C','Weather is day-to-day conditions; climate is the average pattern over many years.'),
  ('Which instrument measures temperature?','Barometer','Anemometer','Thermometer','Rain gauge','C','A thermometer measures temperature in Celsius or Fahrenheit.'),
  ('What causes wind?','Differences in air pressure','The rotation of the moon','Ocean currents alone','Rainfall','A','Wind is caused by air moving from high pressure areas to low pressure areas.'),
  ('Which cloud type produces thunderstorms?','Cirrus','Stratus','Cumulonimbus','Cumulus','C','Cumulonimbus are tall storm clouds associated with thunder, lightning, and heavy rain.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=83;

-- ── GRAMMAR QUESTIONS ──

-- Level 91: Nouns
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which of these is a proper noun?','city','river','London','dog','C','Proper nouns name specific people, places, or things and are capitalized.'),
  ('Which word is a common noun?','Sarah','Monday','France','book','D','Common nouns name general items like "book" — not specific ones.'),
  ('Which is a collective noun?','dog','run','flock','blue','C','A collective noun names a group of things — e.g. a flock of birds.'),
  ('Which is an abstract noun?','table','freedom','dog','city','B','Abstract nouns name ideas or concepts that cannot be touched, like "freedom".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=91;

-- Level 92: Pronouns
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is a personal pronoun?','book','she','run','fast','B','"She" is a personal pronoun used in place of a person''s name.'),
  ('Which sentence uses the correct pronoun?','Him went to school.','Her is my friend.','He went to school.','Them is late.','C','"He went to school" uses the correct subject pronoun "he".'),
  ('Which of these is a possessive pronoun?','we','they','mine','who','C','"Mine" is a possessive pronoun — it shows ownership without a noun.'),
  ('Fill in the blank: "_____ is my best friend." (referring to Maria)','Her','Hers','She','They','C','Use subject pronoun "She" at the start of a clause: "She is my best friend."')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=92;

-- Level 93: Verbs
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is an action verb?','happy','quickly','run','the','C','"Run" is an action verb — it describes what someone does.'),
  ('Which is the past tense of "eat"?','eated','eating','eats','ate','D','The irregular past tense of "eat" is "ate".'),
  ('Which sentence is in the future tense?','She sings.','She sang.','She will sing.','She is singing.','C','"Will sing" indicates future tense.'),
  ('Which word is a linking verb?','jump','swim','is','write','C','"Is" is a linking verb — it connects the subject to a description.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=93;

-- Level 94: Adjectives
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is an adjective?','run','the','tall','quickly','C','"Tall" describes a noun — it is an adjective.'),
  ('Which is the comparative form of "big"?','biggest','more big','bigger','biger','C','The comparative of "big" is "bigger" — add -er for short adjectives.'),
  ('Which is the superlative of "good"?','gooder','better','more good','best','D','The superlative of "good" is "best" — it is an irregular form.'),
  ('In "The red car is fast", which word is the adjective?','car','is','fast','red','D','"Red" describes the noun "car" — it is the adjective.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=94;

-- Level 95: Adverbs
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is an adverb?','table','quickly','green','love','B','"Quickly" modifies a verb — it is an adverb.'),
  ('What does an adverb typically modify?','Nouns','Verbs, adjectives, or other adverbs','Only adjectives','Only nouns','B','Adverbs modify verbs, adjectives, or other adverbs.'),
  ('In "She sings beautifully", which is the adverb?','She','sings','beautifully','the','C','"Beautifully" modifies the verb "sings" — it is the adverb.'),
  ('Which adverb tells us "when"?','here','loudly','yesterday','very','C','"Yesterday" tells us when something happened — it is an adverb of time.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=95;

-- Level 99: Sentence Structure
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('In "The dog barked loudly", what is the subject?','barked','loudly','The dog','loudly barked','C','The subject is who or what the sentence is about: "The dog".'),
  ('In "Maria ate the apple", what is the object?','Maria','ate','the apple','quickly','C','The object receives the action: "the apple" was eaten.'),
  ('Which part of a sentence tells what the subject does?','Subject','Object','Predicate','Article','C','The predicate contains the verb and tells what the subject does.'),
  ('Which is a complete sentence?','Running fast.','Because it rained.','The cat sat on the mat.','Although she tried.','C','"The cat sat on the mat" has a subject and predicate — it is complete.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=99;

-- Level 100: Types of Sentences
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What type of sentence is "Close the door"?','Declarative','Exclamatory','Interrogative','Imperative','D','An imperative sentence gives a command or instruction.'),
  ('What type of sentence is "Is it raining outside?"','Declarative','Interrogative','Imperative','Exclamatory','B','An interrogative sentence asks a question and ends with a ?.'),
  ('What type of sentence is "The sky is blue."','Declarative','Interrogative','Imperative','Exclamatory','A','A declarative sentence makes a statement and ends with a full stop.'),
  ('What type of sentence is "What a beautiful day!"','Interrogative','Declarative','Exclamatory','Imperative','C','An exclamatory sentence expresses strong emotion and ends with !.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=100;

-- Level 106: Synonyms
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is a synonym for "happy"?','sad','angry','joyful','tired','C','"Joyful" has the same meaning as "happy" — it is a synonym.'),
  ('Which word means the same as "large"?','tiny','small','big','narrow','C','"Big" is a synonym of "large" — both mean great in size.'),
  ('Which is a synonym for "fast"?','slow','quick','lazy','still','B','"Quick" means the same as "fast" — both describe speed.'),
  ('Which word is a synonym for "begin"?','finish','end','start','stop','C','"Start" means the same as "begin".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=106;

-- Level 107: Antonyms
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the antonym of "hot"?','warm','cold','cool','boiling','B','"Cold" is the opposite of "hot".'),
  ('What is the antonym of "ancient"?','old','historic','modern','past','C','"Modern" means new/current — the opposite of "ancient".'),
  ('What is the opposite of "loud"?','noisy','quiet','shout','sound','B','"Quiet" is the antonym of "loud".'),
  ('What is the antonym of "arrive"?','come','reach','depart','land','C','"Depart" means to leave — the opposite of "arrive".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=107;

-- Level 109: Prefixes
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does the prefix "un-" mean?','again','before','not or opposite','badly','C','The prefix "un-" means "not" — e.g. "unhappy" means not happy.'),
  ('Which word uses the prefix "re-" meaning "again"?','rename','under','before','preview','A','"Rename" uses "re-" (again) — to name again.'),
  ('What does "mis-" mean as a prefix?','before','too much','wrongly','again','C','The prefix "mis-" means wrongly or badly — e.g. "misunderstand".'),
  ('Which word contains the prefix "pre-"?','rewrite','undo','preview','disagree','C','"Preview" uses "pre-" meaning before — to view before.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=109;

-- Level 121: Subject-Verb Agreement
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which sentence is correct?','The dogs barks.','The dog bark.','The dogs bark.','The dog barking.','C','Plural subject "dogs" needs plural verb "bark".'),
  ('Choose the correct form: "She ___ to school every day."','go','gone','goes','going','C','Singular third-person subject "she" uses "goes".'),
  ('Which is correct: "The team ___ playing well."','are','were','is','be','C','A collective noun like "team" takes a singular verb: "is".'),
  ('Choose correctly: "Neither he nor she ___ ready."','are','were','is','be','C','With "neither…nor", the verb agrees with the nearest subject: "she is".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=121;

-- Level 123: Active vs Passive Voice
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which sentence is in active voice?','The cake was eaten by him.','The letter was written.','She wrote the letter.','Mistakes were made.','C','Active voice: subject (She) performs the action (wrote).'),
  ('Which sentence is in passive voice?','The dog chased the cat.','Tom kicked the ball.','The ball was kicked by Tom.','She reads books.','C','Passive voice: the object of the action becomes the subject.'),
  ('Convert to passive: "The teacher marked the papers."','The teacher was marked.','Papers mark the teacher.','The papers were marked by the teacher.','Mark the papers teacher.','C','Passive: "The papers were marked by the teacher."'),
  ('In passive voice, what tense helper is used?','do/does','will','to be (is/was/were)','have/has','C','Passive voice always uses a form of "to be" + past participle.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=123;
