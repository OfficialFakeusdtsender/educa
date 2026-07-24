
-- Level 66: Food Chains
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is an organism that makes its own food called?','Consumer','Decomposer','Omnivore','Producer','D','Producers (plants) make their own food via photosynthesis.'),
  ('What do we call animals that eat only plants?','Carnivores','Omnivores','Predators','Herbivores','D','Herbivores eat only plants — e.g. cows, rabbits, deer.'),
  ('What role do decomposers play in a food chain?','They eat producers','They eat consumers','They break down dead matter into nutrients','They produce sunlight','C','Decomposers break down dead organisms and return nutrients to the soil.'),
  ('In the food chain: Grass → Rabbit → Fox, what is the rabbit?','Producer','Decomposer','Top predator','Primary consumer','D','The rabbit eats the grass (producer), making it a primary consumer.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=66;

-- Level 67: Ecosystems
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is an ecosystem?','Only the living things in an area','Only the non-living things in an area','A community of living things interacting with their environment','A single type of animal habitat','C','An ecosystem includes all living organisms AND their non-living environment.'),
  ('Which biome is characterized by very little rainfall and extreme temperatures?','Rainforest','Tundra','Ocean','Desert','D','Deserts receive very little rain and have extreme hot or cold temperatures.'),
  ('What is biodiversity?','The number of plants in an area','The variety of different species in an ecosystem','The amount of rainfall','The size of an ecosystem','B','Biodiversity refers to the variety of life forms within an ecosystem.'),
  ('What happens to an ecosystem when a keystone species is removed?','Nothing changes','Only plants are affected','The ecosystem can collapse or change dramatically','Other species reproduce more','C','Keystone species have disproportionate effects — their removal disrupts the whole system.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=67;

-- Level 68: Rocks and Minerals
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which type of rock is formed from cooled magma or lava?','Metamorphic','Sedimentary','Fossil','Igneous','D','Igneous rocks form when magma cools and solidifies — e.g. granite, basalt.'),
  ('Which type of rock is formed from layers of compressed sediment?','Igneous','Metamorphic','Volcanic','Sedimentary','D','Sedimentary rocks form when sediments are compacted over time — e.g. sandstone, limestone.'),
  ('What do we call rocks that have been changed by heat and pressure?','Igneous','Sedimentary','Crystal','Metamorphic','D','Metamorphic rocks were once other rock types transformed by heat/pressure — e.g. marble.'),
  ('Which mineral is the hardest on the Mohs scale?','Quartz','Talc','Feldspar','Diamond','D','Diamond scores 10 on the Mohs hardness scale — the hardest natural mineral.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=68;

-- Level 70: Simple Machines
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which simple machine is a sloping surface used to move objects to a higher level?','Pulley','Lever','Wedge','Inclined plane','D','An inclined plane (ramp) reduces the force needed to raise an object.'),
  ('A seesaw is an example of which simple machine?','Wheel and axle','Pulley','Wedge','Lever','D','A seesaw is a lever — a rigid bar that pivots around a fulcrum.'),
  ('Which simple machine consists of a wheel with a rope or chain?','Inclined plane','Wedge','Screw','Pulley','D','A pulley uses a wheel and rope to redirect or multiply force.'),
  ('A screw is a type of which simple machine wrapped around a cylinder?','Lever','Pulley','Wheel and axle','Inclined plane','D','A screw is an inclined plane wrapped into a spiral around a cylinder.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=70;

-- Level 72: Magnetism
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What are the two poles of a magnet called?','Positive and negative','East and west','Up and down','North and south','D','Every magnet has a north pole and a south pole.'),
  ('What happens when two like poles of magnets are brought together?','They attract','They neutralize','Nothing happens','They repel','D','Like poles (N-N or S-S) repel each other; unlike poles attract.'),
  ('Which material is attracted to a magnet?','Plastic','Wood','Rubber','Iron','D','Iron and other ferromagnetic materials are attracted to magnets.'),
  ('What is a magnetic field?','The area of a magnet''s colour','The weight of a magnet','The region around a magnet where its force can be felt','The poles of a magnet','C','A magnetic field is the invisible region around a magnet where magnetic force acts.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=72;

-- Level 73: Light and Optics
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is it called when light bounces off a surface?','Refraction','Absorption','Diffraction','Reflection','D','Reflection is when light bounces off a surface back toward the source.'),
  ('What is it called when light bends as it passes from one medium to another?','Reflection','Diffraction','Absorption','Refraction','D','Refraction is the bending of light when it changes speed moving between media.'),
  ('What happens to light when it passes through a prism?','It disappears','It slows down and stops','It is reflected completely','It splits into the colours of the rainbow','D','A prism refracts light, separating white light into its spectrum of colours.'),
  ('At what speed does light travel in a vacuum?','150,000 km/s','100,000 km/s','200,000 km/s','300,000 km/s','D','Light travels at approximately 300,000 km per second in a vacuum.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=73;

-- Level 74: Sound and Waves
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('How does sound travel?','Through light waves','As electromagnetic waves','By vibrations through a medium','Without needing any medium','C','Sound travels as vibrations (mechanical waves) through a medium like air, water, or solids.'),
  ('Can sound travel through a vacuum (empty space)?','Yes, very fast','Only in space','Yes, slowly','No, it needs a medium','D','Sound requires particles to vibrate — it cannot travel through a vacuum.'),
  ('What determines the pitch of a sound?','Amplitude','Volume','Speed','Frequency','D','Higher frequency vibrations produce higher pitch sounds.'),
  ('What do we call the unit of loudness for sound?','Hertz','Newton','Watt','Decibel','D','Sound loudness is measured in decibels (dB).')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=74;

-- Level 75: Heat and Temperature
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the transfer of heat through direct contact called?','Convection','Radiation','Insulation','Conduction','D','Conduction is the transfer of heat through direct physical contact between objects.'),
  ('What is the transfer of heat through fluid movement called?','Conduction','Radiation','Absorption','Convection','D','Convection transfers heat through the movement of liquids or gases.'),
  ('What is the transfer of heat without any medium (like through space) called?','Conduction','Convection','Reflection','Radiation','D','Radiation transfers heat as electromagnetic waves — no medium needed.'),
  ('Which scale measures temperature using 0° for freezing and 100° for boiling water?','Kelvin','Rankine','Fahrenheit','Celsius','D','The Celsius scale sets 0°C as freezing and 100°C as boiling at sea level.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=75;

-- Level 77: Chemical Reactions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What are the starting substances in a chemical reaction called?','Products','Catalysts','Enzymes','Reactants','D','Reactants are the substances that enter a chemical reaction.'),
  ('What are the new substances formed in a chemical reaction called?','Reactants','Catalysts','Elements','Products','D','Products are the new substances formed after a chemical reaction.'),
  ('Which of these is a sign that a chemical reaction has occurred?','Change in shape','Change in size','Change in colour or gas produced','Change in position','C','Color change, gas production, heat change, or precipitate indicate a reaction.'),
  ('What does a catalyst do in a chemical reaction?','It is consumed by the reaction','It slows the reaction to a stop','It speeds up the reaction without being used up','It produces heat','C','A catalyst speeds up a reaction but is not consumed — it can be reused.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=77;

-- Level 78: The Periodic Table
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does the atomic number of an element represent?','The number of neutrons','The number of electrons','The mass of the atom','The number of protons','D','The atomic number equals the number of protons in the nucleus of the element.'),
  ('What is the chemical symbol for gold?','Gd','Go','Gl','Au','D','Gold''s symbol Au comes from the Latin word "aurum".'),
  ('What is the chemical symbol for water?','W','WO','WA','H₂O','D','Water is made of 2 hydrogen atoms and 1 oxygen atom: H₂O.'),
  ('In which group of the periodic table are the noble gases?','Group 1','Group 7','Group 18','Group 2','C','Noble gases (He, Ne, Ar, etc.) are in Group 18 — they are very unreactive.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=78;

-- Level 79: Living vs Non-Living
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which of these is a characteristic of all living things?','They are all green','They all move fast','They grow and reproduce','They all live in water','C','All living things grow, reproduce, respond to stimuli, and use energy.'),
  ('Which of these is a non-living thing?','Mushroom','Bacteria','Rock','Moss','C','A rock does not grow, reproduce, or respond — it is non-living.'),
  ('What process do all living things use to get energy?','Evaporation','Photosynthesis only','Respiration','Crystallization','C','All living organisms carry out cellular respiration to release energy from food.'),
  ('What does MRS GREN stand for in biology?','A scientist''s name','7 characteristics of living things','A type of bacteria','A classification system','B','MRS GREN: Movement, Respiration, Sensitivity, Growth, Reproduction, Excretion, Nutrition.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=79;

-- Level 81: Genetics and Heredity
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is DNA?','A type of protein','The molecule that carries genetic instructions','A cell organelle','A type of sugar','B','DNA (deoxyribonucleic acid) carries the genetic blueprint for all living organisms.'),
  ('What do we call alternative forms of a gene?','Chromosomes','DNA strands','Alleles','Proteins','C','Alleles are different versions of the same gene — e.g. the gene for eye colour has brown and blue alleles.'),
  ('What is a dominant allele?','An allele that is always recessive','An allele that only shows in females','An allele that is expressed even when only one copy is present','An allele that is always hidden','C','A dominant allele produces its trait even if only one copy is inherited.'),
  ('Where is DNA found in a cell?','Mitochondria','Cell membrane','Ribosome','Nucleus','D','DNA is stored in the nucleus of the cell, coiled into chromosomes.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=81;

-- Level 82: Evolution and Adaptation
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who proposed the theory of evolution by natural selection?','Gregor Mendel','Isaac Newton','Albert Einstein','Charles Darwin','D','Charles Darwin proposed natural selection as the mechanism of evolution in "On the Origin of Species" (1859).'),
  ('What is natural selection?','Random changes in genes','Breeding animals artificially','The process where better-adapted organisms survive and reproduce more','Organisms choosing their own traits','C','Natural selection: traits that improve survival are passed on; others die out.'),
  ('What is an adaptation?','A change in behavior only','A feature that helps an organism survive in its environment','A type of mutation','The extinction of a species','B','An adaptation is any inherited trait that increases an organism''s fitness in its environment.'),
  ('What is the term for a species that no longer exists?','Endangered','Rare','Extinct','Vulnerable','C','An extinct species has died out completely and no longer exists on Earth.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=82;

-- Level 84: Earth's Layers
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is the outermost layer of the Earth called?','Mantle','Core','Magma','Crust','D','The crust is the thin, solid outer layer of the Earth where we live.'),
  ('What is the thickest layer of the Earth?','Outer core','Crust','Inner core','Mantle','D','The mantle is the largest layer, extending about 2,900 km beneath the crust.'),
  ('What is the Earth''s inner core made of?','Liquid rock','Gas and steam','Solid iron and nickel','Water','C','The inner core is a solid ball of iron and nickel at extreme pressure and temperature.'),
  ('What do we call the semi-molten rock in the mantle that can flow slowly?','Lava','Crust','Sediment','Magma','D','Magma is the hot, semi-liquid rock in the mantle. It becomes lava when it erupts.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=84;

-- Level 85: Volcanoes and Earthquakes
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What causes earthquakes?','Heavy rain','The movement of tectonic plates','Ocean currents','Strong winds','B','Earthquakes occur when tectonic plates grind, collide, or pull apart, releasing energy.'),
  ('What instrument measures the strength of earthquakes?','Barometer','Thermometer','Seismograph','Anemometer','C','A seismograph detects and records the ground movements caused by earthquakes.'),
  ('What is the point underground where an earthquake starts called?','Epicenter','Crater','Fault','Focus (Hypocenter)','D','The focus (hypocenter) is the underground origin point of an earthquake.'),
  ('What do we call the molten rock that flows out of a volcano?','Magma','Ash','Steam','Lava','D','Once magma erupts from a volcano, it is called lava.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=85;

-- Level 86: Space Exploration
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What was the name of the first artificial satellite launched into space?','Apollo 1','Hubble','Voyager','Sputnik 1','D','Sputnik 1, launched by the Soviet Union in 1957, was the first artificial satellite.'),
  ('Who was the first human to walk on the Moon?','Buzz Aldrin','Yuri Gagarin','John Glenn','Neil Armstrong','D','Neil Armstrong became the first person to walk on the Moon on July 20, 1969.'),
  ('Who was the first human to travel in space?','Neil Armstrong','Alan Shepard','Valentina Tereshkova','Yuri Gagarin','D','Yuri Gagarin of the Soviet Union made the first human spaceflight on April 12, 1961.'),
  ('What does NASA stand for?','National Aeronautics and Space Administration','North American Space Agency','National Astronaut and Satellite Association','New Aeronautics and Science Academy','A','NASA stands for National Aeronautics and Space Administration.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=86;

-- Level 87: The Environment
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What does conservation mean?','Destroying natural resources','Using resources without limit','The protection and careful management of the environment','Building more cities','C','Conservation involves protecting natural resources and habitats for future generations.'),
  ('What is pollution?','Adding oxygen to air','Cleaning rivers','Making plants grow','Introducing harmful substances into the environment','D','Pollution is the contamination of air, water, or soil with harmful substances.'),
  ('What is the three Rs of environmental care?','Read, Recite, Remember','Run, Rest, Repeat','Reduce, Reuse, Recycle','Remove, Replace, Restore','C','The 3Rs — Reduce, Reuse, Recycle — help minimize waste and protect the environment.'),
  ('What is the ozone layer?','A layer of water vapour','A gas that causes global warming','A layer of ozone gas in the atmosphere that protects Earth from UV radiation','The layer closest to Earth','C','The ozone layer in the stratosphere absorbs harmful ultraviolet radiation from the Sun.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=87;

-- Level 88: Human Impact on Nature
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('What is deforestation?','Planting more trees','The large-scale clearing of forests','A type of weather pattern','Growing crops in forests','B','Deforestation is the removal of forests, often for farming or development.'),
  ('What gas released by burning fossil fuels contributes most to climate change?','Oxygen','Nitrogen','Carbon dioxide','Hydrogen','C','CO₂ from burning fossil fuels is the main driver of the greenhouse effect and climate change.'),
  ('What is the greenhouse effect?','Growing plants in glass houses','The process by which certain gases trap heat in the atmosphere','How the ozone layer forms','A type of solar energy','B','Greenhouse gases (CO₂, methane) trap heat in Earth''s atmosphere, warming the planet.'),
  ('What is one way individuals can help reduce carbon emissions?','Burn more fuel','Use more plastic','Use public transport or walk instead of driving','Buy new appliances regularly','C','Using public transport, cycling, or walking reduces the burning of fossil fuels.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=88;

-- Level 89: Energy Sources
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Which energy source is renewable?','Coal','Natural gas','Oil','Solar power','D','Solar power is renewable — it comes from the sun and will not run out.'),
  ('Which of these is a fossil fuel?','Wind','Solar','Tidal','Coal','D','Coal is formed from ancient organic matter over millions of years — it is a fossil fuel.'),
  ('What does a wind turbine convert wind into?','Heat','Fuel','Water','Electricity','D','Wind turbines convert the kinetic energy of wind into electrical energy.'),
  ('Why are fossil fuels called non-renewable?','They are very expensive','They produce no energy','They release no gases','They take millions of years to form and will eventually run out','D','Fossil fuels form over millions of years and cannot be replenished at the rate we use them.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=89;

-- Level 90: Technology and Inventions
INSERT INTO quiz_questions (level_id, question, option_a, option_b, option_c, option_d, correct_option, explanation)
SELECT id, q, a, b, c, d, ans, expl FROM quiz_levels, (VALUES
  ('Who invented the telephone?','Thomas Edison','Nikola Tesla','Guglielmo Marconi','Alexander Graham Bell','D','Alexander Graham Bell is credited with inventing the telephone in 1876.'),
  ('Who invented the light bulb (practical version)?','Benjamin Franklin','Albert Einstein','Nikola Tesla','Thomas Edison','D','Thomas Edison developed a practical, long-lasting incandescent light bulb in 1879.'),
  ('What did Tim Berners-Lee invent?','The smartphone','Social media','The World Wide Web','Email','C','Tim Berners-Lee invented the World Wide Web (WWW) in 1989.'),
  ('What was the first programmable computer called?','ENIAC','Colossus','IBM PC','UNIVAC','A','ENIAC (1945) is widely considered the first general-purpose electronic computer.')
) AS t(q,a,b,c,d,ans,expl) WHERE level_number=90;
