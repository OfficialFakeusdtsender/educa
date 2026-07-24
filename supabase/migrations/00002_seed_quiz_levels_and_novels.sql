
-- Seed 20 quiz levels (representative; app generates more dynamically)
INSERT INTO quiz_levels (level_number, title, description) VALUES
(1,'The Alphabet','Learn the 26 letters of the English alphabet'),
(2,'Basic Colors','Identify and name common colors'),
(3,'Numbers 1-10','Count and recognize numbers one through ten'),
(4,'Common Animals','Learn names of familiar animals'),
(5,'Body Parts','Identify parts of the human body'),
(6,'Days of the Week','Learn the seven days of the week'),
(7,'Months of the Year','Identify all twelve months'),
(8,'Simple Shapes','Recognize circles, squares, triangles and more'),
(9,'Basic Emotions','Identify and name common feelings'),
(10,'Weather Words','Learn vocabulary about weather'),
(11,'Food and Drinks','Common food and beverage vocabulary'),
(12,'Family Members','Names for family relationships'),
(13,'School Supplies','Items found in a classroom'),
(14,'Action Verbs','Common verbs: run, jump, eat, sleep'),
(15,'Opposite Words','Antonyms: big/small, hot/cold, day/night'),
(16,'Simple Sentences','Build basic subject-verb sentences'),
(17,'Short Vowels','The sounds of a, e, i, o, u'),
(18,'Long Vowels','Extended vowel sounds in words'),
(19,'Consonant Blends','Blends: bl, cr, dr, fl, gr, pl, st'),
(20,'Sight Words','High-frequency words every reader needs'),
(21,'Number Words','Spelling out numbers in words'),
(22,'Community Helpers','Jobs that help our community'),
(23,'Nature and Plants','Trees, flowers, and outdoor vocabulary'),
(24,'Transportation','Vehicles and ways of getting around'),
(25,'Simple Addition','Basic math facts with addition'),
(26,'Simple Subtraction','Basic math facts with subtraction'),
(27,'Telling Time','Reading clocks: hours and half-hours'),
(28,'Money Basics','Coins and their values'),
(29,'Compound Words','Joining two words to make one'),
(30,'Plurals','Making words plural with -s and -es');

-- Seed quiz questions for level 1 (Alphabet)
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(1,'Which letter comes after D in the alphabet?','C','E','F','B','B','The alphabet order is A, B, C, D, E — so E comes after D.'),
(1,'How many letters are in the English alphabet?','24','25','26','27','C','The English alphabet has exactly 26 letters.'),
(1,'Which letter is a vowel?','B','C','E','G','C','The vowels are A, E, I, O, U. E is the only vowel listed.'),
(1,'What is the first letter of the alphabet?','Z','B','A','M','C','The alphabet starts with the letter A.');

-- Seed questions for level 2 (Colors)
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(2,'What color do you get when mixing red and blue?','Green','Purple','Orange','Yellow','B','Red and blue mixed together make purple.'),
(2,'What color is the sky on a clear day?','Green','Red','Blue','Brown','C','The sky appears blue on a clear sunny day.'),
(2,'What color is grass?','Blue','Yellow','Green','Red','C','Grass is green because of the chlorophyll in it.'),
(2,'What color is the sun?','Blue','Yellow','Purple','White','B','The sun appears yellow from Earth.');

-- Seed questions for level 3 (Numbers)
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(3,'What number comes after 7?','6','9','8','10','C','Counting in order: 7 is followed by 8.'),
(3,'How many fingers do most people have?','8','9','10','12','C','Most people have 10 fingers in total.'),
(3,'What is 3 + 4?','6','7','8','5','B','3 plus 4 equals 7.'),
(3,'Which number is the biggest?','3','7','1','5','B','Among 3, 7, 1, and 5, the number 7 is the largest.');

-- Seed questions for level 4 (Animals)
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(4,'What animal says "moo"?','Pig','Horse','Cow','Sheep','C','Cows are famous for making the "moo" sound.'),
(4,'Which animal has a very long neck?','Elephant','Giraffe','Lion','Zebra','B','Giraffes have the longest necks of any living animal.'),
(4,'What do fish use to breathe underwater?','Lungs','Gills','Skin','Nose','B','Fish breathe through gills which extract oxygen from water.'),
(4,'Which animal is known as the King of the Jungle?','Tiger','Cheetah','Lion','Leopard','C','The lion is traditionally called the King of the Jungle.');

-- Seed questions for level 5 (Body Parts)
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
(5,'How many eyes does a human have?','1','2','3','4','B','Humans normally have two eyes.'),
(5,'Which body part do we use to smell?','Ears','Nose','Eyes','Mouth','B','We use our nose to detect smells.'),
(5,'What pumps blood through our body?','Lungs','Brain','Heart','Stomach','C','The heart is the organ that pumps blood.'),
(5,'Which part of the body do we use to hear?','Eyes','Nose','Mouth','Ears','D','We use our ears to hear sounds.');

