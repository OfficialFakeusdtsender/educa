
-- Level 96: Prepositions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is a preposition in "The cat is under the table"?','cat','table','is','under','D','"Under" shows the position of the cat relative to the table — it is a preposition.'),
  ('Which sentence uses a preposition correctly?','She looked above the shelf.','She went at the shop.','He arrived on Monday.','Both A and C','D','"On Monday" uses the correct preposition for days; "above" and "in" are also correct prepositions.'),
  ('Which is a preposition of time?','Over','Behind','During','Between','C','"During" shows when something happens — it is a preposition of time.'),
  ('Fill in: "She walked ___ the bridge."','with','at','on','across','D','"Across" means from one side to the other — the correct preposition here.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=96;

-- Level 97: Conjunctions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word is a coordinating conjunction?','Because','Although','And','When','C','"And" is a coordinating conjunction (FANBOYS: For, And, Nor, But, Or, Yet, So).'),
  ('Which conjunction shows contrast?','And','So','Because','But','D','"But" connects two contrasting ideas — it is a coordinating conjunction.'),
  ('Which word is a subordinating conjunction?','Or','Nor','Because','Yet','C','"Because" introduces a subordinate clause explaining a reason.'),
  ('Fill in: "She studied hard, ___ she passed the exam."','but','nor','yet','so','D','"So" shows result — she studied hard, so she passed.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=97;

-- Level 98: Articles
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which article is used before a vowel sound?','The','A','Both A and An','An','D','"An" is used before words that start with a vowel sound: an apple, an hour.'),
  ('Fill in: "She is ___ honest person."','a','the','both are correct','an','D','"Honest" starts with a silent h, so the vowel sound /ɒ/ requires "an".'),
  ('Which sentence uses articles correctly?','She saw a elephant.','He is an hero.','I saw a cat and an owl.','They bought an car.','C','"A cat" (consonant sound) and "an owl" (vowel sound) — both correct.'),
  ('When do we use "the"?','Before any noun','Before plural nouns only','Before a specific, known noun','Before abstract nouns only','C','"The" is the definite article — used when both speaker and listener know which specific thing is meant.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=98;

-- Level 101: Punctuation Full Stop and Comma
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Where does a full stop (period) go?','In the middle of a sentence','After a question','At the end of a statement sentence','Before the subject','C','A full stop ends a declarative (statement) sentence.'),
  ('Which sentence uses a comma correctly?','I like cats dogs and fish.','I like cats, dogs, and fish.','I, like cats dogs and fish.','I like, cats dogs and fish.','B','Commas separate items in a list: cats, dogs, and fish.'),
  ('When is a comma used before a conjunction?','Never','When joining two independent clauses','Only with "and"','After every word','B','A comma is used before coordinating conjunctions (but, and, or) joining independent clauses.'),
  ('Which is the correct use of a full stop?','Dr Smith? works here.','She ran. And jumped.','She ran fast. He followed slowly.','Was she ready. She thought so.','C','Each sentence ends with a full stop in the correct position.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=101;

-- Level 102: Punctuation Question and Exclamation
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which punctuation mark ends a question?','!','.','?',',','C','A question mark (?) ends an interrogative sentence.'),
  ('Which sentence needs an exclamation mark?','What time is it','She went to school','Watch out for that car','He is tall','C','"Watch out for that car!" expresses urgency — it needs an exclamation mark.'),
  ('How many exclamation marks should you normally use at the end of a sentence?','3','As many as needed','2','1','D','Standard writing uses only one exclamation mark at the end of a sentence.'),
  ('Which is punctuated correctly?','How are you.','What a surprise!','Come here?','She won!?','B','"What a surprise!" correctly uses an exclamation mark for an exclamatory sentence.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=102;

-- Level 103: Punctuation Apostrophe
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does the apostrophe show in "the girl''s book"?','A plural','Possession — the book belongs to the girl','A contraction','A question','B','Apostrophe + s after a singular noun shows possession.'),
  ('What is the contraction for "do not"?','dont','do''nt','don''t','d''ont','C','"Don''t" = do + not, with the apostrophe replacing the missing "o".'),
  ('Where does the apostrophe go for a plural possessive (e.g. the boys'' bikes)?','Before the s: boy''s bikes','No apostrophe needed','After the s: boys'' bikes','In the middle: bo''ys bikes','C','For a plural noun ending in s, the apostrophe comes after the s: boys''.'),
  ('Which sentence uses the apostrophe correctly?','Its raining outside.','The cat licked it''s paw.','Its'' tail is long.','It''s a lovely day.','D','"It''s" = it is. "Its" (no apostrophe) is possessive. "It''s a lovely day" is correct.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=103;

-- Level 104: Punctuation Quotation Marks
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What are quotation marks used for?','To show a list','To end a sentence','To enclose the exact words spoken by someone','To show possession','C','Quotation marks (" ") enclose direct speech — the exact words someone said.'),
  ('Which sentence is punctuated correctly?','She said, "I am ready."','She said "I am ready".','She said, I am ready.','She said "I am ready."','A','The comma before the quote and period inside the closing marks is standard practice.'),
  ('What do we use to show a quote within a quote?','Double quotation marks','Brackets','Single quotation marks','Dashes','C','Single quotation marks ('' '') are used for a quote inside another quote.'),
  ('In reported speech, do we use quotation marks?','Always','Only for questions','Never — reported speech does not use quotation marks','Only sometimes','C','Reported speech paraphrases what was said and does not use quotation marks.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=104;

-- Level 105: Capitalization Rules
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word should always be capitalized?','Monday','table','run','happy','A','Days of the week like Monday are proper nouns and always capitalized.'),
  ('Which sentence is capitalized correctly?','she lives in london.','She lives in London.','She Lives In London.','she Lives in London.','B','Only sentence-start and proper nouns (London) are capitalized.'),
  ('Which word does NOT need to be capitalized in a title?','River','The (in the middle of a title)','Amazon','Africa','B','Short words like "the", "a", "of" are not capitalized in the middle of a title.'),
  ('When is the pronoun "I" capitalized?','Only at sentence start','Never','Only in formal writing','Always','D','The pronoun "I" is always written as a capital letter, regardless of position.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=105;

-- Level 108: Homophones
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which pair are homophones?','Cat / Bat','Big / Small','There / Their','Run / Walk','C','"There" and "their" sound the same but have different meanings and spellings.'),
  ('Fill in: "I ___ a bear in the forest." (past tense of see)','Sea','Si','See','Saw','D','"Saw" is the past tense of "see" — not to be confused with "sea" (water).'),
  ('Which word means "to write in a letter"?','Male','Mole','Mile','Mail','D','"Mail" means to send a letter. "Male" is the homophone meaning the masculine gender.'),
  ('Fill in: "The wind ___ through the trees." (past tense of blow)','Blew','Blue','Blew/Blue','Bloo','A','"Blew" is the past tense of "blow". "Blue" is the colour — they are homophones.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=108;

-- Level 110: Suffixes
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does the suffix "-ful" mean?','Without','Full of','Relating to','The act of','B','"Hopeful" = full of hope. The suffix "-ful" means "full of".'),
  ('What does "-less" mean as a suffix?','Having more','Full of','Without','Before','C','"Hopeless" = without hope. "-less" means "without".'),
  ('What is the noun form of "happy" using a suffix?','Happier','Unhappy','Happily','Happiness','D','"Happiness" uses the suffix "-ness" to turn the adjective into a noun.'),
  ('Which word uses the suffix "-tion" to form a noun?','Quickly','Action','Runner','Helpful','B','"Action" uses the suffix "-tion" to form a noun from the verb "act".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=110;

-- Level 111: Root Words
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a root word?','A word about plants','The suffix of a word','The core word that other words are built from','A word that cannot be changed','C','A root word is the base form from which prefixes and suffixes are added.'),
  ('What is the root word in "unhappiness"?','Un','Happy','Ness','Unhappy','B','The root is "happy" — "un-" is a prefix and "-ness" is a suffix.'),
  ('The root "port" means "carry". Which word uses this root?','Report only','Export','Portrait','Porthole','B','"Export" uses the root "port" (carry) — to carry goods out of a country.'),
  ('The Greek root "bio" means?','Water','Earth','Life','Light','C','"Bio" means life — biology = study of life; biography = story of a life.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=111;

-- Level 112: Figurative Language
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a simile?','Giving human traits to non-human things','A direct comparison without "like" or "as"','A comparison using "like" or "as"','Repeating initial consonant sounds','C','A simile compares two things using "like" or "as" — "fast as lightning".'),
  ('"The stars are diamonds in the sky" is an example of?','Simile','Alliteration','Personification','Metaphor','D','A metaphor makes a direct comparison without "like" or "as".'),
  ('"The wind whispered through the trees" is an example of?','Simile','Hyperbole','Metaphor','Personification','D','Personification gives human qualities to non-human things — wind cannot whisper.'),
  ('"Peter Piper picked a peck of pickled peppers" uses?','Metaphor','Alliteration','Personification','Onomatopoeia','B','Alliteration is the repetition of the same initial consonant sound.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=112;

-- Level 113: Reading Comprehension
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the main idea of a passage?','The last sentence','A small detail','The central topic the passage is mainly about','The first word','C','The main idea is what the whole passage is primarily about.'),
  ('What is an inference?','A direct quote from the text','The title of a passage','A conclusion drawn from evidence not directly stated','A summary of the text','C','An inference uses clues in the text to work out something not directly said.'),
  ('What are supporting details?','The conclusion of a passage','The title','The topic sentence','Facts or examples that explain and support the main idea','D','Supporting details back up the main idea with evidence, examples, or explanation.'),
  ('When you read to find specific information quickly, you are?','Scanning','Skimming','Inferring','Summarizing','A','Scanning means moving your eyes quickly across text to find specific words or facts.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=113;

-- Level 114: Paragraph Writing
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the purpose of a topic sentence?','To end the paragraph','To provide an example','To introduce the main idea of the paragraph','To list supporting details','C','The topic sentence states the main idea that the whole paragraph will discuss.'),
  ('What do supporting sentences in a paragraph do?','Introduce a new topic','End the paragraph','Contradict the topic sentence','Provide details and evidence for the topic sentence','D','Supporting sentences develop the main idea with facts, examples, or explanations.'),
  ('What is a concluding sentence?','The first sentence','A question at the end','The sentence that summarizes or wraps up the paragraph''s idea','A random extra detail','C','The concluding sentence ends the paragraph by summarizing its point.'),
  ('How many main ideas should a well-written paragraph contain?','As many as possible','Three','One','Two','C','A paragraph should focus on ONE main idea to maintain clarity and coherence.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=114;

-- Level 115: Essay Structure
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What are the three main parts of a standard essay?','Beginning, middle, end','Hook, argument, summary','Introduction, body paragraphs, conclusion','Topic, detail, wrap-up','C','A standard essay has an introduction, body paragraphs, and a conclusion.'),
  ('What is the purpose of the introduction?','To conclude the argument','To list all evidence','To present the body paragraphs','To grab the reader''s attention and state the thesis','D','The introduction hooks the reader and presents the thesis (main argument).'),
  ('What is a thesis statement?','A supporting detail','The title of the essay','A conclusion sentence','The main argument or point of the entire essay','D','The thesis statement presents the essay''s central argument or purpose.'),
  ('What should the conclusion do?','Introduce new arguments','Summarize the main points and restate the thesis','Ask a question only','Copy the introduction word for word','B','The conclusion brings the essay to a close by summarizing key points.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=115;

-- Level 116: Narrative Writing
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What are the 5 key elements of a story?','Characters, setting, plot, conflict, resolution','Start, middle, end, characters, place','Dialogue, action, setting, theme, climax','Introduction, body, conclusion, theme, tone','A','Strong stories have: characters, setting, plot, conflict, and resolution.'),
  ('What is the conflict in a story?','The place where the story happens','The happy ending','The problem or struggle the main character faces','The theme of the story','C','Conflict is the central problem driving the story''s plot.'),
  ('What is the climax of a story?','The introduction','The resolution','The falling action','The most intense or exciting point of the story','D','The climax is the turning point — the peak of tension or drama.'),
  ('What does "resolution" mean in a story?','The problem introduced','The setting description','The list of characters','How the conflict is solved at the end','D','The resolution is when the conflict is resolved and the story wraps up.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=116;

-- Level 117: Descriptive Writing
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the purpose of descriptive writing?','To argue a point','To list facts only','To give instructions','To paint a vivid picture using sensory details','D','Descriptive writing uses the 5 senses to create a vivid image in the reader''s mind.'),
  ('Which sentence is more descriptive?','The dog barked.','The scruffy, mud-caked terrier barked furiously at the rustling bushes.','A dog made noise.','There was a dog.','B','The second sentence uses adjectives, adverbs, and specific details to create a clear image.'),
  ('What are sensory details?','Mathematical calculations','References to famous people','Details that appeal to sight, sound, smell, taste, and touch','Historical facts','C','Sensory details engage the five senses to bring writing to life.'),
  ('Which technique creates atmosphere in descriptive writing?','Bullet points','Using vague language','Numbered lists','Precise vocabulary and figurative language','D','Precise word choice and figurative language (metaphor, simile) create a vivid atmosphere.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=117;

-- Level 118: Persuasive Writing
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the purpose of persuasive writing?','To describe a scene','To tell a story','To inform the reader of facts','To convince the reader to agree with a point of view','D','Persuasive writing aims to influence the reader''s opinion or prompt action.'),
  ('What does PEEL stand for in essay writing?','Point, Elaborate, Explain, Link','Point, Evidence, Explain, Link','Plan, Edit, Express, List','Paragraph, Evidence, Example, Layout','B','PEEL: Point (topic sentence), Evidence (support), Explain (analysis), Link (back to argument).'),
  ('Which of these is a persuasive technique?','Using random sentences','Avoiding evidence','Listing unrelated facts','Using rhetorical questions to engage the reader','D','Rhetorical questions engage readers and make them consider the writer''s argument.'),
  ('What is a counter-argument?','Your main point','An opposing view that you then refute to strengthen your case','Evidence for your claim','Your conclusion','B','Addressing and refuting a counter-argument makes a persuasive essay stronger.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=118;

-- Level 119: Spelling Patterns
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which word has a silent "k"?','Kind','Kite','Knock','Kept','C','"Knock" has a silent k — the k is not pronounced: /nɒk/.'),
  ('Which spelling rule applies to "received"?','"i before e except after c"','Double the final consonant','Drop the silent e','Add -ing directly','A','"Receive" follows the pattern: "ei" after "c" — i before e except after c.'),
  ('When adding "-ing" to "run", you?','Add -ing directly: runing','Drop the last letter','Double the final consonant: running','Add an e: runeing','C','With short-vowel CVC words (consonant-vowel-consonant), double the final consonant before -ing.'),
  ('What is the correct spelling?','Beleive','Believe','Beleve','Beleeve','B','"Believe" is the correct spelling — be-lieve.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=119;

-- Level 120: Irregular Verbs
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the past tense of "go"?','Goed','Goes','Going','Went','D','"Went" is the irregular past tense of "go".'),
  ('What is the past tense of "see"?','Seed','Seened','Sawed','Saw','D','"Saw" is the irregular past tense of "see".'),
  ('What is the past tense of "bring"?','Bringed','Brang','Brung','Brought','D','"Brought" is the correct irregular past tense of "bring".'),
  ('What is the past tense of "buy"?','Buyed','Boughted','Buyd','Bought','D','"Bought" is the correct irregular past tense of "buy".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=120;

-- Level 122: Tense Consistency
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which sentence maintains consistent tense?','She walked in and sits down.','She walks in and sat down.','She walked in and sat down.','She walk in and sits down.','C','Both verbs are past tense: "walked" and "sat" — consistent.'),
  ('Identify the tense error: "He runs to the shop and bought milk."','No error','Runs should be ran','Bought should be buy','Runs and bought — tense shift from present to past','D','The sentence mixes present ("runs") and past ("bought") — tense inconsistency.'),
  ('Which is correctly written in consistent past tense?','We play games and laughed.','We played games and laughed.','We played games and laugh.','We play games and laugh.','B','"Played" and "laughed" are both past tense — consistent.'),
  ('Why is tense consistency important?','To make sentences longer','To use more vocabulary','To keep writing clear and prevent reader confusion','To avoid using verbs','C','Consistent tense helps readers follow the time frame of the writing without confusion.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=122;

-- Level 124: Direct and Indirect Speech
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which is an example of direct speech?','She said she was tired.','He told me he was coming.','Tom said he would help.','Mary said, "I am happy."','D','Direct speech quotes the exact words spoken, enclosed in quotation marks.'),
  ('Convert to indirect speech: She said, "I am hungry."','She said she was hungry.','She said I am hungry.','She says she is hungry.','She told she was hungry.','A','In indirect speech: "I am" → "she was" (pronoun and tense shift).'),
  ('What happens to the tense when converting direct speech to indirect speech?','It moves forward in time','It stays the same always','It moves back in time (backshift)','It changes to future tense','C','In reported speech, tenses shift back: present → past, past → past perfect.'),
  ('Which is correct indirect speech for: He said, "I will come tomorrow."?','He said he will come tomorrow.','He said he would come the next day.','He told he comes the next day.','He said I will come tomorrow.','B','Will → would; tomorrow → the next day in reported speech.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=124;

-- Level 125: Clauses
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a main clause?','A clause that cannot stand alone','A clause with no verb','A phrase without a subject','A clause that can stand alone as a complete sentence','D','A main (independent) clause has a subject and verb and makes sense on its own.'),
  ('What is a subordinate clause?','A clause that stands alone','A phrase with no verb','A clause that depends on the main clause for meaning','A type of sentence','C','A subordinate clause cannot stand alone — it depends on the main clause.'),
  ('Identify the subordinate clause: "She cried because she was sad."','She cried','was sad','She cried because','because she was sad','D','"Because she was sad" is a subordinate clause — it cannot stand alone.'),
  ('Which sentence contains a relative clause?','She is happy and tall.','She sings well.','The book, which I read, was amazing.','He ran fast.','C','"Which I read" is a relative clause introduced by the relative pronoun "which".')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=125;

-- Level 126: Phrases
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a phrase?','A group of words with a subject and verb','A single word','A type of sentence','A group of words without a subject-verb pair that acts as a single unit','D','A phrase is a group of words that functions together but lacks a subject-verb pair.'),
  ('What type of phrase is "the tall woman"?','Verb phrase','Adverbial phrase','Prepositional phrase','Noun phrase','D','A noun phrase is built around a noun — "woman" is the head noun here.'),
  ('Identify the prepositional phrase: "She sat beside the river."','She sat','beside the river','She sat beside','the river','B','"Beside the river" is a prepositional phrase showing where she sat.'),
  ('What is a verb phrase?','A noun with its modifiers','A group of words functioning as an adjective','A main verb plus any helping verbs','A phrase starting with a preposition','C','A verb phrase consists of a main verb and any auxiliary (helping) verbs.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=126;

-- Level 127: Vocabulary Building
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a context clue?','A dictionary definition','Information around an unknown word that helps you figure out its meaning','A spelling rule','A grammar rule','B','Context clues are hints in surrounding text that reveal the meaning of an unfamiliar word.'),
  ('The word "benevolent" likely means kind because of context: "She was benevolent, always donating to charity." What strategy are you using?','Dictionary use','Rhyming','Grammar rules','Context clues','D','The phrase "always donating to charity" is a context clue revealing "benevolent" means kind.'),
  ('Which strategy best helps you build vocabulary over time?','Memorizing random words','Reading widely and looking up unfamiliar words','Only studying word lists','Avoiding difficult texts','B','Regular reading exposes you to new words in context, which is the most effective way to build vocabulary.'),
  ('What does the prefix "bene-" mean in words like "benefit" and "benevolent"?','Against','Bad','Without','Good','D','The Latin prefix "bene-" means good or well.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=127;

-- Level 128: Dictionary Skills
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What are guide words in a dictionary?','Words that guide you to the right shelf','The first and last entry words printed at the top of each page','Words printed in bold','The pronunciation symbols','B','Guide words at the top of dictionary pages show the first and last entry on that page.'),
  ('What does the abbreviation "n." mean in a dictionary entry?','Negative','Number','Noun','None','C','In dictionary entries, "n." stands for noun.'),
  ('What do the symbols in brackets after a word show you?','Its definition','Its part of speech','Its etymology','Its pronunciation','D','Phonetic symbols in brackets (e.g. /ˈhæpɪ/) show how to pronounce the word.'),
  ('Words in a dictionary are arranged in what order?','By length','By frequency of use','By topic','Alphabetical order','D','All words in a dictionary are arranged in alphabetical order.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=128;

-- Level 129: Proofreading
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is proofreading?','Writing a first draft','Carefully checking written work for errors in grammar, spelling, and punctuation','Brainstorming ideas','Adding new paragraphs','B','Proofreading is the final check of written work to catch and correct errors.'),
  ('Which sentence contains a spelling error?','She went to the park.','He recieved a letter.','They are going home.','We had lunch together.','B','"Received" is misspelled — it should be "received" (i before e except after c).'),
  ('Which sentence has a punctuation error?','She asked, "Are you ready?"','Its a lovely day.','He ran quickly.','They left early.','B','"It''s a lovely day" needs an apostrophe — "its" without apostrophe means belonging to it.'),
  ('What is the best approach when proofreading your own work?','Read at normal speed','Only check spelling','Leave it for a while then read aloud slowly','Ask a friend to proofread first only','C','Reading aloud slowly after a break helps you catch errors you might miss when reading silently.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=129;

-- Level 130: Creative Writing Prompts
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is a writing prompt?','A completed story','A spelling test','A grammar rule','A starting idea or trigger that inspires a piece of writing','D','A writing prompt gives writers a starting point — an image, sentence, or question.'),
  ('Which technique helps overcome writer''s block?','Stopping writing forever','Waiting for perfect ideas','Freewriting — writing continuously without stopping to edit','Only writing when inspired','C','Freewriting (writing non-stop for a set time) breaks through blocks by bypassing self-criticism.'),
  ('What is "show, don''t tell" in creative writing?','Providing a diagram','Using more adverbs','Listing facts directly','Describing actions and details so the reader feels the emotion, rather than stating it','D','"Show, don''t tell" creates vivid writing: instead of "She was angry," write "She slammed the door."'),
  ('Which element makes a story character memorable?','Being perfect with no flaws','Having a clear personality, wants, flaws, and growth','Being described physically in detail only','Having an unusual name','B','Memorable characters have depth: clear goals, personality, believable flaws, and change over time.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=130;
