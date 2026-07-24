
DO $$
DECLARE nid INT;
BEGIN
  -- Novel 21: The Boy Who Mapped the World
  SELECT id INTO nid FROM novels WHERE title = 'The Boy Who Mapped the World';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'What did Elias use to make his early maps?','Ink and parchment','Charcoal on flour sacks','Paint on canvas','Chalk on stone','B','Elias drew maps with charcoal on the back of old flour sacks.'),
  (nid,'What did Elias treasure most?','A silver watch','A brass compass','A leather journal','A cartography textbook','B','He treasured a battered brass compass that had belonged to his grandfather.'),
  (nid,'Why did the merchant need a guide through the mountain pass?','He was blind','The pass was riddled with ravines hidden beneath snow','His horse had been stolen','He could not read maps','B','The pass was steep and riddled with hidden ravines beneath snow.'),
  (nid,'What did Elias spend his reward money on?','Food and sweets','Paper, ink, and a proper ruler','A new compass','Books about navigation','B','He bought paper, ink, and a proper ruler to make real maps.');

  -- Novel 22: Amara and the Library That Forgot
  SELECT id INTO nid FROM novels WHERE title = 'Amara and the Library That Forgot';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'What was wrong with the books on River Solenne?','They were torn apart','Their pages were completely blank','They were in a foreign language','They were locked away','C','The pages were smooth and white — the words had disappeared overnight.'),
  (nid,'What did the note beside the glowing seed say?','Books must be returned after reading','Knowledge taken without gratitude returns to its source','The river''s history is forbidden','Only librarians may open this case','B','The note said knowledge returns to its source when taken without gratitude.'),
  (nid,'How did Amara call the knowledge back?','She recited a spell','She paid a fine','She asked a question with genuine wonder','She donated a new book','C','She wrote a genuinely wondering question in her notebook, which broke the enchantment.'),
  (nid,'What lesson did Amara carry with her forever?','Libraries are dangerous places','We are temporary guardians of knowledge and must keep wondering','Books should be kept at home','Knowledge belongs to whoever buys it','B','The story teaches that knowledge does not belong to us — we must stay curious to keep it alive.');

  -- Novel 23: The Engineer Who Built Bridges in the Dark
  SELECT id INTO nid FROM novels WHERE title = 'The Engineer Who Built Bridges in the Dark';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'How long had the two halves of the town been divided?','Ten years','Twenty years','Forty years','A hundred years','C','The two sides of the town had not spoken in forty years.'),
  (nid,'Why had no bridge been built before Tomas arrived?','It was technically impossible','The ravine was too wide','The town council argued endlessly and decided nothing','No engineer had ever visited','C','The council debated design, cost, management, and naming without ever deciding.'),
  (nid,'What was notable about how Tomas hired his workers?','He hired only engineers','He worked entirely alone','He hired from both sides equally and paid them the same','He only hired from the eastern side','C','He deliberately hired equally from both sides of the ravine and paid the same wage.'),
  (nid,'What did Tomas say the bridge should be named after?','Himself','The ravine','The mayor who funded it','The first woman to cross it','B','"Name it after the ravine," he said. "The ravine was always there."');

  -- Novel 24: Zara and the Ocean That Remembered
  SELECT id INTO nid FROM novels WHERE title = 'Zara and the Ocean That Remembered';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'How did Zara first detect the ocean''s strange signal?','By reading a paper','Her mother pointed it out','She felt a deep harmonic vibration while diving','She saw it on a chart','C','Zara felt the vibration in her ribcage before she heard it with her ears while diving.'),
  (nid,'How did the ocean store its acoustic memories?','In biological coral structures','In chemical signals','In the mathematics of its own fluid dynamics','In geological rock formations','C','The ocean retained imprints in the mathematics of its fluid dynamics — not in any biological structure.'),
  (nid,'What was the ocean''s dominant remembered pattern?','Ancient storms','Seismic earthquakes','The consistent rhythm of tidal cycles','The noise of whale migrations','C','The dominant pattern was the slow, consistent rhythm of tidal cycles — a memory of stability and balance.'),
  (nid,'What did Zara say the ocean was trying to do?','Warn us of an imminent tsunami','Remind us what balance feels like','Communicate with whales','Create new weather patterns','B','Zara said: "It remembers stability — what balance feels like. And I think it''s trying to remind us."');

  -- Novel 25: The Last Beekeeper of Halsworth
  SELECT id INTO nid FROM novels WHERE title = 'The Last Beekeeper of Halsworth';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'Why were bees dying across Halsworth?','Only cold weather','Colony collapse disorder, pesticides, and habitat loss','A disease from overseas','Overharvesting of honey','B','Colony collapse disorder, pesticides, and habitat loss were the combined causes of decline.'),
  (nid,'What did Nora discover about the hive sounds?','All healthy hives sound identical','Stressed hives are always silent','Each hive''s frequency shifted based on its health','The sounds were entirely random','C','A healthy colony had one frequency; stressed and queenless ones shifted to different, higher tones.'),
  (nid,'What did Nora''s data reveal about the weakest hives?','They were always the smallest hives','They correlated precisely with fields sprayed in July','They were always furthest from water','They were always the oldest hives','B','The weakest hives matched precisely with fields that had been sprayed with pesticide twice in July.'),
  (nid,'How did Grandmother Ida respond to what Nora had done?','She cried with pride','She scolded Nora for speaking to adults','She simply said "Good"','She said nothing at all','C','Ida said "Good" — brief and sincere, her highest form of praise.');

  -- Novel 26: A Thousand Miles on a Bicycle
  SELECT id INTO nid FROM novels WHERE title = 'A Thousand Miles on a Bicycle';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'What inspired Bernard to make his journey?','A government grant','A newspaper article','A student learning algebra from a single torn photocopied page','A letter from a headteacher','C','Kofi told Bernard he had studied all year from one torn page shared among twenty students.'),
  (nid,'How long did Bernard''s journey take?','Four weeks','Seven weeks','Eleven weeks','Four months','C','The outward journey delivering books took eleven weeks.'),
  (nid,'What did the girl at the last school ask when she opened the geometry book?','"What language is this?"','"Can I keep this?"','"Who sent this?"','"Can I learn this?"','D','She studied the triangle diagram carefully and asked: "Can I learn this?"'),
  (nid,'What did Kofi eventually become?','A cyclist','A school headteacher','A mathematics professor','A librarian','C','Kofi became a mathematics professor and dedicated his doctoral thesis to Bernard.');

  -- Novel 27: The Night the Clocks Stopped
  SELECT id INTO nid FROM novels WHERE title = 'The Night the Clocks Stopped';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'At what time did all the clocks in Merton stop?','11:00 pm','3:15 am','Midnight','11:47 pm','D','Every clock stopped simultaneously at precisely 11:47 on a Tuesday night.'),
  (nid,'What was unusual about the stopped clocks?','They all showed the same wrong time','They were running backwards','Each showed a different time significant to its own location''s past','They all showed midnight','C','Each clock stopped at a moment historically significant to its own building or family.'),
  (nid,'What was Elena''s theory about the phenomenon?','An electromagnetic pulse caused it','The town was remembering','A ghost was responsible','The clocks all needed replacing','B','Elena''s conclusion was simply: "The town is remembering."'),
  (nid,'What happened to Elena''s investigation?','It was ignored by the council','It was published in the county historical society journal','It was rejected as unscientific','It was lost in a fire','B','The county historical society published it in their quarterly journal.');

  -- Novel 28: The Physics of Fireflies
  SELECT id INTO nid FROM novels WHERE title = 'The Physics of Fireflies';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'What made the firefly display in Elton extraordinary?','The fireflies were unusually large','They only appeared once a year','Ten thousand fireflies blinked in perfect synchrony','They produced sound instead of light','C','Ten thousand fireflies blinked in perfect synchrony, aligned within milliseconds of each other.'),
  (nid,'Where did Maya find the critical pattern in her data?','In the color of each flash','In the temperature of the meadow','In the gaps and silences between flashes','In the movement paths of individual fireflies','C','The pattern was not in the flashes themselves but in the varying lengths of the silences between them.'),
  (nid,'What mathematical phenomenon explained the firefly synchrony?','Random probability','Geometric progression','Binary counting','Coupled oscillation','D','Coupled oscillation — the same phenomenon seen in synchronized pendulums and heartbeats — explained the pattern.'),
  (nid,'What did the judge''s commendation say about Maya?','She got lucky','She was the youngest winner ever','She built the instrument required to see something already there','She copied findings from a textbook','C','The commendation: "She built the instrument required to see something that was always there."');

  -- Novel 29: The Great Library of Ancient Alexandria
  SELECT id INTO nid FROM novels WHERE title = 'The Great Library of Ancient Alexandria';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'Who founded the Library of Alexandria?','Julius Caesar','Alexander the Great','Eratosthenes','Ptolemy I','D','The library was founded around 300 BC under the patronage of Ptolemy I.'),
  (nid,'What did Eratosthenes famously calculate at Alexandria?','The speed of light','The distance to the Moon','The circumference of the Earth','The number of planets','C','Eratosthenes used a stick, a shadow, and the distance between two cities to calculate Earth''s circumference.'),
  (nid,'How was the library ultimately destroyed?','In a single great fire by Caesar','A flood destroyed the scrolls','It was deliberately demolished','It declined through multiple partial destructions over centuries','D','The library was not destroyed in one event but declined gradually over centuries through instability and partial damage.'),
  (nid,'What is the Bibliotheca Alexandrina?','A digital-only archive','The original library, restored','A modern library near the ancient site shaped like a tilted disc','A museum of original scrolls','C','The Bibliotheca Alexandrina is a modern building shaped like a tilted disc, built near the site of the ancient library.');

  -- Novel 30: The Girl Who Spoke to Glaciers
  SELECT id INTO nid FROM novels WHERE title = 'The Girl Who Spoke to Glaciers';
  INSERT INTO novel_questions (novel_id, question, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
  (nid,'What personal name did Ingrid give to Glacier 7-C?','The Blue One','The Silent One','The Last One','The Old One','D','Ingrid called the glacier "the Old One" — a name that reflected its age and her relationship with it.'),
  (nid,'What made Ingrid''s school project different from a standard science report?','She invented fictional data','She only used photographs','She combined scientific data with oral histories and a personal essay','She refused to use measurements','C','She wove together data, oral histories from elderly residents, ecosystem observations, and a personal essay.'),
  (nid,'By how much had the treeline moved upward in forty years?','Ten meters','Thirty meters','One hundred meters','Sixty meters','D','A botanist showed Ingrid maps revealing the treeline had risen sixty meters in forty years.'),
  (nid,'What did Ingrid write about grief and responsibility in her essay?','The glacier grieves in silence','Grief belongs to the glacier, not to us','Scientists must not attach emotion to data','The grief belongs to us, and so does the responsibility','D','She wrote: "The grief belongs to us. And so, I think, does the responsibility."');
END $$;