-- Seed 10 novels
INSERT INTO novels (title, genre, content, cover_emoji, reading_time_minutes) VALUES
('The Little Seed','Nature',
'Once upon a time, a tiny seed fell from a tall oak tree. It landed softly in the dark, warm soil. Rain began to fall, drop by drop, soaking into the earth around the seed. Days passed. The seed began to feel something new — a push, a stretch, a reaching toward the light above. A small green shoot poked through the soil. The sun smiled down and the shoot grew taller each day. Leaves unfurled like little hands waving hello to the world. Soon it was a strong young tree, giving shade to rabbits and birds. The little seed had become something wonderful.',
'🌱', 3),

('Max and the Lost Key','Adventure',
'Max loved exploring his grandfather''s old house. One rainy afternoon, he found a small brass key hidden inside a dusty book. The key had a tag that read "Front Door — 1942." Max searched every door in the house. None of them matched. He climbed to the attic, sneezing in the dust. In the corner sat an old chest. He tried the key. Click! Inside were old photographs, letters, and a pocket watch. His grandfather came upstairs and smiled. "That was my father''s chest," he said softly. Max felt proud — he had unlocked a piece of family history.',
'📦', 4),

('The Science of Rain','Science',
'Have you ever wondered where rain comes from? It begins with the sun warming the surface of oceans, lakes, and rivers. Water turns into invisible vapor and rises into the sky. High up where the air is cold, this vapor cools and turns into tiny water droplets. Millions of these droplets cluster together to form clouds. When clouds get heavy enough, the water falls back down as rain. This never-ending journey of water is called the water cycle. Rain fills our rivers, grows our food, and keeps the planet alive. Next time it rains, remember — that water may have come from the ocean far away.',
'🌧️', 4),

('Benny the Brave Turtle','Fable',
'Benny was a small turtle who was afraid of almost everything — loud noises, fast rivers, and especially the dark forest at the edge of the pond. One evening, his friend Lily the frog fell into a deep hole near the forest. None of the other animals dared to help. Benny took a deep breath. He walked slowly toward the forest, his heart beating fast. He found a long stick near the trees and carried it to the hole. Lily grabbed on and climbed out safely. "You saved me!" she cried. Benny smiled. He had been afraid, but he had been brave anyway. That is the truest kind of courage.',
'🐢', 3),

('How Stars Are Made','Science',
'Look up at the night sky and count the stars — there are more than you can imagine. But where do stars come from? Deep in space, there are enormous clouds of gas and dust called nebulae. Gravity slowly pulls this material together. As it squeezes tighter and tighter, it gets hotter and hotter. When the temperature reaches millions of degrees, something amazing happens — the gas begins to glow. A new star is born! Our own sun is a star, just the right size and distance to warm our planet. Stars live for billions of years, and when they die, they scatter the dust that may one day become new stars and planets.',
'⭐', 5),

('The Market Day','Life Skills',
'Every Saturday, Sofia went to the farmers market with her mother. She had saved five dollars of her own money to spend. At the first stall she saw shiny red apples — one dollar each. At another stall a farmer sold honey in little jars for three dollars. Sofia thought carefully. She wanted both but only had five dollars. She bought the honey for three dollars and two apples for two dollars. She had spent exactly five dollars. Her mother was impressed. "You planned that perfectly," she said. Sofia felt proud. She had learned something important that morning — thinking before spending makes every dollar count.',
'🛒', 3),

('The Roaring Ocean','Geography',
'The ocean covers more than seventy percent of our planet. It is so vast that if you stood at its shore, you could not see the other side. The ocean is not just one flat layer of water — it has mountains, valleys, and plains hidden under its surface. The deepest point is the Mariana Trench in the Pacific Ocean, so deep that Mount Everest could fit inside it with room to spare. The ocean is home to millions of creatures, from tiny shrimp to the enormous blue whale. It also helps control our climate by absorbing heat and moving warm water around the Earth. The ocean is the heartbeat of our planet.',
'🌊', 5),

('A Letter to the Future','History',
'In 1969, a young girl named Clara watched a black-and-white television as astronauts walked on the moon for the first time. She was nine years old. That night, she wrote a letter and sealed it in an envelope: "Dear Future, today humans walked on the moon. I wonder what you will do next." She buried it in the backyard under the old apple tree. Fifty years later, her granddaughter was digging in that same garden and found the tin box. She opened the letter and read it. She smiled and wrote her own letter back: "Dear Past, we have rovers on Mars now. Thank you for dreaming big enough to start us on the way."',
'✉️', 4),

('Why We Sleep','Health',
'Sleep might feel like doing nothing, but your brain is very busy while you rest. During sleep, your brain sorts through the day''s memories, deciding what to keep and what to forget. It also sends signals to repair your muscles and strengthen your immune system. Children need between nine and twelve hours of sleep each night to grow and learn well. When you do not sleep enough, it becomes harder to pay attention, solve problems, and control your emotions. Even animals sleep — dolphins sleep with one half of the brain at a time so they can keep swimming! Sleep is not a waste of time. It is one of the most important things you can do for your body and mind.',
'😴', 4),

