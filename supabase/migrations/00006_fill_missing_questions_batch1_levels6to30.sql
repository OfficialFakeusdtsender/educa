
-- Level 6: Days of the Week
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which day comes after Monday?','Sunday','Wednesday','Tuesday','Friday','C','The days in order are: Monday, Tuesday, Wednesday...'),
  ('Which is the first day of the week?','Monday','Saturday','Sunday','Tuesday','C','Sunday is traditionally the first day of the week.'),
  ('How many days are in a week?','5','6','8','7','D','There are 7 days in a week.'),
  ('Which day comes before Friday?','Saturday','Thursday','Wednesday','Sunday','B','Thursday comes right before Friday.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=6;

-- Level 7: Months of the Year
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which month comes after January?','March','December','February','April','C','The months in order: January, February, March...'),
  ('How many months are in a year?','10','11','13','12','D','There are 12 months in a year.'),
  ('Which is the last month of the year?','November','January','October','December','D','December is the 12th and last month of the year.'),
  ('Which month has only 28 or 29 days?','April','February','June','September','B','February has 28 days normally and 29 in a leap year.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=7;

-- Level 8: Simple Shapes
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How many sides does a triangle have?','2','4','5','3','D','A triangle has 3 sides and 3 angles.'),
  ('What shape has 4 equal sides?','Rectangle','Triangle','Circle','Square','D','A square has 4 equal sides and 4 right angles.'),
  ('What do we call a perfectly round shape?','Square','Circle','Triangle','Oval','B','A circle is a perfectly round flat shape.'),
  ('How many corners does a rectangle have?','3','2','5','4','D','A rectangle has 4 corners (right angles).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=8;

-- Level 9: Basic Emotions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('If you smile and feel good, you are probably feeling?','Angry','Scared','Happy','Sad','C','Smiling is usually a sign of happiness.'),
  ('If tears roll down your face after something bad happens, you feel?','Excited','Bored','Happy','Sad','D','Crying often means we are feeling sad.'),
  ('What emotion do you feel when something surprises you in a bad way?','Joy','Fear','Love','Calm','B','Fear is the emotion of being scared or startled.'),
  ('If you cannot wait for your birthday party, you feel?','Bored','Angry','Excited','Tired','C','Excitement is the feeling of joyful anticipation.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=9;

-- Level 10: Weather Words
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What do we call water falling from clouds?','Wind','Snow','Rain','Fog','C','Rain is water droplets falling from clouds.'),
  ('What is frozen rain called?','Hail','Fog','Sleet','Snow','D','Snow is frozen water that falls as soft white flakes.'),
  ('What word describes a day with no clouds and sunshine?','Cloudy','Stormy','Sunny','Windy','C','A sunny day has bright sunshine and clear skies.'),
  ('What is moving air called?','Rain','Fog','Hail','Wind','D','Wind is air in motion.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=10;

-- Level 11: Food and Drinks
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which food is a fruit?','Carrot','Potato','Apple','Onion','C','An apple is a fruit that grows on trees.'),
  ('Which drink comes from cows?','Juice','Milk','Water','Tea','B','Milk is a nutritious drink produced by cows.'),
  ('Which of these is a vegetable?','Strawberry','Mango','Broccoli','Orange','C','Broccoli is a green vegetable rich in vitamins.'),
  ('What do we call the meal eaten in the morning?','Dinner','Supper','Lunch','Breakfast','D','Breakfast is the first meal of the day, eaten in the morning.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=11;

-- Level 12: Family Members
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What do you call your mother''s mother?','Aunt','Sister','Grandmother','Cousin','C','Your mother''s mother is your grandmother.'),
  ('What do you call your parent''s brother?','Uncle','Cousin','Nephew','Brother','A','Your parent''s brother is your uncle.'),
  ('What word describes children of the same parents?','Friends','Cousins','Siblings','Relatives','C','Siblings are brothers and sisters who share the same parents.'),
  ('What do you call your brother''s or sister''s child?','Cousin','Sibling','Nephew or Niece','Uncle','C','Your sibling''s child is your nephew (boy) or niece (girl).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=12;

-- Level 13: School Supplies
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What do you use to write on paper?','Eraser','Scissors','Ruler','Pencil','D','A pencil is a writing tool with a graphite tip.'),
  ('What removes pencil marks from paper?','Ruler','Eraser','Glue','Scissors','B','An eraser rubs out pencil marks.'),
  ('What do you use to measure straight lines?','Pencil','Glue','Ruler','Notebook','C','A ruler is used to draw or measure straight lines.'),
  ('What do you carry your school books in?','Lunchbox','Backpack','Folder','Binder','B','A backpack is the bag used to carry school supplies.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=13;

-- Level 14: Action Verbs
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is an action verb?','Blue','Happy','Jump','Big','C','"Jump" describes a physical action — it is a verb.'),
  ('What is the action verb in "She sings beautifully"?','She','sings','beautifully','the','B','"Sings" is the action being performed.'),
  ('Which sentence contains an action verb?','The sky is blue.','It was cold.','He kicked the ball.','She seems tired.','C','"Kicked" is a clear action verb.'),
  ('Which of these is NOT an action verb?','Run','Jump','Happy','Write','C','"Happy" is an adjective, not an action verb.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=14;

-- Level 15: Opposite Words
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the opposite of "big"?','Long','Huge','Small','Tall','C','"Small" is the opposite of "big".'),
  ('What is the opposite of "day"?','Noon','Morning','Evening','Night','D','"Night" is the opposite of "day".'),
  ('What is the opposite of "open"?','Wide','Ajar','Closed','Empty','C','"Closed" is the opposite of "open".'),
  ('What is the opposite of "fast"?','Quick','Slow','Still','Rapid','B','"Slow" is the opposite of "fast".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=15;

-- Level 16: Simple Sentences
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which of these is a complete sentence?','Running fast.','The dog.','The cat sat on the mat.','Because it rained.','C','A complete sentence needs a subject and a predicate.'),
  ('What does every sentence start with?','A verb','A noun','A capital letter','An article','C','Every sentence begins with a capital letter.'),
  ('What punctuation ends a statement sentence?','?','!',',','.','D','A statement ends with a full stop (period).'),
  ('Which sentence is correct?','him go school.','She go to school.','She goes to school.','Her goes school.','C','"She goes to school" has correct subject-verb agreement.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=16;

-- Level 17: Short Vowels
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word has a short "a" sound?','Cake','Rain','Cat','Late','C','"Cat" has the short /æ/ sound — as in "cat", "hat", "bat".'),
  ('Which word has a short "i" sound?','Ice','Bite','Kite','Sit','D','"Sit" has the short /ɪ/ sound — as in "sit", "hit", "bit".'),
  ('Which word has a short "o" sound?','Road','Bone','Coat','Hot','D','"Hot" has the short /ɒ/ sound — as in "hot", "pot", "lot".'),
  ('Which word has a short "u" sound?','Cube','Mute','Sun','Tune','C','"Sun" has the short /ʌ/ sound — as in "sun", "run", "fun".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=17;

-- Level 18: Long Vowels
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word has a long "a" sound?','Cat','Bat','Hat','Cake','D','"Cake" has the long /eɪ/ sound. The silent "e" makes the vowel say its name.'),
  ('Which word has a long "e" sound?','Bed','Wet','Tree','Set','C','"Tree" has the long /iː/ sound.'),
  ('Which word has a long "i" sound?','Sit','Bit','Kit','Bike','D','"Bike" has the long /aɪ/ sound — the silent e makes the i say its name.'),
  ('Which word has a long "o" sound?','Hot','Pot','Bone','Lot','C','"Bone" has the long /oʊ/ sound due to the silent e.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=18;

-- Level 19: Consonant Blends
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word starts with a consonant blend?','Apple','Tree','Eagle','Owl','B','"Tree" starts with the blend "tr" — two consonants blended together.'),
  ('Which word contains the blend "st"?','Ship','Chip','Step','Thin','C','"Step" begins with the "st" blend.'),
  ('Which blend starts the word "flag"?','pl','fr','cl','fl','D','"Flag" starts with the "fl" blend.'),
  ('Which word has the blend "br"?','Cry','Fry','Bread','Pray','C','"Bread" starts with the "br" consonant blend.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=19;

-- Level 20: Sight Words
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which of these is a sight word?','elephant','the','caterpillar','umbrella','B','"The" is one of the most common sight words in English.'),
  ('Fill in the blank: "___ cat sat on the mat."','A','An','The','Is','C','We use "The" for a specific, known noun.'),
  ('Which word means "in that place"?','Here','There','Where','Their','B','"There" refers to a place that is not here.'),
  ('Which word is the opposite of "come"?','Stay','Run','Go','Walk','C','"Go" is a common sight word meaning to move away.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=20;

-- Level 21: Number Words
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How do you write 7 in words?','Nine','Six','Eight','Seven','D','The number 7 is written as "seven".'),
  ('What number does "twelve" represent?','11','13','10','12','D','"Twelve" represents the number 12.'),
  ('How do you write 20 in words?','Twelve','Fifteen','Twenty','Fourteen','C','The number 20 is written as "twenty".'),
  ('What is the word form of 100?','Thousand','Ten','Hundred','Million','C','100 in words is "one hundred".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=21;

-- Level 22: Community Helpers
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who puts out fires and rescues people?','Doctor','Teacher','Firefighter','Farmer','C','Firefighters protect communities by putting out fires and saving lives.'),
  ('Who treats sick people in a hospital?','Chef','Pilot','Doctor','Librarian','C','Doctors diagnose and treat illnesses.'),
  ('Who delivers letters and packages to your home?','Carpenter','Postman','Butcher','Mechanic','B','A postman/mail carrier delivers mail to homes and businesses.'),
  ('Who grows food for the community?','Nurse','Painter','Farmer','Builder','C','Farmers grow crops and raise animals to feed the community.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=22;

-- Level 23: Nature and Plants
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c,d, ans, expl FROM quiz_levels, (VALUES
  ('What part of a plant absorbs water from the soil?','Leaf','Stem','Flower','Root','D','Roots anchor the plant and absorb water and nutrients from the soil.'),
  ('What do leaves use to make food for the plant?','Rain and soil','Darkness and air','Sunlight and carbon dioxide','Wind and roots','C','Leaves use sunlight and CO₂ in photosynthesis to make food.'),
  ('What do we call the colorful part of a flowering plant?','Leaf','Stem','Root','Flower','D','The flower is the reproductive part and is often colorful to attract pollinators.'),
  ('Which carries water from the roots to the leaves?','Flower','Stem','Fruit','Seed','B','The stem transports water and nutrients throughout the plant.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=23;

-- Level 24: Transportation
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which vehicle travels on water?','Train','Airplane','Boat','Car','C','Boats and ships travel across rivers, lakes, and seas.'),
  ('Which vehicle travels in the sky?','Bus','Train','Bicycle','Airplane','D','Airplanes fly through the air, transporting people long distances.'),
  ('Which vehicle runs on a track?','Car','Bicycle','Train','Boat','C','Trains run along fixed metal tracks.'),
  ('Which is a non-motorized form of transport?','Car','Motorbike','Bus','Bicycle','D','A bicycle is powered by the rider pedalling — no engine required.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=24;

-- Level 25: Simple Addition
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is 3 + 4?','6','8','5','7','D','3 plus 4 equals 7.'),
  ('What is 5 + 6?','10','12','9','11','D','5 plus 6 equals 11.'),
  ('What is 8 + 7?','14','16','13','15','D','8 plus 7 equals 15.'),
  ('What is 9 + 9?','16','20','17','18','D','9 plus 9 equals 18.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=25;

-- Level 26: Simple Subtraction
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is 10 - 4?','5','7','8','6','D','10 minus 4 equals 6.'),
  ('What is 15 - 7?','9','6','10','8','D','15 minus 7 equals 8.'),
  ('What is 20 - 9?','12','10','13','11','D','20 minus 9 equals 11.'),
  ('What is 13 - 5?','7','9','6','8','D','13 minus 5 equals 8.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=26;

-- Level 27: Telling Time
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How many minutes are in one hour?','30','100','50','60','D','There are 60 minutes in one hour.'),
  ('What does the short hand on a clock show?','Seconds','Minutes','Hours','Days','C','The short (hour) hand points to the current hour.'),
  ('If both clock hands point to 12, what time is it?','12:30','6:00','12:15','12:00','D','When both hands are at 12, the time is exactly 12:00.'),
  ('How many seconds are in a minute?','100','30','60','120','C','There are 60 seconds in one minute.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=27;

-- Level 28: Money Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How many cents make one dollar?','10','50','1000','100','D','100 cents equal one dollar.'),
  ('If you have 3 quarters, how many cents do you have?','60','65','80','75','D','Each quarter is 25 cents; 3 × 25 = 75 cents.'),
  ('Which coin is worth 10 cents?','Penny','Quarter','Nickel','Dime','D','A dime is worth 10 cents.'),
  ('If something costs $5 and you pay $10, what is your change?','$3','$6','$4','$5','D','$10 − $5 = $5 change.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=28;

-- Level 29: Compound Words
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which is a compound word?','Happy','Sunshine','Quickly','Running','B','"Sunshine" = sun + shine — two words joined together.'),
  ('What two words make "football"?','Foot + Ball','Four + Ball','Fun + Ball','Find + Ball','A','"Football" is made from "foot" and "ball".'),
  ('Which word is a compound word?','Jumped','Teacher','Rainbow','Singing','C','"Rainbow" = rain + bow — a classic compound word.'),
  ('What compound word means "a box for letters"?','Letterbox','Wordcase','Mailbook','Postbag','A','"Letterbox" = letter + box.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=29;

-- Level 30: Plurals
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the plural of "cat"?','Cates','Catties','Cati','Cats','D','Regular plurals add -s: cat → cats.'),
  ('What is the plural of "child"?','Childs','Childes','Childrens','Children','D','"Children" is an irregular plural of "child".'),
  ('What is the plural of "box"?','Boxs','Boxies','Boxen','Boxes','D','Words ending in -x add -es: box → boxes.'),
  ('What is the plural of "tooth"?','Tooths','Teeth','Teeths','Toothes','B','"Teeth" is the irregular plural of "tooth".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=30;
