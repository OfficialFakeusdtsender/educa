
-- Level 37: Decimals Introduction
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does 0.5 equal as a fraction?','1/4','1/3','1/5','1/2','D','0.5 means five tenths, which equals one half (1/2).'),
  ('What is the decimal for one tenth?','1.0','0.01','0.001','0.1','D','One tenth written as a decimal is 0.1.'),
  ('Which decimal is greater: 0.3 or 0.7?','0.3','They are equal','Cannot tell','0.7','D','0.7 is greater than 0.3 — seven tenths is more than three tenths.'),
  ('What is 0.25 as a fraction?','1/2','1/8','1/3','1/4','D','0.25 = 25/100 = 1/4.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=37;

-- Level 38: Rounding Numbers
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Round 47 to the nearest ten.','40','55','45','50','D','47 is closer to 50 than 40, so it rounds up to 50.'),
  ('Round 23 to the nearest ten.','25','30','10','20','D','23 is closer to 20 than 30, so it rounds down to 20.'),
  ('Round 350 to the nearest hundred.','300','450','250','400','D','350 is exactly halfway — standard rounding goes up to 400.'),
  ('Round 86 to the nearest ten.','80','95','85','90','D','86 is closer to 90 than 80, so it rounds up to 90.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=38;

-- Level 39: Number Patterns
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What comes next: 2, 4, 6, 8, ___?','9','11','12','10','D','The pattern adds 2 each time: 8 + 2 = 10.'),
  ('What comes next: 5, 10, 15, 20, ___?','22','30','28','25','D','The pattern adds 5 each time: 20 + 5 = 25.'),
  ('What comes next: 1, 3, 9, 27, ___?','54','30','36','81','D','Each number is multiplied by 3: 27 × 3 = 81.'),
  ('What comes next: 100, 90, 80, 70, ___?','55','65','50','60','D','The pattern subtracts 10 each time: 70 − 10 = 60.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=39;

-- Level 40: Word Problems Addition
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Tom has 12 apples and gets 8 more. How many does he have?','18','22','16','20','D','12 + 8 = 20 apples.'),
  ('A shop sells 45 pens in the morning and 33 in the afternoon. How many total?','70','85','65','78','D','45 + 33 = 78 pens.'),
  ('There are 24 boys and 18 girls in a class. How many students in total?','40','44','38','42','D','24 + 18 = 42 students.'),
  ('A train carries 150 passengers. At the station 65 more board. How many now?','205','200','225','215','D','150 + 65 = 215 passengers.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=40;

-- Level 41: Word Problems Subtraction
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Maria has 30 stickers and gives 12 to her friend. How many are left?','22','16','20','18','D','30 − 12 = 18 stickers.'),
  ('A tree had 95 oranges. 47 were picked. How many remain?','52','42','58','48','D','95 − 47 = 48 oranges.'),
  ('A bus had 60 passengers. 25 got off at the stop. How many are still on?','30','40','25','35','D','60 − 25 = 35 passengers.'),
  ('A book has 120 pages. Sarah has read 75. How many pages left?','50','40','55','45','D','120 − 75 = 45 pages.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=41;

-- Level 42: Word Problems Multiplication
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('A box holds 6 eggs. How many eggs are in 5 boxes?','24','36','25','30','D','6 × 5 = 30 eggs.'),
  ('Each child gets 4 crayons. There are 7 children. How many crayons total?','25','32','21','28','D','4 × 7 = 28 crayons.'),
  ('A farmer plants 8 rows of corn with 9 plants in each row. How many plants?','63','80','70','72','D','8 × 9 = 72 plants.'),
  ('A car travels 60 km every hour. How far in 3 hours?','150','200','160','180','D','60 × 3 = 180 km.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=42;

-- Level 43: Word Problems Division
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('24 sweets are shared equally among 6 children. How many each?','3','5','6','4','D','24 ÷ 6 = 4 sweets each.'),
  ('A ribbon 45 cm long is cut into 9 equal pieces. How long is each piece?','4 cm','6 cm','3 cm','5 cm','D','45 ÷ 9 = 5 cm per piece.'),
  ('56 books are packed into boxes of 8. How many boxes are needed?','9','6','8','7','D','56 ÷ 8 = 7 boxes.'),
  ('There are 72 pupils in 8 equal groups. How many in each group?','8','10','7','9','D','72 ÷ 8 = 9 pupils per group.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=43;

-- Level 46: Geometry Angles
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How many degrees is a right angle?','45°','180°','270°','90°','D','A right angle is exactly 90 degrees, like the corner of a square.'),
  ('An angle less than 90° is called?','Obtuse','Reflex','Right','Acute','D','An acute angle is any angle smaller than 90°.'),
  ('An angle greater than 90° but less than 180° is called?','Acute','Reflex','Right','Obtuse','D','An obtuse angle is between 90° and 180°.'),
  ('How many degrees are in a straight line?','90°','270°','360°','180°','D','A straight line forms a straight angle of 180°.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=46;

-- Level 47: Geometry Lines
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Lines that never meet and stay the same distance apart are called?','Perpendicular','Intersecting','Curved','Parallel','D','Parallel lines never cross and remain equidistant.'),
  ('Lines that cross each other at right angles are called?','Parallel','Curved','Diagonal','Perpendicular','D','Perpendicular lines meet at exactly 90°.'),
  ('A line that has one endpoint and goes on forever in one direction is a?','Line segment','Ray','Parallel line','Straight line','B','A ray has one fixed endpoint and extends infinitely in one direction.'),
  ('What do we call a section of a line with two endpoints?','Ray','Arc','Line segment','Diagonal','C','A line segment is a portion of a line with two defined endpoints.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=47;

-- Level 48: Symmetry
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a line of symmetry?','A line that makes a shape bigger','A line that divides a shape into two equal mirror halves','A diagonal line','A curved line','B','A line of symmetry splits a shape so both halves are mirror images.'),
  ('How many lines of symmetry does a square have?','2','6','8','4','D','A square has 4 lines of symmetry: 2 diagonal and 2 through midpoints of sides.'),
  ('Which letter has a vertical line of symmetry?','R','G','S','A','D','The letter A is symmetric about a vertical center line.'),
  ('How many lines of symmetry does a circle have?','1','4','8','Infinite','D','A circle has infinite lines of symmetry — any diameter divides it equally.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=48;

-- Level 49: Data and Graphs
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What type of graph uses bars of different heights to compare data?','Pie chart','Line graph','Scatter plot','Bar graph','D','A bar graph uses rectangular bars to show and compare quantities.'),
  ('What does the title of a graph tell you?','The largest value','The source of data','What the graph is about','The scale','C','The title describes what the graph represents.'),
  ('Which chart shows data as slices of a circle?','Bar chart','Line graph','Histogram','Pie chart','D','A pie chart divides a circle into slices representing proportions.'),
  ('What is the purpose of a graph key/legend?','To show the title','To explain what colors or symbols represent','To list all the data','To show the scale','B','A legend/key explains what the colors or symbols in the graph mean.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=49;

-- Level 50: Probability Basics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('If you flip a fair coin, what is the probability of getting heads?','1/4','3/4','1/3','1/2','D','A fair coin has two equally likely outcomes: heads or tails. P(heads) = 1/2.'),
  ('Which word describes an event that will definitely happen?','Impossible','Unlikely','Likely','Certain','D','A certain event has a probability of 1 — it will always happen.'),
  ('A bag has 3 red and 7 blue balls. Which colour is more likely to be drawn?','Red','Neither — equal','Cannot tell','Blue','D','7 blue out of 10 total means blue is more likely (probability 7/10).'),
  ('What is the probability of rolling a 6 on a standard die?','1/3','1/2','1/4','1/6','D','A standard die has 6 faces; the probability of any one face is 1/6.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=50;

-- Level 51: Roman Numerals
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What Roman numeral represents 5?','L','X','I','V','D','V represents the number 5 in Roman numerals.'),
  ('What is X in Roman numerals?','5','50','100','10','D','X represents 10 in Roman numerals.'),
  ('How do you write 9 in Roman numerals?','VIIII','IIX','VIV','IX','D','IX means 10 minus 1 = 9 (subtractive notation).'),
  ('What does XIV represent?','16','13','12','14','D','XIV = 10 + 4 (since I before V means 5−1=4): 10+4=14.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=51;

-- Level 52: Prime Numbers
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a prime number?','A number divisible by many numbers','A number with exactly 2 factors: 1 and itself','An even number','A number greater than 10','B','A prime number has exactly two factors: 1 and itself.'),
  ('Which of these is a prime number?','9','15','4','7','D','7 is prime — its only factors are 1 and 7.'),
  ('Is 1 a prime number?','Yes, it is the first prime','Yes, because it is odd','No, prime numbers must have exactly 2 factors','Only in some definitions','C','1 has only one factor (itself), so it does NOT qualify as prime.'),
  ('Which list contains only prime numbers?','2, 4, 6','1, 3, 5','2, 3, 5','3, 6, 9','C','2, 3, and 5 are all prime numbers.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=52;

-- Level 53: Factors and Multiples
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which of these is a factor of 12?','5','7','4','11','C','4 × 3 = 12, so 4 is a factor of 12.'),
  ('What are the first 4 multiples of 5?','5,10,20,25','5,15,25,35','10,20,30,40','5,10,15,20','D','Multiples of 5: 5×1=5, 5×2=10, 5×3=15, 5×4=20.'),
  ('What is the highest common factor (HCF) of 12 and 18?','3','9','4','6','D','Factors of 12: 1,2,3,4,6,12. Factors of 18: 1,2,3,6,9,18. HCF = 6.'),
  ('What is the lowest common multiple (LCM) of 4 and 6?','8','24','18','12','D','Multiples of 4: 4,8,12... Multiples of 6: 6,12... LCM = 12.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=53;

-- Level 55: Negative Numbers
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which number is less than zero?','-5 < 0? True','0','5','-5','D','Negative numbers like −5 are less than zero.'),
  ('What is -3 + 7?','3','10','-10','4','D','−3 + 7 = +4 (move 7 steps right from −3 on a number line).'),
  ('Which is colder: -10°C or -3°C?','-3°C','They are equal','Cannot tell','-10°C','D','On a number line, −10 is further left (colder) than −3.'),
  ('What is 5 - 8?','3','-13','13','-3','D','5 − 8 = −3 (the result dips below zero).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=55;

-- Level 56: Ratios
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('In a class of 10 boys and 15 girls, what is the ratio of boys to girls?','3:2','15:10','1:2','2:3','D','10 boys to 15 girls = 10:15, simplified to 2:3.'),
  ('A recipe uses 2 cups of flour for every 1 cup of sugar. What is the ratio?','1:2','2:3','3:1','2:1','D','2 cups flour : 1 cup sugar = 2:1 ratio.'),
  ('Simplify the ratio 6:9.','3:6','1:2','3:4','2:3','D','Divide both by 3: 6÷3 = 2, 9÷3 = 3 → 2:3.'),
  ('If the ratio of cats to dogs is 3:5 and there are 9 cats, how many dogs?','10','20','25','15','D','3 parts = 9 cats → 1 part = 3. Dogs = 5 × 3 = 15.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=56;

-- Level 57: Percentages
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does "percent" mean?','Per thousand','Per hundred','Per ten','Per million','B','Percent comes from Latin "per centum" meaning per hundred.'),
  ('What is 50% of 200?','75','125','50','100','D','50% = 1/2; 200 ÷ 2 = 100.'),
  ('What is 25% as a decimal?','2.5','0.025','2.25','0.25','D','25% = 25/100 = 0.25.'),
  ('A shirt costs $40 and is discounted by 10%. What is the new price?','$35','$32','$30','$36','D','10% of $40 = $4; $40 − $4 = $36.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=57;

-- Level 58: Speed Distance Time
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the formula for speed?','Speed = Distance × Time','Speed = Time ÷ Distance','Speed = Distance + Time','Speed = Distance ÷ Time','D','Speed = Distance ÷ Time (e.g. km/h).'),
  ('A car travels 120 km in 2 hours. What is its speed?','50 km/h','70 km/h','80 km/h','60 km/h','D','Speed = 120 ÷ 2 = 60 km/h.'),
  ('A cyclist rides at 15 km/h for 3 hours. How far do they travel?','40 km','55 km','35 km','45 km','D','Distance = Speed × Time = 15 × 3 = 45 km.'),
  ('A train travels 300 km at 100 km/h. How long does the journey take?','2 hours','4 hours','5 hours','3 hours','D','Time = Distance ÷ Speed = 300 ÷ 100 = 3 hours.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=58;

-- Level 59: Averages
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the mean of 4, 8, 12?','6','10','8','9','C','Mean = (4+8+12) ÷ 3 = 24 ÷ 3 = 8.'),
  ('What is the median of 3, 7, 9, 11, 15?','9','11','7','10','A','The median is the middle value when ordered: 3,7,9,11,15 → median = 9.'),
  ('What is the mode of 2, 4, 4, 6, 8, 4?','2','6','8','4','D','The mode is the value that appears most often: 4 appears 3 times.'),
  ('Find the mean of 10, 20, 30, 40.','20','30','35','25','D','Mean = (10+20+30+40) ÷ 4 = 100 ÷ 4 = 25.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=59;