('The Kindness Chain','Social Skills',
'One morning, a boy named Leo held the door open for an elderly woman carrying heavy bags. She smiled warmly and thanked him. That afternoon, she bought an extra coffee and gave it to the tired mail carrier. The mail carrier felt so cheerful that he helped a young mother carry her stroller up the steps. The young mother later read an extra bedtime story to her daughter because she felt so light-hearted. The daughter drew a picture the next day and gave it to a classmate who seemed sad. The classmate smiled for the first time in a week. None of them knew each other. But one small act of kindness had traveled all day long, touching five lives. Kindness, once given, never stops moving.',
'💛', 4);

-- Seed novel questions for novel 1 (The Little Seed)
INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(1,'What fell from the tall oak tree?','A leaf','A branch','A tiny seed','An acorn','C'),
(1,'What helped the seed grow?','Wind and snow','Rain and sunlight','Ice and darkness','Fire and heat','B'),
(1,'What did the seed eventually become?','A flower','A bush','A strong young tree','A pile of leaves','C');

-- Seed novel questions for novel 2 (Max and the Lost Key)
INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(2,'Where did Max find the brass key?','In a drawer','Inside a dusty book','Under a rug','In the kitchen','B'),
(2,'What did Max find inside the old chest?','Gold coins','Old photographs, letters, and a pocket watch','Toys and candy','Books and maps','B'),
(2,'Whose chest did the grandfather say it was?','His own','His mother''s','His father''s','His grandfather''s','C');

-- Seed novel questions for novel 3 (The Science of Rain)
INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(3,'What causes water to rise into the sky as vapor?','Wind','The moon''s gravity','The sun warming water surfaces','Cold air','C'),
(3,'What is the never-ending journey of water called?','The rain path','The water cycle','The cloud loop','The ocean flow','B'),
(3,'What do droplets cluster together to form?','Rain','Clouds','Ice','Fog','B');

-- Seed novel questions for novel 4 (Benny the Brave Turtle)
INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(4,'Who fell into a deep hole?','Benny','A rabbit','Lily the frog','A bird','C'),
(4,'What did Benny use to rescue Lily?','A rope','A long stick','His shell','A leaf','B'),
(4,'What lesson does the story teach?','Never go near forests','Fear means you cannot act','True courage means acting even when afraid','Turtles are the bravest animals','C');

-- Seed novel questions for novel 5 (How Stars Are Made)
INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(5,'What are the enormous clouds of gas and dust in space called?','Galaxies','Nebulae','Black holes','Comets','B'),
(5,'What happens when the gas reaches millions of degrees?','It explodes','It freezes','It begins to glow and a star is born','It becomes a planet','C'),
(5,'What is our own sun?','A planet','A moon','A comet','A star','D');

-- Seed novel questions for novels 6-10
INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(6,'How much money did Sofia have to spend?','Three dollars','Four dollars','Five dollars','Ten dollars','C'),
(6,'How much did the honey cost?','One dollar','Two dollars','Three dollars','Four dollars','C'),
(6,'What lesson did Sofia learn?','Markets are fun','Always buy fruit first','Thinking before spending makes every dollar count','Saving money is wrong','C');

INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(7,'What percentage of our planet does the ocean cover?','Fifty percent','Sixty percent','Seventy percent','Eighty percent','C'),
(7,'What is the deepest point in the ocean?','The Atlantic Trench','The Mariana Trench','The Pacific Hole','The Deep Valley','B'),
(7,'What is the largest animal in the ocean?','Great white shark','Giant squid','Blue whale','Sperm whale','C');

INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(8,'What year did Clara watch the moon landing?','1959','1969','1979','1989','B'),
(8,'How old was Clara when she wrote the letter?','Seven','Eight','Nine','Ten','C'),
(8,'What had humans achieved by the time her granddaughter found the letter?','Walked on Mars','Sent rovers to Mars','Built a moon base','Reached another galaxy','B');

INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(9,'How many hours of sleep do children need each night?','Six to eight','Seven to nine','Nine to twelve','Twelve to fourteen','C'),
(9,'How do dolphins manage to sleep while swimming?','They do not sleep','They sleep one half of the brain at a time','They sleep at the surface','They take very short naps','B'),
(9,'What does the brain do during sleep?','Nothing at all','Only dreams','Sorts memories and repairs muscles','Grows bigger','C');

INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option) VALUES
(10,'Who started the kindness chain?','The mail carrier','The elderly woman','Leo','The young mother','C'),
(10,'How many lives did the chain of kindness touch?','Three','Four','Five','Six','C'),
(10,'What is the main message of the story?','Only big acts matter','Kindness, once given, never stops moving','You should only help people you know','Random acts are pointless','B');
