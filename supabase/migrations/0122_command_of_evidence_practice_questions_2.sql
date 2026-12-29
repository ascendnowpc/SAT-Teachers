-- ============================================================================
--  0122 — 59 more Command of Evidence questions for the practice pool
--
--  The OnePrep Command of Evidence set, into the English practice pool —
--  19 easy, 20 medium, 20 hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → Information and Ideas → Command of Evidence, 197 questions,
--  sent in December 2026 and numbered as OnePrep numbers them.
--
--  WHAT IS LEFT OUT.
--    * Q1 to Q138 are in 0121.
--    * Q11, Q21, Q31, Q41 and Q52 are still to come: the first four were
--      not sent, and the passage of Q52 was cut off in its screenshot.
--
--  WHAT GOES WHERE (as in 0121).
--    * passage      the text, with a break after an introduction.
--    * image_url    tables and charts, redrawn as pictures.
--    * difficulty   OnePrep's own label.
--    * rationale    OnePrep's figures: how many of its users answer it
--                   correctly and how long they take. Staff-only.
--    * explanation  written for this bank: why the key is right, then why
--                   each other choice is wrong. OnePrep locks all but the
--                   first step of its explanations.
--    * target_seconds  the house pace for the level (0011).
--
--  CORRECTIONS. OnePrep's wording is kept unless a source contradicts it or
--  the text has a plain slip. The answer letter of every question is
--  unchanged:
--    * Q139  "Coningsby", not "Conningsby";
--    * Q140  one table, not two; the 1873 Vienna event was a "World's Fair
--            (Weltausstellung)", not an "Exposition Universelle";
--    * Q142  "one of the villages": Austen calls Uppercross a village, not
--            a small town;
--    * Q143  "Abyssopelagic" and "Hadalpelagic"; the unit is only in the
--            column heading;
--    * Q145  past tense for finished missions; "Maximum Speed"; Parker
--            Solar Probe 692,000 km/h (December 2024), not 635,300;
--    * Q148  dollar signs and commas in the prices ("1, 400–2,000");
--    * Q150  "Phillis", and 1773 (when the poem was published), not 1771;
--    * Q154  "(Re)" for empty brackets, a table title, and no "downwards":
--            Reynolds's tube lay flat;
--    * Q155  no colon after "as is evident when", and the missing full stop
--            in choice A;
--    * Q156, Q177 spaces in "D. H. Lawrence" and "Caroline M. S. Kirkland";
--    * Q157  the Manx tail is the dominant expression and the full tail the
--            recessive one, not the other way round;
--    * Q159  "a mountainous region", not "a mountainous regions";
--    * Q160, Q178, Q180 capitals and italics in the table made even;
--    * Q163  the unit W/(m · K);
--    * Q164  small "c" in "court masques";
--    * Q165, Q166, Q174, Q191, Q192 full stops added where a quotation
--            ended without one;
--    * Q167  "from instrument to instrument"; the table title names
--            thickness, not intensity; "about one third";
--    * Q168  "perform their jobs well"; "Imperial College London";
--    * Q170  Miss Kirkman is Hamilton's ally in the story, not his
--            assistant;
--    * Q171  an en dash in the years, "50 kW", and a hyphen in "Iñupiaq-
--            language";
--    * Q172  "the complementary goal"; "overconsumption";
--    * Q175  the Colosseum was completed in 80 CE, not 72; the missing
--            blank;
--    * Q179  the story's title is "Life of Ma Parker";
--    * Q180  indium's density is 7.3, not 22.6;
--    * Q181  "composed", "mid-1970s", "outdoor settings";
--    * Q183, Q187 accents in "Émile" and "Brontë";
--    * Q186  "Will threat the rising day", as in the book;
--    * Q187  "ere I reached the bottom of the garden", as in the book;
--    * Q188  "none i' th' world", as in the play; one other character, not
--            a group, speaks to Polixenes in choice C; the missing blank;
--    * Q190  "from the graph", not "from the table"; the missing blank;
--    * Q195  "from regions on the moon".
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q139 · Disraeli's early novels
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q139', 'information_and_ideas',
  'Benjamin Disraeli was both Prime Minister of England and a published novelist. Some literary critics have argued that the content of the early novels is at best loosely related to Disraeli''s political ambitions; as these critics note, some of the novels were published well before Disraeli held British Parliamentary office.',
  null,
  'Which finding, if true, would most directly support the argument of the literary critics?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 43s on average; the middle half of correct answers take 27s to 1:09.',
  '[
    {"label": "A", "body": "Two of Disraeli''s somewhat better-known novels, Sybil and Coningsby, were published in the 1840s, when Disraeli was serving in Parliament."},
    {"label": "B", "body": "Disraeli''s first novel, Vivian Grey, was published in 1826 and addresses political themes in passing, yet Disraeli was first elected to Parliament in 1837."},
    {"label": "C", "body": "Disraeli served as Prime Minister for two non-consecutive terms, publishing the political satire Lothair (1870) shortly after his first term came to an end."},
    {"label": "D", "body": "Disraeli''s final novel, Endymion, appeared in 1880, only one year before his death."}]'::jsonb,
  'B', 'Why B is correct: The critics say that the early novels have only a loose link to Disraeli''s political ambitions. Choice B gives an early novel that touches on politics only "in passing" and that came out 11 years before he entered Parliament.

Why the others are wrong
A: These novels came out while Disraeli was already in Parliament. They are not the early novels that the critics describe.
C: This is about a later novel, written after Disraeli had been Prime Minister. It is also a political satire, which suggests a close link to politics.
D: This is about Disraeli''s last novel, so it says nothing about the early ones.',
  'published', 'command_of_evidence');

-- Q140 · Exhibitions of Chinese art in Europe
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q140', 'information_and_ideas',
  'From the 1840s onwards, European audiences gravitated to exhibitions of Chinese painting, sculpture, furniture, and artisanal crafts. Exhibitions dedicated to these different cultural artifacts were held throughout major cities—London, Paris, and Vienna among them—with hundreds to thousands of individual items on display for any given showcase. Surveying information about such exhibitions, one art historian has argued that the emphasis of these exhibitions underwent a gradual but thorough shift from Chinese everyday goods (household objects, textiles) to Chinese "fine arts" items (paintings, statues) between 1842 and 1878.',
  null,
  'Which choice most effectively uses accurate information from the table to challenge the art historian''s argument?',
  'medium', 'OnePrep rates this medium: 46% of its users answer it correctly, in 1:23 on average; the middle half of correct answers take 53s to 2:05.',
  '[
    {"label": "A", "body": "Household objects played a significant role in Nathan Dunn''s 1842 \"Chinese Collection\" showcase."},
    {"label": "B", "body": "It is unclear whether the artistic media emphasized in the 1867 Exposition Universelle are better classified as everyday objects or \"fine arts\" objects."},
    {"label": "C", "body": "The 1851 Great Exhibition prioritized the industrial and decorative arts while evidently placing less emphasis on painting and sculpture."},
    {"label": "D", "body": "Chinese statues were prominent in both Nathan Dunn''s \"Chinese Collection\" showcase and the 1878 Exposition Universelle."}]'::jsonb,
  'D', 'Why D is correct: The art historian says that exhibitions moved from everyday goods in 1842 to fine arts such as statues by 1878. Choice D shows that statues were already important in 1842. If fine arts were there from the start, there was no thorough shift.

Why the others are wrong
A: This fits the argument. The art historian expects household objects to be important at the start, in 1842.
B: This says only that the 1867 items are hard to classify. An unclear case does not show that the argument is wrong.
C: This also fits the argument. An early exhibition with little painting or sculpture is what the art historian would expect.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q140.png');

-- Q141 · Lisbeth Bede's love for Adam
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q141', 'information_and_ideas',
  'Adam Bede is an 1859 novel by George Eliot. In the novel, Eliot''s narrator describes the intense affection that Adam Bede''s mother, Lisbeth, feels for Adam:',
  null,
  'Which quotation from Adam Bede most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 48s on average; the middle half of correct answers take 28s to 1:15.',
  '[
    {"label": "A", "body": "\"She has been watching with dim eyes the gradually enlarging speck which for the last few minutes she has been quite sure is her darling son Adam. Lisbeth Bede loves her son with the love of a woman to whom her first-born has come late in life.\""},
    {"label": "B", "body": "\"Lisbeth is tall, and in other points too there is a strong likeness between her and her son Adam. Her dark eyes are somewhat dim now—perhaps from too much crying—but her broadly marked eyebrows are still black, her teeth are sound, and as she stands knitting rapidly and unconsciously with her work-hardened hands, she has as firmly upright an attitude as when she is carrying a pail of water on her head from the spring.\""},
    {"label": "C", "body": "\"The night was very still: when Adam opened the door to look out at twelve o''clock, the only motion seemed to be in the glowing, twinkling stars; every blade of grass was asleep.\""},
    {"label": "D", "body": "\"Lisbeth heard the heavy ''thud'' of a running footstep on the turf, and, turning quickly towards the door, she saw Adam enter, looking so pale and overwhelmed that she screamed aloud and rushed towards him before he had time to speak.\""}]'::jsonb,
  'A', 'Why A is correct: The claim is about how strongly Lisbeth loves Adam. Choice A says this directly: he is her "darling son," and she loves him as a mother loves a first child who "has come late in life."

Why the others are wrong
B: This describes how Lisbeth looks and how she resembles Adam. It does not describe her feelings for him.
C: This describes a quiet night. Lisbeth is not mentioned.
D: This is a tempting choice because Lisbeth rushes to Adam. However, it shows her alarm at how he looks at one moment, not the deep affection that she feels for him.',
  'published', 'command_of_evidence');

-- Q142 · The Musgroves in Persuasion
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q142', 'information_and_ideas',
  'Persuasion is an 1818 novel by Jane Austen. At one point, Austen''s narrator describes the Musgroves, a family whose activities are central to the social life of one of the villages where the action of the novel is set:',
  null,
  'Which quotation from Persuasion most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 90% of its users answer it correctly, in 59s on average; the middle half of correct answers take 37s to 1:34.',
  '[
    {"label": "A", "body": "\"The Musgroves, like their houses, were in a state of alteration, perhaps of improvement. The father and mother were in the old English style, and the young people in the new.\""},
    {"label": "B", "body": "\"Mr and Mrs Musgrove were a very good sort of people; friendly and hospitable, not much educated, and not at all elegant. Their children had more modern minds and manners.\""},
    {"label": "C", "body": "\"The neighbourhood was not large, but the Musgroves were visited by everybody, and had more dinner-parties, and more callers, more visitors by invitation and by chance, than any other family. They were more completely popular.\""},
    {"label": "D", "body": "\"There was a family of cousins within a walk of Uppercross, in less affluent circumstances, who depended on the Musgroves for all their pleasures: they would come at any time, and help play at anything, or dance anywhere.\""}]'::jsonb,
  'C', 'Why C is correct: The claim says that the Musgroves are at the center of local social life. Choice C shows this: they were "visited by everybody" and had more dinner parties and visitors "than any other family."

Why the others are wrong
A: This compares the parents with their children. It says nothing about the family''s place in local social life.
B: This describes the parents as friendly but does not say that the neighborhood''s social life centers on them.
D: This is a tempting choice because it shows people who depend on the Musgroves for fun. However, it is about one family of cousins, not the neighborhood as a whole.',
  'published', 'command_of_evidence');

-- Q143 · Finding Sloane's viperfish
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q143', 'information_and_ideas',
  'Dmitry V. Artemenkov, Alexandr N. Benzik, and colleagues constructed a detailed model of the lifecycle of Sloane''s viperfish (Chauliodus sloani), drawing upon specimens of this deep-sea species gathered between 2003 and 2021. Although Sloane''s viperfish lives much of its life in ocean regions where sunlight does not reach, the researchers were able to gather some specimens in areas with sunlight penetration; apparently, ______',
  null,
  'Which choice effectively uses relevant information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 44% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 43s to 1:44.',
  '[
    {"label": "A", "body": "Sloane''s viperfish can be found at depths of 200 m."},
    {"label": "B", "body": "the largest populations of Sloane''s viperfish are found at 1,000 m to 4,000 m below the surface of the ocean."},
    {"label": "C", "body": "it is not necessary to go 1,000 m or more below the surface of the ocean to find Sloane''s viperfish."},
    {"label": "D", "body": "Sloane''s viperfish cannot tolerate pressures above 1,100 atm."}]'::jsonb,
  'C', 'Why C is correct: Some of the fish were caught where there is sunlight. The table shows that sunlight reaches only the two highest zones, which end at 1,000 m. So at least some of these fish can be found less than 1,000 m down.

Why the others are wrong
A: This is a tempting choice because there is some sunlight at 200 m. However, the sunlit zones cover every depth from 0 to 1,000 m, and the passage does not say that any fish were caught at exactly 200 m.
B: The passage says that the fish spends much of its life in the dark, but it does not say which dark zone has the most fish.
D: The passage says nothing about how much pressure the fish can survive.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q143.png');

-- Q144 · Emerson's "Friendship"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q144', 'information_and_ideas',
  '"Friendship" is an 1841 essay by Ralph Waldo Emerson. In the essay, Emerson explains that his past experiences encompass both a spirit of self-reliance and an awareness of exceptional people: ______',
  null,
  'Which quotation from "Friendship" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 46s to 1:44.',
  '[
    {"label": "A", "body": "\"We have a great deal more kindness than is ever spoken. Barring all the selfishness that chills like east winds the world, the whole human family is bathed with an element of love like a fine ether.\""},
    {"label": "B", "body": "\"Our intellectual and active powers increase with our affection. The scholar sits down to write, and all his years of meditation do not furnish him with one good thought or happy expression; but it is necessary to write a letter to a friend, and, forthwith, troops of gentle thoughts invest themselves, on every hand, with chosen words.\""},
    {"label": "C", "body": "\"Let the soul be assured that somewhere in the universe it should rejoin its friend, and it would be content and cheerful alone for a thousand years.\""},
    {"label": "D", "body": "\"I chide society, I embrace solitude, and yet I am not so ungrateful as not to see the wise, the lovely, and the noble-minded, as from time to time they pass my gate.\""}]'::jsonb,
  'D', 'Why D is correct: The claim has two parts: self-reliance and noticing exceptional people. Choice D has both. Emerson says "I embrace solitude," but he also sees "the wise, the lovely, and the noble-minded" who pass his gate.

Why the others are wrong
A: This is about kindness among all people. It mentions neither self-reliance nor exceptional people.
B: This says that thinking of a friend helps a person write. It is not about being self-reliant.
C: This is a tempting choice because it mentions both being alone and having a friend. However, it describes what a soul would feel, not Emerson''s own past, and it does not mention exceptional people.',
  'published', 'command_of_evidence');

-- Q145 · Speeds of space probes
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q145', 'information_and_ideas',
  'Missions that involve launching robotic probes from Earth have been a central part of space exploration. To reach their destinations in different areas of the Solar System, these probes must move at speeds of tens of thousands or hundreds of thousands of kilometers per hour. Helios 2, which traveled to the environs of the Sun, reached 252,800 kilometers per hour, roughly the same speed as another probe, ______',
  null,
  'Which choice effectively uses relevant information from the table to complete the example?',
  'easy', 'OnePrep rates this easy: 96% of its users answer it correctly, in 38s on average; the middle half of correct answers take 25s to 59s.',
  '[
    {"label": "A", "body": "the Parker Solar Probe."},
    {"label": "B", "body": "Juno, a probe sent to Jupiter."},
    {"label": "C", "body": "Cassini-Huygens, a probe sent to Saturn."},
    {"label": "D", "body": "Mariner 10, which explored both Mercury and Venus."}]'::jsonb,
  'B', 'Why B is correct: The blank needs the probe whose speed is closest to 252,800 kilometers per hour. Juno''s speed is 265,000, a difference of only about 12,000.

Why the others are wrong
A: The Parker Solar Probe reached 692,000 kilometers per hour, more than twice the speed of Helios 2.
C: Cassini-Huygens reached 70,200 kilometers per hour, less than a third of the speed of Helios 2.
D: Mariner 10 reached 190,800 kilometers per hour. That is about 62,000 slower than Helios 2, so Juno is a much closer match.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q145.png');

-- Q146 · Fossils in sedimentary rock
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q146', 'information_and_ideas',
  'Three major types of rock—igneous, sedimentary, and metamorphic—are found in the geologic record. Of the three, sedimentary rock contains the most fossils, for good reason. Produced by the movements of superheated minerals, igneous and metamorphic rock easily break down plant and animal remains. By contrast, sedimentary rock covers biological remains without damaging them and keeps fossils safe from disruption.',
  'sedimentary rock contains the most fossils, for good reason.',
  'Which finding, if true, would most directly support the underlined claim?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 33s on average; the middle half of correct answers take 22s to 51s.',
  '[
    {"label": "A", "body": "Some fossils have been found preserved in igneous rock and metamorphic rock."},
    {"label": "B", "body": "Compared to sedimentary and igneous rock, metamorphic rock resists breakage to a greater degree."},
    {"label": "C", "body": "Scientists can easily discern small details of the fossilized animal remains preserved in sedimentary rock."},
    {"label": "D", "body": "Sand and gravel combine to form some types of sedimentary rock."}]'::jsonb,
  'C', 'Why C is correct: The "good reason" is that sedimentary rock protects remains and does not damage them. If scientists can still see small details in these fossils, the rock has preserved them very well.

Why the others are wrong
A: This says that the other two types of rock can also hold fossils. That does not explain why sedimentary rock has the most.
B: This compares how hard it is to break each rock. It says nothing about fossils.
D: This tells what some sedimentary rock is made of. It does not mention fossils or how they are preserved.',
  'published', 'command_of_evidence');

-- Q147 · Oedipus fears a curse
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q147', 'information_and_ideas',
  'Oedipus the King is a circa 429 BCE tragic drama by the Greek playwright Sophocles, translated into English by Gilbert Murray. In the text, King Oedipus speculates that he has unknowingly brought misfortune upon himself: ______',
  null,
  'Which quotation from Oedipus the King most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 90% of its users answer it correctly, in 47s on average; the middle half of correct answers take 26s to 1:31.',
  '[
    {"label": "A", "body": "\"My poor, poor children! Surely long ago / I have read your trouble. Stricken, well I know, / Ye all are, stricken sore.\""},
    {"label": "B", "body": "\"Many tears these days / For [my city''s] sake I have wept, and many ways / Have wandered on the beating wings of thought.\""},
    {"label": "C", "body": "\"When he is swift who steals against my reign / With plots, then swift am I to plot again.\""},
    {"label": "D", "body": "\"I much fear that I have wrought / A curse on mine own head, and knew it not.\""}]'::jsonb,
  'D', 'Why D is correct: The claim has two parts: Oedipus has harmed himself, and he did not know it. Choice D has both. He fears that he has put "a curse on mine own head," and he "knew it not."

Why the others are wrong
A: Here Oedipus feels sorry for his people''s suffering. He does not speak about harming himself.
B: Here Oedipus says that he has cried and worried about his city. He does not say that he caused his own misfortune.
C: Here Oedipus says that he acts fast against people who plot against him. He sees the danger as coming from others.',
  'published', 'command_of_evidence');

-- Q148 · Goat landscaping services
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q148', 'information_and_ideas',
  'Because goats will readily consume a large number of different types of plants, landscaping services that utilize goats to clear unwanted vegetation have gained popularity. Services of this sort vary considerably in terms of pricing and speed of completion: ______',
  null,
  'Which choice uses relevant and accurate information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 59s on average; the middle half of correct answers take 38s to 1:29.',
  '[
    {"label": "A", "body": "one acre in a residential area can be cleared with roughly 25 goats, while 40 goats are needed for standard brush clearing within the same timeframe."},
    {"label": "B", "body": "the number of goats involved in a project differs depending on whether a \"small residential,\" \"standard brush clearing,\" or \"rapid clearing\" landscaping service is being hired."},
    {"label": "C", "body": "under some circumstances, 40 goats can clear an acre of land in five to seven days."},
    {"label": "D", "body": "\"rapid clearing\" goat landscaping can cost three times as much as \"small residential\" services and can involve more than five times as many goats."}]'::jsonb,
  'D', 'Why D is correct: The blank must show how much these services vary. Choice D compares two services: rapid clearing costs $3,000 or more, which can be three times the $800 to $1,200 for a small residential job. It also uses 100 or more goats, not 20 to 25, which helps explain its much faster speed.

Why the others are wrong
A: The timeframes are not the same. A small residential job takes 10 to 14 days per acre, but standard brush clearing takes 5 to 7 days.
B: This is true, but it covers only the number of goats. It does not mention price or speed.
C: This matches the table, but it describes only one service. It does not show that services vary.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q148.png');

-- Q149 · Lizzie and Laura in "Goblin Market"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q149', 'information_and_ideas',
  'In the narrative poem "Goblin Market," Christina Rossetti presents various contrasts between her two primary characters, Lizzie and Laura. A notable contrast of this sort occurs when the two women ______',
  null,
  'Which choice most effectively completes the text with evidence supporting the writer''s claim?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 43s on average; the middle half of correct answers take 28s to 1:06.',
  '[
    {"label": "A", "body": "awaken for a new day of household work: \"Neat like bees, as sweet and busy, / Laura rose with Lizzie.\""},
    {"label": "B", "body": "work on various chores: \"Fed their poultry, sat and sew''d; / Talk''d as modest maidens should.\""},
    {"label": "C", "body": "make an excursion to a \"reedy brook\": \"Lizzie most placid in her look, / Laura most like a leaping flame.\""},
    {"label": "D", "body": "try to locate the otherworldly \"market\" alluded to in the poem''s title: \"Listening ever, but not catching / The customary cry.\""}]'::jsonb,
  'C', 'Why C is correct: The claim needs a contrast between the two women. Choice C gives one: Lizzie looks "most placid" (calm), but Laura is "most like a leaping flame."

Why the others are wrong
A: This shows the two women as alike. They get up together, and both are "neat like bees."
B: This shows the two women doing the same chores in the same way. There is no contrast.
D: This describes listening for a cry that does not come. It does not show how Lizzie and Laura differ.',
  'published', 'command_of_evidence');

-- Q150 · Wheatley on a hurricane
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q150', 'information_and_ideas',
  '"To a Lady on Her Remarkable Preservation in a Hurricane in North Carolina" is a 1773 poem by Phillis Wheatley. In the text, the speaker recounts how the experience of a catastrophe led another individual—the "lady" of the title—to deep reflections on life and existence: ______',
  null,
  'Which choice from "To a Lady on Her Remarkable Preservation in a Hurricane in North Carolina" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 63% of its users answer it correctly, in 57s on average; the middle half of correct answers take 36s to 1:28.',
  '[
    {"label": "A", "body": "\"Though thou did''st hear the tempest from afar, / And felt''st the horrors of the wat''ry war, / To me unknown, yet on this peaceful shore / Methinks I hear the storm tumultuous roar.\""},
    {"label": "B", "body": "\"The billows rave, the wind''s fierce tyrant roars, / And with his thund''ring terrors shakes the shores: / Broken by waves the vessel''s frame is rent, / And strows with planks the wat''ry element.\""},
    {"label": "C", "body": "\"And sure some heav''nly oracle design''d / At that dread crisis to instruct thy mind / Things of eternal consequence to weigh.\""},
    {"label": "D", "body": "\"Thy daughter blooming with superior grace / Again thou see''st, again thine arms embrace.\""}]'::jsonb,
  'C', 'Why C is correct: The claim says that a disaster made the lady think deeply about life. In choice C, the "dread crisis" taught her mind to weigh (think carefully about) "things of eternal consequence."

Why the others are wrong
A: This contrasts the lady, who lived through the storm, with the speaker, who only imagines it. It does not describe the lady''s thoughts.
B: This describes the storm and the broken ship. It says nothing about the lady''s reflections.
D: This describes the lady''s happy reunion with her daughter, not deep thoughts about life.',
  'published', 'command_of_evidence');

-- Q151 · Brutalist buildings
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q151', 'information_and_ideas',
  'As a style of design and construction, the Brutalist architecture that flourished from the 1950s to the 1970s prioritized the use of industrial materials (particularly concrete) to create stark geometric forms. A student writing a paper on the history of architecture claims that Brutalist architects devised buildings that were visually striking but ultimately inefficient in terms of daily practical use.',
  null,
  'Which quotation from an essay by an architecture historian would best illustrate the student''s claim?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 53s on average; the middle half of correct answers take 33s to 1:21.',
  '[
    {"label": "A", "body": "\"Daring uses of sharp angles, as a feature of Brutalism, were not among its failings. Confusing walkways, dangerously low ceilings, and hopelessly inept floorplans were.\""},
    {"label": "B", "body": "\"In the work of some Brutalists, practical concerns outweighed expressive flourishes.\""},
    {"label": "C", "body": "\"With concrete, Brutalists transformed buildings into laboratories of shape and contrast. Libraries, for instance, became testing grounds for concrete curves, towers, spikes, and ramps.\""},
    {"label": "D", "body": "\"Generally, Brutalists resided in one of two camps: those who saw Brutalism as a departure from the past and those who prized continuity with earlier architecture.\""}]'::jsonb,
  'A', 'Why A is correct: The claim has two parts: Brutalist buildings look striking, but they do not work well in daily use. Choice A has both. It praises the "daring" angles and then lists practical problems, such as confusing walkways and low ceilings.

Why the others are wrong
B: This says the opposite. It says that some Brutalists cared more about practical use than about style.
C: This supports only half of the claim. It shows that the buildings looked striking, but it does not say that they were hard to use.
D: This is about how Brutalists saw the past. It does not say how their buildings looked or worked.',
  'published', 'command_of_evidence');

-- Q152 · Video arcades in Japan
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q152', 'information_and_ideas',
  'During the 1980s, video arcades became particularly popular in Japan. These venues remained popular among gamers in the decades that followed. By the late 2000s, Japan''s video arcade industry was considerably smaller; the number of arcades dropped from 26,000 in 1986 to ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 44s on average; the middle half of correct answers take 28s to 1:10.',
  '[
    {"label": "A", "body": "approximately 128 by 2009."},
    {"label": "B", "body": "approximately 127 by 2019."},
    {"label": "C", "body": "12,000 in 2009."},
    {"label": "D", "body": "8,000 in 2019."}]'::jsonb,
  'C', 'Why C is correct: The sentence is about the number of arcades by the late 2000s. The table shows 12,000 arcades in 2009.

Why the others are wrong
A: The number 128 comes from the wrong column. It is Japan''s population in millions, not the number of arcades.
B: This also uses the population column. In addition, 2019 is not in the late 2000s.
D: The table shows 4,000 arcades in 2019, not 8,000, and 2019 is not in the late 2000s.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q152.png');

-- Q153 · Astronomy research in Ghana
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q153', 'information_and_ideas',
  'Planetary scientist Marian Selorm Sapah acknowledges that African countries such as Morocco and Senegal host robust research communities in astrophysics but asserts that her own home country, Ghana, has much room for progress. Here, awareness becomes essential: a 2023 article by Sapah portrays Ghanaian research and resources in astronomy, astrophysics, and related fields as impressive though lacking in publicity.',
  null,
  'Which piece of evidence, if true, would best support Sapah''s portrayal of astronomy and astrophysics research in Ghana?',
  'easy', 'OnePrep rates this easy: 75% of its users answer it correctly, in 26s on average; the middle half of correct answers take 16s to 48s.',
  '[
    {"label": "A", "body": "In the recent past, Ghana has promoted research through organizations modeled on astrophysics societies in the US and the UK."},
    {"label": "B", "body": "Senegal spreads awareness of astronomy and astrophysics through programs such as the Spacebus, an informal traveling showcase that introduces nonspecialists to astronomy research."},
    {"label": "C", "body": "Ghana''s Lake Bosumtwi was created by the impact of a large meteorite over one million years ago."},
    {"label": "D", "body": "Ghana is home to the only research planetarium in West Africa, a fact insufficiently acknowledged by international publications."}]'::jsonb,
  'D', 'Why D is correct: Sapah''s portrayal has two parts: Ghana''s resources are impressive, but few people know about them. Choice D has both. Ghana has the only research planetarium in West Africa, and international publications do not say enough about it.

Why the others are wrong
A: This says that Ghana promotes research. It does not show that the research is impressive or that it lacks publicity.
B: This is about Senegal, not Ghana.
C: This describes how a lake was formed. It does not say anything about research or publicity.',
  'published', 'command_of_evidence');

-- Q154 · Adjusting the Reynolds Number
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q154', 'information_and_ideas',
  'In 1883, Osborne Reynolds performed an experiment meant to determine the conditions under which a liquid transitions from one flow regime to another. Since then, Reynolds''s demonstration (consisting of dyed water flowing through a cylinder of clear water) has served as the basis of the Reynolds Number—a quantity that decreases at higher liquid viscosities and increases at higher liquid velocities and cylinder diameters. Thus, to adjust the flow regime of a dyed liquid from turbulent to transitional, but without altering the diameter of the cylinder through which the dyed liquid is flowing, a student could ______',
  null,
  'Which choice uses relevant and accurate information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 2:00 on average; the middle half of correct answers take 1:26 to 2:40.',
  '[
    {"label": "A", "body": "decrease the velocity of the dyed liquid in order to achieve a Reynolds Number of 2,000 or lower."},
    {"label": "B", "body": "alter the conditions under which the dyed liquid is flowing in order to ensure a lower viscosity and a correspondingly higher velocity."},
    {"label": "C", "body": "achieve a Reynolds Number slightly greater than 3,000 by increasing the velocity of the liquid."},
    {"label": "D", "body": "lower the velocity of the dyed liquid until the associated Reynolds Number is slightly above 2,300."}]'::jsonb,
  'D', 'Why D is correct: Turbulent flow has a Reynolds Number above 4,000, and transitional flow is between 2,300 and 4,000, so the number must go down. Lowering the velocity lowers the number, and a number slightly above 2,300 is in the transitional range.

Why the others are wrong
A: Lowering the velocity is the right kind of change, but a Reynolds Number of 2,000 is too low. Below 2,300, the flow is laminar, not transitional.
B: A lower viscosity and a higher velocity would both raise the Reynolds Number. The flow would stay turbulent.
C: A number slightly above 3,000 is in the transitional range, but increasing the velocity raises the number. It cannot bring the number down from above 4,000.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q154.png');

-- Q155 · Dmitri Karamazov's confession
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q155', 'information_and_ideas',
  'The Brothers Karamazov is an 1880 novel by Fyodor Dostoevsky, here translated from the Russian original by Constance Garnett. Significant portions of the text depict Dmitri Karamazov, a young man who is accused of several crimes; he both acknowledges his misdeeds and attempts to justify his conduct, as is evident when ______',
  null,
  'Which choice most effectively uses a quotation from The Brothers Karamazov to illustrate the claim?',
  'hard', 'OnePrep rates this hard: 51% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 47s to 1:44.',
  '[
    {"label": "A", "body": "Karamazov exclaims that a condemnation of him by another character is \"false, it''s false! It can''t be so! He''s slandering me from spite.\""},
    {"label": "B", "body": "Karamazov, presented with evidence that could prove incriminating, states that \"I''ve never seen it. This is the first time I''ve looked at it.\""},
    {"label": "C", "body": "Karamazov declares to a group of court officials that \"I will tell you my secret. I''ll tell you where I got the money! . . . I''ll reveal my shame, that I may not have to blame myself or you hereafter.\""},
    {"label": "D", "body": "Karamazov, asked whether he is guilty of theft, replies that \"That money was my own, my own, that is, stolen by me . . . not mine, I mean, but stolen by me.\""}]'::jsonb,
  'D', 'Why D is correct: The claim has two parts: Karamazov admits that he did wrong, and he tries to justify it. Choice D has both. He admits that the money was "stolen by me," but he first defends himself by calling it "my own."

Why the others are wrong
A: Here Karamazov says that the accusation is a lie. He does not admit to doing anything wrong.
B: Here Karamazov says that he has never seen the evidence. This is a denial, not an admission.
C: This is a tempting choice because he promises to reveal his "shame." However, he has not yet said what he did, and he does not try to justify it.',
  'published', 'command_of_evidence');

-- Q156 · Lawrence on American literature
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q156', 'information_and_ideas',
  'Studies in Classic American Literature is a 1923 book by D. H. Lawrence. In the critical essays that form his book, Lawrence claims that innovative writing from the United States has not been sufficiently appreciated:',
  null,
  'Which quotation from Studies in Classic American Literature most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 76% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:32.',
  '[
    {"label": "A", "body": "\"Listen to the States asserting: ''The hour has struck! Americans shall be American. The U.S.A. is now grown up artistically. It is time we ceased to hang on to the skirts of Europe, or to behave like schoolboys let loose from European schoolmasters.''\""},
    {"label": "B", "body": "\"The Russians are explicit and hate eloquence and symbols, seeing in these only subterfuge, whereas the Americans refuse everything explicit and always put up a sort of double meaning. They revel in subterfuge.\""},
    {"label": "C", "body": "\"It is hard to hear a new voice, as hard as it is to listen to an unknown language. We just don''t listen. There is a new voice in the old American classics. The world has declined to hear it, and has blabbed about children''s stories.\""},
    {"label": "D", "body": "\"Let us look at this American artist first. How did he ever get to America, to start with? Why isn''t he a European still, like his father before him?\""}]'::jsonb,
  'C', 'Why C is correct: The claim has two parts: American writing is innovative, and it is not appreciated. Choice C has both. There is "a new voice" in the American classics, and the world "has declined to hear it."

Why the others are wrong
A: This gives the view that American art should be independent of Europe. It does not say that readers have failed to appreciate American writing.
B: This compares the styles of Russian and American writers. It does not say how their work was received.
D: This asks why an American artist left Europe. It does not mention new writing or a lack of appreciation.',
  'published', 'command_of_evidence');

-- Q157 · Dominant traits in cats
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q157', 'information_and_ideas',
  'Geneticists distinguish between dominant and recessive genes, which can lead to different physical traits when inherited by an organism. Among domestic cats, a cat with dominant gene expression for both coat length and hair type would exhibit ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 49s on average; the middle half of correct answers take 33s to 1:11.',
  '[
    {"label": "A", "body": "short hair that is also straight."},
    {"label": "B", "body": "a full tail and long hair."},
    {"label": "C", "body": "wavy hair that is short and dense."},
    {"label": "D", "body": "curly hair with dense coloration."}]'::jsonb,
  'A', 'Why A is correct: The question asks about two traits: coat length and hair type. In the table, the dominant expression is short hair for coat length and a normal straight coat for hair type.

Why the others are wrong
B: Long hair is the recessive expression for coat length. The tail is also not one of the two traits in the question.
C: Short hair is the dominant expression, but wavy hair is recessive. A dominant hair type would be straight.
D: Curly hair is the recessive expression for hair type. This choice also gives color density instead of coat length.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q157.png');

-- Q158 · Why Coelophysis wagged its tail
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q158', 'information_and_ideas',
  'Presumably, dinosaurs of various species had long tails to counterbalance the weight of their necks and heads. This logic may hold true primarily for slow-moving herbivorous dinosaurs, but research published in 2021 by Peter J. Bishop, Antoine Falisse, and colleagues suggests that tails served more dynamic purposes for fast-moving, two-legged theropod dinosaurs. Largely by studying fossil evidence and computer simulations of the ground-based theropod Coelophysis, the researchers concluded that Coelophysis wagged its tail to better regulate its high-speed movements.',
  null,
  'Which finding, if true, would support the conclusion reached by Bishop, Falisse, and colleagues?',
  'medium', 'OnePrep rates this medium: 87% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 43s to 1:34.',
  '[
    {"label": "A", "body": "Coelophysis was one of many theropod dinosaurs that could have realistically wagged its tail while moving its legs."},
    {"label": "B", "body": "When Coelophysis was standing upright, its tail would have jutted directly backward in order to help Coelophysis balance its overall body mass."},
    {"label": "C", "body": "Coelophysis coordinated wags of its tail with leg movements in order to maintain a steady clip when running as well as to handle sharp turns."},
    {"label": "D", "body": "A relatively small theropod, Coelophysis exhibited hunting behaviors recognizable among much larger theropods."}]'::jsonb,
  'C', 'Why C is correct: The researchers say that Coelophysis wagged its tail to control its fast movements. Choice C describes this: the tail moved together with the legs to keep a steady speed and to handle sharp turns.

Why the others are wrong
A: This is a tempting choice because it links tail wagging with leg movement. However, it says only that this was possible, not that it helped control fast movement.
B: This is about keeping balance while standing still. The conclusion is about moving at high speed.
D: This is about hunting. It does not mention the tail.',
  'published', 'command_of_evidence');

-- Q159 · Mountains in A Hero of Our Time
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q159', 'information_and_ideas',
  'A Hero of Our Time is an 1840 novel by Mikhail Lermontov, translated by J. H. Wisdom and Marr Murray. In the text, the narrator travels through a mountainous region, comparing some non-living elements of nature to living beings: ______',
  null,
  'Which choice from A Hero of Our Time most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 56s on average; the middle half of correct answers take 36s to 1:23.',
  '[
    {"label": "A", "body": "\"To right and left loomed grim and mysterious chasms, and masses of mist, eddying and coiling like snakes, were creeping thither along the furrows of the neighbouring cliffs, as though sentient and fearful of the approach of day.\""},
    {"label": "B", "body": "\"A certain rapturous sensation was diffused throughout my veins and I felt a species of delight at being so high up above the world.\""},
    {"label": "C", "body": "\"When we retire from the conventions of society and draw close to nature, we involuntarily become as children: each attribute acquired by experience falls away from the soul, which becomes anew such as it was once and will surely be again.\""},
    {"label": "D", "body": "\"He whose lot it has been, as mine has been, to wander over the desolate mountains, long, long to observe their fantastic shapes, greedily to gulp down the life-giving air diffused through their ravines—he, of course, will understand my desire to communicate, to narrate, to sketch those magic pictures.\""}]'::jsonb,
  'A', 'Why A is correct: The claim needs something non-living in nature that is compared to a living being. In choice A, the mist coils "like snakes" and creeps along "as though sentient and fearful" (as if it could feel and be afraid).

Why the others are wrong
B: This describes the narrator''s own joy at being high in the mountains. It makes no comparison.
C: This does make a comparison, but it compares people to children. It does not compare a non-living part of nature to a living being.
D: This describes the mountains and their air, but it does not compare them to living beings.',
  'published', 'command_of_evidence');

-- Q160 · Counting lines in a sonnet
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q160', 'information_and_ideas',
  'Traditional rhymed poems normally feature regularities in number of lines (total) and number of groupings of lines that rhyme. For a typical English sonnet, there are ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 94% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 49s.',
  '[
    {"label": "A", "body": "fourteen lines and five groups of rhymes."},
    {"label": "B", "body": "fourteen lines and seven groups of rhymes."},
    {"label": "C", "body": "five lines and fourteen groups of rhymes."},
    {"label": "D", "body": "seven lines and fourteen groups of rhymes."}]'::jsonb,
  'B', 'Why B is correct: The row for the English sonnet shows 14 total lines and 7 rhymed groupings.

Why the others are wrong
A: This is the row for the Italian sonnet, which has 14 lines and 5 rhymed groupings.
C: This uses the numbers for the Italian sonnet and also switches them.
D: This uses the correct numbers for the English sonnet but switches them. There are 14 lines and 7 groupings.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q160.png');

-- Q161 · Front Office in Saturday's Child
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q161', 'information_and_ideas',
  'Saturday''s Child is a 1914 novel by Kathleen Norris. In the novel, Norris''s narrator describes a company that relies largely on traveling salesmen and handles their workings through a department known as Front Office; this company''s workings are meant to be extremely transparent to its employees:',
  null,
  'Which quotation from Saturday''s Child most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 47% of its users answer it correctly, in 1:23 on average; the middle half of correct answers take 53s to 2:00.',
  '[
    {"label": "A", "body": "\"Afternoons, from one o''clock until half-past five, seemed endless in Front Office. Mornings, beside being exactly one hour shorter by the clock, could be still more abbreviated by the few moments gained by the disposal of hats and wraps, the dusting of desks, sharpening of pencils, and filling of ink-wells.\""},
    {"label": "B", "body": "\"The work in Front Office was entirely with bills. These bills were of the sales made in the house itself the day before, and those sent by mail from the traveling salesmen, and were accompanied by duplicate bills, on thin yellow sheets.\""},
    {"label": "C", "body": "\"The entire stock was divided into ten of these departments, and there were ten great ledgers in which to make entries for each one. And for every one of a hundred salesmen a separate great sheet was kept for the record of sales, all marked with the rubber stamp ''B. O.,'' or the number of a department in red ink.\""},
    {"label": "D", "body": "\"This whole involved and intricate system had originated, years before, in the brain of one of the younger members of the firm, whose theory was that it would enable everyone concerned to tell ''at a glance'' just where the firm stood, just where profits and losses lay.\""}]'::jsonb,
  'D', 'Why D is correct: The claim says that the company''s workings are meant to be transparent, or easy for its employees to see. Choice D gives this purpose: the system should let "everyone concerned" tell "at a glance" how the firm is doing.

Why the others are wrong
A: This describes how long the workday feels. It does not say that the company''s workings are easy to see.
B: This tells what kind of work Front Office does. It does not say that the work is meant to be clear to employees.
C: This is a tempting choice because it describes careful records. However, it does not say why they are kept, and so many ledgers and sheets could be hard to follow.',
  'published', 'command_of_evidence');

-- Q162 · Unwise ambition in Lady Susan
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q162', 'information_and_ideas',
  'Lady Susan is a 1794 novel by Jane Austen. In the novel, Lady Susan herself calls attention to a form of ambition that she sees as inadvisable: ______',
  null,
  'Which quotation from Lady Susan most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 40s to 1:35.',
  '[
    {"label": "A", "body": "\"I was so much indulged in my infant years that I was never obliged to attend to anything, and consequently am without the accomplishments which are now necessary.\""},
    {"label": "B", "body": "\"Not that I am an advocate for the prevailing fashion of acquiring a perfect knowledge of all languages, arts, and sciences. It is throwing time away.\""},
    {"label": "C", "body": "\"If I am vain of anything, it is of my eloquence. Consideration and esteem as surely follow command of language as admiration waits on beauty, and here I have opportunity enough for the exercise of my talent, as the chief of my time is spent in conversation.\""},
    {"label": "D", "body": "\"I cannot bear reproaches: my spirits are not so high as to need being repressed. I must endeavour to seek amusement, and fortunately many of my friends are in town.\""}]'::jsonb,
  'B', 'Why B is correct: The claim needs an ambition that Lady Susan thinks is a bad idea. In choice B, the ambition is to have "a perfect knowledge of all languages, arts, and sciences," and she calls it "throwing time away."

Why the others are wrong
A: Here Lady Susan says that she never learned certain skills. She calls these skills "necessary," so she is not advising against them.
C: Here Lady Susan is proud of how well she speaks. She sees this as a strength, not as an unwise ambition.
D: Here Lady Susan says that she dislikes criticism and wants to have fun. She does not name an ambition that people should avoid.',
  'published', 'command_of_evidence');

-- Q163 · Properties of insulators
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q163', 'information_and_ideas',
  'Insulators inhibit the flow of heat and electricity. As electrical resistivity increases, thermal conductivity might be expected to decrease. For instance, compared to polyethylene, ______',
  null,
  'Which choice most effectively uses data from the table to complete the example?',
  'medium', 'OnePrep rates this medium: 88% of its users answer it correctly, in 54s on average; the middle half of correct answers take 35s to 1:20.',
  '[
    {"label": "A", "body": "teflon has higher electrical resistivity and lower thermal conductivity."},
    {"label": "B", "body": "hard rubber has lower electrical resistivity and lower thermal conductivity."},
    {"label": "C", "body": "silica aerogel has much higher electrical resistivity."},
    {"label": "D", "body": "silica aerogel has lower electrical resistivity and lower thermal conductivity."}]'::jsonb,
  'A', 'Why A is correct: The example must show resistivity going up while thermal conductivity goes down. Compared with polyethylene, teflon has a much higher resistivity (10 to the 24th power, not 10 to the 15th power) and a lower thermal conductivity (0.25, not 0.33 to 0.51).

Why the others are wrong
B: This matches the table, but both values are lower. The example needs one value to go up and the other to go down.
C: This does not match the table. Silica aerogel has a lower electrical resistivity than polyethylene.
D: This matches the table, but both values are lower, so it does not show the expected pattern.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q163.png');

-- Q164 · Monarchs and court masques
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q164', 'information_and_ideas',
  'Prominent in early seventeenth-century England, court masques were performances of an intensely hierarchical nature. Often the product of the joint efforts of a dramatist, a set designer, and a troupe of actors and musicians, such a spectacle would ultimately center on an aristocratic or royal patron. The staging of a court masque would emphasize this framework of authority—with a personage such as the presiding noble or king occupying a central seat and, thus, the best view of the action—though a patron''s prerogatives could be even more pronounced: literary scholar Thierry Demaubus has observed that it was possible for an English monarch to shape a court masque''s reputation both during and after a performance.',
  null,
  'Which fact about the performance of court masques, if true, best supports Demaubus''s observation?',
  'hard', 'OnePrep rates this hard: 79% of its users answer it correctly, in 1:21 on average; the middle half of correct answers take 47s to 2:00.',
  '[
    {"label": "A", "body": "England''s King James I was known to interrupt court masques that he found tedious, and both he and his successor Charles I mandated editorial changes to the scripts of court masques that they had watched."},
    {"label": "B", "body": "Traditionally, a court masque''s background scenery and the movements of its performers would be arranged to provide the most aesthetically pleasing view to the aristocratic or royal personage seated in a middle position directly in front of the stage."},
    {"label": "C", "body": "Court masques tended to result from collaborations comparable to those occurring in seventeenth-century English theater, though with more emphasis on song, dance, and costuming."},
    {"label": "D", "body": "King James I was not the first British monarch to view court masques but was the intended audience of several that comment at least implicitly on public morals and political power."}]'::jsonb,
  'A', 'Why A is correct: Demaubus says that a monarch could shape a masque''s reputation both during and after the performance. Choice A covers both times: James I interrupted masques while they were going on, and both kings ordered changes to the scripts after they had watched.

Why the others are wrong
B: This shows that the staging was planned for the king''s view. It does not show the king affecting a masque''s reputation.
C: This is about how masques were made and what they included. It does not mention the monarch.
D: This says that some masques were written for James I. It does not say that he did anything to affect their reputations.',
  'published', 'command_of_evidence');

-- Q165 · Stevenson on the art of writing
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q165', 'information_and_ideas',
  'Essays in the Art of Writing is a 1905 book by Robert Louis Stevenson. In the text, Stevenson argues that most readers prefer a superficial view of literature, since thinking critically about literary techniques can make reading less satisfying.',
  null,
  'Which quotation from Essays in the Art of Writing most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 74% of its users answer it correctly, in 35s on average; the middle half of correct answers take 23s to 1:02.',
  '[
    {"label": "A", "body": "\"There is nothing more disenchanting to man than to be shown the springs and mechanism of any art. All our arts and occupations lie wholly on the surface; it is on the surface that we perceive their beauty, fitness, and significance; and to pry below is to be appalled by their emptiness.\""},
    {"label": "B", "body": "\"Literature, although it stands apart by reason of the great destiny and general use of its medium in the affairs of men, is yet an art like other arts.\""},
    {"label": "C", "body": "\"The profession of letters has been lately debated in the public prints; and it has been debated, to put the matter mildly, from a point of view that was calculated to surprise high-minded men, and bring a general contempt on books and reading.\""},
    {"label": "D", "body": "\"There are two duties incumbent upon any man who enters on the business of writing: truth to the fact and a good spirit in the treatment. In every department of literature, though so low as hardly to deserve the name, truth to the fact is of importance to the education and comfort of mankind.\""}]'::jsonb,
  'A', 'Why A is correct: The claim says that looking closely at how literature works makes it less enjoyable. Choice A says this: seeing the "springs and mechanism" of an art is "disenchanting," and we find its beauty "on the surface."

Why the others are wrong
B: This says that literature is one of the arts. It does not say how readers feel when they study its techniques.
C: This is about a public debate over writing as a job. It is not about how readers prefer to see literature.
D: This is about what writers must do. It does not discuss readers or their enjoyment.',
  'published', 'command_of_evidence');

-- Q166 · Millay's "Ashes of Life"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q166', 'information_and_ideas',
  '"Ashes of Life" is a selection from Edna St. Vincent Millay''s 1917 collection Renascence and Other Poems. In "Ashes of Life" itself, a narrator who has been abandoned by a loved one finds that life has become disorienting despite moments of predictability:',
  null,
  'Which choice from "Ashes of Life" best illustrates this claim?',
  'hard', 'OnePrep rates this hard: 54% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 44s to 1:38.',
  '[
    {"label": "A", "body": "\"Love has gone and left me and the days are all alike; / Eat I must, and sleep I will,—and would that night were here!\""},
    {"label": "B", "body": "\"Love has gone and left me and I don''t know what to do; / This or that or what you will is all the same to me.\""},
    {"label": "C", "body": "\"But all the things that I begin I leave before I''m through,— / There''s little use in anything as far as I can see.\""},
    {"label": "D", "body": "\"And to-morrow and to-morrow and to-morrow and to-morrow / There''s this little street and this little house.\""}]'::jsonb,
  'B', 'Why B is correct: The claim has two parts: life is disorienting (confusing), and it is also predictable. Choice B has both. The narrator says "I don''t know what to do," but also that everything is "all the same to me."

Why the others are wrong
A: This is a tempting choice because it mentions lost love and shows that life is predictable: the days are "all alike." However, it does not show that the narrator feels confused.
C: This shows that the narrator gives up on things and sees little use in them. It does not show that life is predictable.
D: This shows only the predictable part: the same street and house every day. It does not show confusion.',
  'published', 'command_of_evidence');

-- Q167 · Strings, pitch, and material
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q167', 'information_and_ideas',
  'No keen observer of popular instruments would attest that a guitar (known for its more mellow sustained notes) and a banjo (known for its more twangy fleeting notes) would produce sound of precisely the same quality. This variation from instrument to instrument has led one music student to claim that changing the material of a string for a single instrument type leads to pronounced differences in sound, namely distinctions that are quantitatively based on the pitch for a single note rather than being qualitatively based on perceptions of a note''s mellow or twangy effects.',
  null,
  'Which choice best uses relevant and accurate information from the table to challenge the music student''s claim?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 1:53 on average; the middle half of correct answers take 1:18 to 2:31.',
  '[
    {"label": "A", "body": "For a guitar and a banjo, nylon strings that produce the notes of the same pitch will be roughly the same thickness, but a steel guitar string must be thicker than a nylon guitar string to achieve a comparable pitch."},
    {"label": "B", "body": "Despite being used for different instruments, a nylon high E banjo string and a nylon high E guitar string produce notes that, at slightly over 329 Hz, are nearly identical in pitch."},
    {"label": "C", "body": "Unlike a nylon high E guitar string, a steel high E guitar string can produce notes of a pitch significantly above 329 Hz."},
    {"label": "D", "body": "A steel high E guitar string has a thickness that is about one third the thickness of a nylon high E guitar string, but each string produces sound at nearly the same pitch."}]'::jsonb,
  'D', 'Why D is correct: The student says that, for one type of instrument, a different string material gives a clearly different pitch. Choice D compares steel and nylon strings on guitars. Their pitches are almost the same (329.65 and 329.63 Hz), so the change of material did not change the pitch much.

Why the others are wrong
A: This does not match the table. The steel guitar string is thinner (0.009 inches), not thicker, than the nylon guitar string (0.028 inches).
B: This matches the table, but it compares two instruments with the same string material. The claim is about one instrument with different materials.
C: This does not match the table. Both strings are only slightly above 329 Hz, and they differ by just 0.02 Hz.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q167.png');

-- Q168 · Cognitive overload in surgeons
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q168', 'information_and_ideas',
  'Heightened attention to detail enables high-stakes specialists such as surgeons to perform their jobs well, yet such keen observation must not be allowed to mutate into cognitive overload, an excessive level of mental activity that itself becomes a source of stress and distraction. Recently, surgeons themselves began participating in a cognitive overload assessment at Imperial College London. Using a headgear apparatus that records a surgeon''s mental activity, researcher Daniel Leff aims to better understand how cognitive overload arises; with such knowledge, Leff claims, new ways of decreasing a surgeon''s stress level and increasing a surgeon''s performance become plausible.',
  null,
  'Which finding, if true, would most effectively support Leff''s claim?',
  'hard', 'OnePrep rates this hard: 78% of its users answer it correctly, in 1:25 on average; the middle half of correct answers take 59s to 2:02.',
  '[
    {"label": "A", "body": "Cognitive overload is associated with the presence of too many stimuli in a single location, but Leff''s research indicates that the type of stimulus may be more important than the number of stimuli."},
    {"label": "B", "body": "Music is one stimulus that can typically be used to decrease cognitive overload, though some surgeons report that musical stimuli are as likely to become distracting as to mitigate stress."},
    {"label": "C", "body": "The apparatus used by Leff revealed how surgeons respond to multiple forms of stimuli, particularly visual and auditory stimuli, in the course of an individual surgery."},
    {"label": "D", "body": "Leff''s research indicates that some types of music, if played during surgery, increase a surgeon''s focus by decreasing activity in brain areas associated with cognitive overload."}]'::jsonb,
  'D', 'Why D is correct: Leff claims that understanding overload can lead to new ways to lower stress and improve performance. Choice D gives one such way: the research shows that some music calms the brain areas linked to overload and helps surgeons focus.

Why the others are wrong
A: This is about what may cause overload. It does not give a way to lower stress or improve performance.
B: This is a tempting choice because it says that music can reduce overload. However, it adds that music is just as likely to distract surgeons, so it does not clearly help.
C: This says that the headgear recorded how surgeons respond. It does not say that this led to less stress or better performance.',
  'published', 'command_of_evidence');

-- Q169 · Cycling in Bogota
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q169', 'information_and_ideas',
  'During the 2020 global pandemic, cycling proliferated as a form of leisure and exercise. Now, alerted to the logistical (reduced traffic) and environmental (reduced carbon emissions) benefits of widespread cycling for recreation and transportation, cities worldwide aspire to promote robust bicycling communities. Bogota, Colombia, offers an example of how new building projects contribute to such initiatives.',
  'Bogota, Colombia, offers an example of how new building projects contribute to such initiatives.',
  'Which finding, if true, would most directly support the underlined claim?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 22s on average; the middle half of correct answers take 12s to 44s.',
  '[
    {"label": "A", "body": "By some estimates, 9% or more of all individual trips within Bogota involve bicycling activity of some sort."},
    {"label": "B", "body": "Along with Bogota, the Colombian cities of Cali and Medellin are often cited as friendly to cyclists."},
    {"label": "C", "body": "The creation of new bicycle infrastructure rarely occurred during the 2020 pandemic."},
    {"label": "D", "body": "In the years after the 2020 pandemic, Bogota constructed approximately 53 miles of paths designated specifically for cyclists."}]'::jsonb,
  'D', 'Why D is correct: The claim is about new building projects in Bogota that help cycling. Choice D names one: about 53 miles of new paths built for cyclists.

Why the others are wrong
A: This shows that many people in Bogota cycle. It does not mention anything that was built.
B: This says that Bogota and two other cities are friendly to cyclists. It does not mention new building projects.
C: This says that new cycling projects were rare in 2020. It gives no example from Bogota.',
  'published', 'command_of_evidence');

-- Q170 · Luther Hamilton's satisfaction
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q170', 'information_and_ideas',
  '"A Council of State" is a 1900 story by Paul Laurence Dunbar. In the story, Luther Hamilton is a powerful political figure who takes satisfaction in removing obstacles to his plans, even when others suffer as a result of his actions:',
  null,
  'Which quotation from "A Council of State" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 89% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 48s to 1:39.',
  '[
    {"label": "A", "body": "\"Luther Hamilton was a great political power. He was neither representative in Congress, senator nor cabinet minister. When asked why he aspired to none of these places of honor and emolument he invariably shrugged his shoulders and smiled inscrutably. In fact, he found it both more pleasant and more profitable simply to boss his party.\""},
    {"label": "B", "body": "\"As he sat in his private office this particular morning there was a smile upon his face, and his little eyes looked out beneath the heavy grey eyebrows and the massive cheeks with gleams of pleasure. His whole appearance betokened the fact that he was feeling especially good. Even his mail lay neglected before him, and his eyes gazed straight at the wall.\""},
    {"label": "C", "body": "\"What wonder that he should smile and dream. Had he not just the day before utterly crushed a troublesome opponent? Had he not ruined the career of a young man who dared to oppose him, driven him out of public life and forced his business to the wall? If this were not food for self-congratulation pray what is?\""},
    {"label": "D", "body": "\"Mr. Hamilton turned to the desk and made out a check. He handed it to [his ally] Miss Kirkman, saying, ''Cash this, and pack that convention for the administration. I look to you and the people you may have behind you to check any rash resolutions they may attempt to pass. I want you to be there every day and take notes of the speeches made, and their character and tenor.''\""}]'::jsonb,
  'C', 'Why C is correct: The claim says that Hamilton is pleased to remove obstacles even when other people suffer. In choice C, he smiles because he has "utterly crushed" an opponent and "ruined the career of a young man" who opposed him.

Why the others are wrong
A: This shows that Hamilton is powerful and enjoys running his party. It does not show him removing an obstacle or hurting anyone.
B: This is a tempting choice because it shows that Hamilton is very pleased. However, it does not say why, so there is no link to the suffering of others.
D: This shows Hamilton making plans to control a meeting. It does not show satisfaction or anyone''s suffering.',
  'published', 'command_of_evidence');

-- Q171 · Radio in Indigenous languages
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q171', 'information_and_ideas',
  'Nonprofit organizations and donations from the general public currently sustain a range of radio stations featuring broadcasts in the languages specific to groups of Native Americans. Several of these programs are tailored to speakers fluent in an Indigenous language such as Lakota or Iñupiaq, though others can be accessible to people who speak multiple languages and might be learning individual new words. For instance, ______',
  null,
  'Which choice most effectively uses data from the table to complete the example?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 53s on average; the middle half of correct answers take 31s to 1:24.',
  '[
    {"label": "A", "body": "KTNN (660 AM) broadcasts programming under the moniker \"Voice of the Navajo Nation.\""},
    {"label": "B", "body": "KILI (90.1 FM) serves at least two Lakota reservations."},
    {"label": "C", "body": "KBRW (680 AM) airs Iñupiaq-language news broadcasts."},
    {"label": "D", "body": "KUYI (88.1 FM) broadcasts bilingual programming and a \"Hopi Word of the Day\" feature."}]'::jsonb,
  'D', 'Why D is correct: The example must show programs for people who speak more than one language and may be learning new words. KUYI fits both: it has bilingual programs and teaches a "Hopi Word of the Day."

Why the others are wrong
A: This gives only the station''s nickname. It does not show that the programs help people who are learning a language.
B: This tells where the station''s listeners live. It does not say who can understand the programs.
C: News in Iñupiaq is for people who already speak the language well. The example needs programs for people who may be learning.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q171.png');

-- Q172 · "Buy less" movements
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q172', 'information_and_ideas',
  'Recently, trends and movements encouraging consumers to limit their spending, whether for a few days or for more extended periods, have arisen. Such tendencies target the overconsumption of goods such as clothing, gadgets, and digital entertainment, often with the complementary goal of reducing frivolous spending. Nonetheless, critics of such initiatives assert that "buy less" movements, which in this view fail to create sustainable changes in consumer behavior, ultimately prove ineffective.',
  null,
  'Which quotation from a recent editorial would best support the assertion of the critics of "buy less" movements?',
  'easy', 'OnePrep rates this easy: 55% of its users answer it correctly, in 52s on average; the middle half of correct answers take 30s to 1:29.',
  '[
    {"label": "A", "body": "\"Initiatives that limit consumption can lead consumers to buy more conscientiously, making selective purchases that avoid cluttering homes and, most likely, landfills.\""},
    {"label": "B", "body": "\"Rather than creating better long-term shopping habits, movements to buy less simply inspire needless guilt among consumers.\""},
    {"label": "C", "body": "\"The task of reducing consumption is treated as a game-like challenge by some ''buy less'' initiatives; though appealing, game-like features can diminish the seriousness of today''s problems with overconsumption.\""},
    {"label": "D", "body": "\"Among advocates of buying less, the goal of leading consumers to more deeply appreciate their current possessions is inherently worthwhile.\""}]'::jsonb,
  'B', 'Why B is correct: The critics say that these movements fail because they do not create lasting change. Choice B says the same thing: the movements do not create "better long-term shopping habits" and only make people feel guilty.

Why the others are wrong
A: This says that the movements work, because they lead people to buy more carefully. The critics believe the opposite.
C: This is a tempting choice because it criticizes some of these movements. However, it says that they make a serious problem seem less serious, not that they fail to change people''s habits.
D: This gives a positive goal held by people who support buying less. It does not support the critics.',
  'published', 'command_of_evidence');

-- Q173 · Microorganism growth and temperature
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q173', 'information_and_ideas',
  'Microorganisms reach their optimal growth rates at different temperatures, and these differences provide some basis for microorganism classifications. Thermophiles grow fastest at relatively high temperatures, mesophiles at medium temperatures (including room temperature, roughly 22 degrees Celsius), and psychrophiles at relatively low temperatures. One instance of a bacterial group reaching its fastest growth rate could involve ______',
  null,
  'Which choice most effectively uses information from the graph to complete the statement?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 55s on average; the middle half of correct answers take 34s to 1:22.',
  '[
    {"label": "A", "body": "a psychrophile at 15 degrees Celsius."},
    {"label": "B", "body": "a mesophile at 15 degrees Celsius."},
    {"label": "C", "body": "a mesophile at 25 degrees Celsius."},
    {"label": "D", "body": "either a mesophile or a thermophile at 30 degrees Celsius."}]'::jsonb,
  'C', 'Why C is correct: On the graph, a growth rate of 1 is the highest growth. The line for mesophiles reaches 1 at 25 degrees Celsius.

Why the others are wrong
A: This is a tempting choice because 15 degrees is the best temperature shown for psychrophiles. However, their growth rate there is about 0.8, which is below the highest rate of 1.
B: At 15 degrees Celsius, mesophiles have a growth rate of only about 0.2.
D: At 30 degrees Celsius, both groups are well below 1. The rate is about 0.35 for mesophiles and about 0.4 for thermophiles.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q173.png');

-- Q174 · Coleridge's lime-tree bower
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q174', 'information_and_ideas',
  'Samuel Taylor Coleridge''s 1797 poem "This Lime-Tree Bower My Prison" revolves around a narrator who has been separated from a group of friends. Nonetheless, this narrator feels a fulfilling emotional bond with these distant companions:',
  null,
  'Which quotation from "This Lime-Tree Bower My Prison" most effectively illustrates this claim?',
  'medium', 'OnePrep rates this medium: 27% of its users answer it correctly, in 59s on average; the middle half of correct answers take 36s to 1:30.',
  '[
    {"label": "A", "body": "\"I have lost / Beauties and feelings, such as would have been / Most sweet to my remembrance.\""},
    {"label": "B", "body": "\"They, meanwhile, / Friends, whom I never more may meet again, / On springy heath, along the hill-top edge, / Wander in gladness.\""},
    {"label": "C", "body": "\"A delight / Comes sudden on my heart, and I am glad / As I myself were there!\""},
    {"label": "D", "body": "\"Henceforth I shall know / That Nature ne''er deserts the wise and pure.\""}]'::jsonb,
  'C', 'Why C is correct: The claim says that the narrator feels happily connected to his friends even though they are far away. In choice C, he feels sudden delight and is as glad as if he "were there" with them.

Why the others are wrong
A: This shows what the narrator feels he has lost by staying behind. It does not show a happy connection with his friends.
B: This is a tempting choice because it describes the friends and their gladness. However, the gladness is theirs, and the narrator worries that he may never see them again.
D: This is about nature being present for good people. It does not mention the friends.',
  'published', 'command_of_evidence');

-- Q175 · Space and visitors in Roman buildings
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q175', 'information_and_ideas',
  'The Roman Empire witnessed the creation of a series of massive public works projects, with several of the resulting structures serving different purposes—from hosting public spectacles (the Colosseum) to offering opportunities for leisure and socializing (the Forum of Trajan, the Baths of Caracalla). Varying purposes of this sort appear to explain some of the differences in occupancy—or the number of visitors per square meter of space—since ______',
  null,
  'Which choice most effectively uses accurate information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 35s to 1:36.',
  '[
    {"label": "A", "body": "at least 1,000 people could visit the Colosseum, the Forum of Trajan, or the Baths of Caracalla at any one time."},
    {"label": "B", "body": "the Colosseum could host many more visitors than the Baths of Caracalla could, despite covering less than half the area of the latter site."},
    {"label": "C", "body": "the Baths of Caracalla were constructed more than a century after the Colosseum was completed but could host 1,500 visitors at most."},
    {"label": "D", "body": "the Forum of Trajan had a maximum capacity of 9,000 visitors, and the Colosseum had a maximum capacity of 80,000 visitors."}]'::jsonb,
  'B', 'Why B is correct: Occupancy means the number of visitors per square meter, so the answer must use both visitors and area. Choice B does. The Colosseum held at least 50,000 visitors in 24,000 square meters, but the baths held 1,500 in 110,000 square meters.

Why the others are wrong
A: This gives a number that all three places could reach. It shows no difference between them and does not mention area.
C: This gives the building dates and the number of visitors. Dates do not help to explain visitors per square meter.
D: This is a tempting choice because it compares two capacities correctly. However, it leaves out the area, so it does not show visitors per square meter.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q175.png');

-- Q176 · When bird tails became short
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q176', 'information_and_ideas',
  'Zoologists concur that birds evolved their present feathered tails of large feathers from long, bony tails covered with relatively small feathers. When this change occurred has been the less settled issue, though new information offers a convincing timeline. In 2025, a research team publicized the discovery of Baminornis zhenghensis, a prehistoric bird species with a very short bony tail that most likely supported relatively long feathers. On the basis of this fossil finding, team lead Min Wang concluded that the evolution of a shortened tail structure could have occurred 20 million years earlier than was once assumed.',
  null,
  'Which finding, if true, would best support Min Wang''s conclusion?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 42s to 1:46.',
  '[
    {"label": "A", "body": "It is plausible that the entire body of B. zhenghensis was covered in feathers."},
    {"label": "B", "body": "While B. zhenghensis lived 149 million years ago, most estimates issued before 2025 trace the emergence of short bird tails with long feathers to roughly 129 million years ago."},
    {"label": "C", "body": "At the time when B. zhenghensis was alive, some prehistoric birds and related species still exhibited long bony tails with large numbers of small feathers."},
    {"label": "D", "body": "Previous studies of the evolution of feathers in prehistoric birds have focused largely on the development of wing feathers, with tail feathers mostly of interest as helping birds to maneuver in flight."}]'::jsonb,
  'B', 'Why B is correct: Wang says that short tails appeared 20 million years earlier than people thought. Choice B gives the two dates: this short-tailed bird lived 149 million years ago, and older estimates put short tails at about 129 million years ago. The difference is 20 million years.

Why the others are wrong
A: This is about feathers on the whole body. It does not say when short tails appeared.
C: This says that some birds still had long tails at that time. It does not show that short tails appeared earlier than people thought.
D: This tells what earlier studies looked at. It gives no dates for the change in tails.',
  'published', 'command_of_evidence');

-- Q177 · A serious schoolmaster
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q177', 'information_and_ideas',
  '"The Schoolmaster''s Progress" is an 1844 short story by Caroline M. S. Kirkland. In the story, Kirkland''s narrator describes how a schoolmaster named William Horner, upon taking up a teaching post in a countryside village, was determined to convey an air of seriousness:',
  null,
  'Which quotation from "The Schoolmaster''s Progress" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 39s to 1:48.',
  '[
    {"label": "A", "body": "\"Master Horner knew well what belonged to the pedagogical character, and that facial solemnity stood high on the list of indispensable qualifications. He had made up his mind before he left his father''s house how he would look during the term. He had not planned any smiles.\""},
    {"label": "B", "body": "\"The boys—and girls too—were glad when working time came round again, and the master went home to help his father on the farm. But with the autumn came Master Horner again, dropping among us as quietly as the faded leaves, and awakening at least as much serious reflection.\""},
    {"label": "C", "body": "\"Our law prescribes examinations, but forgets to provide for the competency of the examiners; so that few better farces offer than the course of question and answer on these occasions. We know not precisely what were Master Horner''s trials.\""},
    {"label": "D", "body": "\"Poor Master Horner''s distress may hardly be imagined. Disappointed, bewildered, cut to the quick, yet as much in love as ever, he could only in bitter silence turn over in his thoughts the issue of his cherished dream.\""}]'::jsonb,
  'A', 'Why A is correct: The claim says that Horner was determined to look serious. In choice A, he believes that a teacher needs "facial solemnity" (a serious face), and he decides before he arrives that he will not smile.

Why the others are wrong
B: This is a tempting choice because it includes the word "serious." However, it describes how his return affected other people, not his own plan to look serious.
C: This criticizes the tests that teachers had to take. It does not describe how Horner wanted to appear.
D: This shows Horner''s sadness over love. It is not about how he planned to act as a teacher.',
  'published', 'command_of_evidence');

-- Q178 · Sea urchin population trends
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q178', 'information_and_ideas',
  'While some sea urchin species have recently experienced significant growth, other species of these marine invertebrates have witnessed drastic population declines. Surveying population trends for 2025, one ecologist observes that sea urchin species inhabiting the same areas recently exhibited contrasting population trends.',
  null,
  'Which choice most effectively uses data from the table to support the ecologist''s observation?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 28s on average; the middle half of correct answers take 15s to 55s.',
  '[
    {"label": "A", "body": "Along the Pacific Coast, S. purpuratus experienced robust numbers, but S. franciscanus experienced declining numbers."},
    {"label": "B", "body": "S. purpuratus and S. droebachiensis both experienced recent population growth."},
    {"label": "C", "body": "T. ventricosus populations in the tropical Western Atlantic have recently declined."},
    {"label": "D", "body": "S. droebachiensis and T. ventricosus can be found in different regions, and only T. ventricosus experienced a population decline."}]'::jsonb,
  'A', 'Why A is correct: The observation needs two species in the same area with opposite trends. S. purpuratus and S. franciscanus both live along the Pacific Coast of North America. The first is hyper-abundant, and the second is declining.

Why the others are wrong
B: These two species live in different regions, and this choice describes the same trend for both. The observation needs one region and opposite trends.
C: This is about only one species, so it cannot show a contrast.
D: This is a tempting choice because it shows opposite trends. However, the two species live in different regions, and the ecologist is talking about species in the same area.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q178.png');

-- Q179 · Ma Parker and the young gentleman
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q179', 'information_and_ideas',
  '"Life of Ma Parker" is a 1922 short story by Katherine Mansfield. In the story, Ma Parker is responsible for cleaning the apartment of a young intellectual, whose habits Ma Parker finds unfortunate:',
  null,
  'Which quotation from "Life of Ma Parker" most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 23s on average; the middle half of correct answers take 12s to 44s.',
  '[
    {"label": "A", "body": "\"Even the floor was littered with toast crusts, envelopes, cigarette ends. But Ma Parker bore him no grudge. She pitied the poor young gentleman for having no one to look after him.\""},
    {"label": "B", "body": "\"While the water was heating, Ma Parker began sweeping the floor. ''Yes,'' she thought, as the broom knocked, ''what with one thing and another I''ve had my share. I''ve had a hard life.''\""},
    {"label": "C", "body": "\"Even the neighbours said that of her. Many a time, hobbling home with her fish bag she heard them, waiting at the corner, or leaning over the area railings, say among themselves, ''She''s had a hard life, has Ma Parker.''\""},
    {"label": "D", "body": "\"Oh, wasn''t there anywhere where [Ma Parker] could hide and keep herself to herself and stay as long as she liked, not disturbing anybody, and nobody worrying her?\""}]'::jsonb,
  'A', 'Why A is correct: The claim is about the young man''s habits and how Ma Parker feels about them. Choice A shows both: he leaves crusts, envelopes, and cigarette ends on the floor, and she pities him for having no one to look after him.

Why the others are wrong
B: This is about Ma Parker''s own hard life. It says nothing about the young man''s habits.
C: This tells what the neighbors say about Ma Parker. The young man is not mentioned.
D: This shows that Ma Parker wants a place to be alone. It is about her own sadness, not about how the young man lives.',
  'published', 'command_of_evidence');

-- Q180 · Metals for proof casting
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q180', 'information_and_ideas',
  'A variety of industrial processes employ metals with low melting points. One such process is proof casting, which involves pouring a molten metal into a mold and then removing the metal once it solidifies. Ideal metals for proof casting have low densities (since low-density metals contract as they cool and can thus be removed from molds easily) and will not melt at high ambient temperatures (27 to 37 degrees Celsius). Thus, appropriate metals for proof casting include ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 52% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 45s to 1:51.',
  '[
    {"label": "A", "body": "gallium and indium, although gallium''s lower density could make gallium the superior choice."},
    {"label": "B", "body": "gallium and tin, although tin''s higher melting point could make tin the superior choice."},
    {"label": "C", "body": "indium and tin, although indium''s higher density could make indium the superior choice."},
    {"label": "D", "body": "tin and lead, although tin''s lower density could make tin the superior choice."}]'::jsonb,
  'D', 'Why D is correct: A good metal must stay solid at 27 to 37 degrees Celsius, and a lower density is better. Tin (231.9 degrees) and lead (327.5 degrees) both melt far above that range. Tin''s density (7.3) is lower than lead''s (11.3), so tin could be the better choice.

Why the others are wrong
A: Gallium melts at 29.8 degrees Celsius, which is inside the 27-to-37-degree range. It could melt on a hot day, so it is not suitable.
B: Tin is suitable, but gallium is not, because it melts at only 29.8 degrees Celsius.
C: The passage says that low density is ideal, so a higher density would not make a metal the better choice. The table also does not show indium as denser than tin; both are 7.3.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q180.png');

-- Q181 · Ana Mendieta's Silueta series
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q181', 'information_and_ideas',
  'Cuban-American artist Ana Mendieta composed some of her most prominent works in series, though her art cannot be easily situated within traditional galleries. Dating from the mid-1970s, her Silueta (Silhouette) project situated outlines of a female body in natural outdoor settings. Her Rupestrian Sculptures from the early 1980s were also situated outdoors. Without rejecting possible parallels between the Silueta and Rupestrian projects, a student in an art history course claims that the Silueta outlines represent a more autobiographical or personal approach to Mendieta''s art.',
  null,
  'Which quotation from a scholar who specializes in contemporary art would most directly support the student''s claim?',
  'hard', 'OnePrep rates this hard: 61% of its users answer it correctly, in 1:37 on average; the middle half of correct answers take 1:05 to 2:17.',
  '[
    {"label": "A", "body": "\"Sculpture, without losing its raw impact or its reliance on context, is recrafted as intentionally transitory in several of Mendieta''s works, with the Rupestrian figures as the most emphatic expression of her tendencies.\""},
    {"label": "B", "body": "\"Mendieta''s insistence on a form of art that is intentionally short-lived and situational extends from the Silueta to the Rupestrian series: each is meant to be impactful, and neither is meant to last.\""},
    {"label": "C", "body": "\"The Rupestrian series is indeed fleeting and figural, but (oddly, for the artist who projected her own outline into the Silueta series) it mostly eschews signs of Mendieta''s own presence.\""},
    {"label": "D", "body": "\"The human form at its most schematic is at the core of the Silueta constructs, an anticipation of the context-dependent and sometimes cryptic ''sculptures'' of the years ahead.\""}]'::jsonb,
  'C', 'Why C is correct: The student says that the Silueta series is more personal than the Rupestrian series. Choice C makes this same comparison: Mendieta used her own outline in the Silueta series, but the Rupestrian series mostly leaves out signs of her.

Why the others are wrong
A: This says that the Rupestrian figures best show her interest in short-lived art. It does not say which series is more personal.
B: This describes something that the two series share: neither is meant to last. The student''s claim is about a difference between them.
D: This says that the Silueta works use a simple human form and look ahead to later works. It does not say that the form is Mendieta''s own.',
  'published', 'command_of_evidence');

-- Q182 · Asia's largest cities
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q182', 'information_and_ideas',
  'Asian cities with populations of roughly 30 million or higher have been experiencing population growth in the recent past. However, population increases are not expected for all cities: for example, ______',
  null,
  'Which choice effectively uses relevant information from the table to complete the example?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 30s on average; the middle half of correct answers take 17s to 49s.',
  '[
    {"label": "A", "body": "Jakarta has a population of over 40 million people."},
    {"label": "B", "body": "Shanghai and Tokyo are both expected to have decreasing population densities."},
    {"label": "C", "body": "New Delhi''s population is smaller than Dhaka''s population."},
    {"label": "D", "body": "Tokyo is projected to have an annual population decrease of 0.2 percent."}]'::jsonb,
  'D', 'Why D is correct: The example must name a city whose population is not expected to grow. Tokyo is the only city in the table with a negative projected growth rate, -0.2 percent a year.

Why the others are wrong
A: This matches the table (41.9 million), but it gives Jakarta''s current size. Jakarta is projected to grow by 2.1 percent a year.
B: Shanghai''s population is projected to grow by 1.2 percent a year. The table also gives no projections for density.
C: This matches the table (30.2 million and 36.6 million), but it compares current sizes. Both cities are projected to grow.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q182.png');

-- Q183 · Zola's Rougon-Macquart novels
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q183', 'information_and_ideas',
  'French novelist Émile Zola composed a cycle of 20 novels between 1871 and 1893. These books were meant to trace the fates of two families, the Rougons and the Macquarts, while providing a comprehensive account of French society in Zola''s era. In a paper for a literature course, a student claims that the Rougon-Macquart novels vary in quality and links such variation to differences in subject matter.',
  null,
  'Which quotation from a work by a literary critic would most directly support the student''s claim?',
  'hard', 'OnePrep rates this hard: 33% of its users answer it correctly, in 1:36 on average; the middle half of correct answers take 1:02 to 2:21.',
  '[
    {"label": "A", "body": "\"The force of Zola''s imagination proves so irresistible that a troubled industrial town, a secluded rural village, and a fashionable shopping district all spring to life under his pen.\""},
    {"label": "B", "body": "\"It is only when he turns his gaze from the halls of power and towards Paris''s most deprived neighborhoods that Zola, somewhat ironically, commands the full richness of his language and acumen.\""},
    {"label": "C", "body": "\"The earliest of the novels in the Rougon-Macquart cycle possess a refreshing rawness of expression, yet, by the final few, Zola''s methods and diction reach a regrettable rigidity.\""},
    {"label": "D", "body": "\"Together, Zola''s novels constitute a modern epic of immense though not unprecedented energy, an experiment in social observation that builds, sometimes unsteadily, upon the novelistic projects of the previous generation.\""}]'::jsonb,
  'B', 'Why B is correct: The claim has two parts: the quality of the novels varies, and the subject matter is the reason. Choice B has both. Zola writes at his best only when his subject is the poorest parts of Paris, not the world of the powerful.

Why the others are wrong
A: This names three different subjects but says that Zola does all of them well. It shows no difference in quality.
C: This is a tempting choice because it does describe a change in quality. However, it links the change to time (early novels and late novels), not to subject matter.
D: This judges the novels as a group and compares them with earlier writers'' work. It does not link quality to subject matter.',
  'published', 'command_of_evidence');

-- Q184 · Nubia and Egyptian culture
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q184', 'information_and_ideas',
  'Nubia (also known as Kush) was a civilization located in parts of what are now the nations of Egypt and Sudan. From roughly the ninth century B.C.E. until the first few centuries C.E., Nubian culture experienced waves of "Egyptianization" that involved the absorption of political and cultural influences from Egypt''s dynastic empire to the north. Some scholars have linked more pronounced "Egyptianization" to periods when Nubia, as a military and commercial power, was significantly weaker than the Egyptian empire.',
  null,
  'Which finding, if true, would most directly challenge the scholars'' claim about "Egyptianization" in Nubia?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 50s on average; the middle half of correct answers take 27s to 1:26.',
  '[
    {"label": "A", "body": "Around 800 B.C.E., a powerful Nubian army began pushing north into Egypt, as Nubia dominated new areas while progressively absorbing Egyptian customs."},
    {"label": "B", "body": "Nubia''s \"Egyptianization\" was complicated by Assyrian conquests of Nubia, which led Nubia to absorb a mixture of Egyptian and Assyrian religious and cultural conventions."},
    {"label": "C", "body": "From roughly 500 to 100 B.C.E., with relatively few Egyptian invasions of its territory, Nubia reversed its previous trend towards Egyptianization."},
    {"label": "D", "body": "Nubia''s writing system, with its distinct letter-like characters, does not clearly resemble the picture-based hieroglyphic writing favored by Egyptians."}]'::jsonb,
  'A', 'Why A is correct: The scholars say that Nubia took in more Egyptian culture when it was weaker than Egypt. Choice A describes the opposite: Nubia was strong enough to push into Egypt, and it was absorbing more Egyptian customs at that same time.

Why the others are wrong
B: This adds a second influence, Assyria. It does not show that Nubia took in Egyptian culture while it was stronger than Egypt.
C: This fits the scholars'' claim. When Egypt put less pressure on Nubia, Nubia became less Egyptian.
D: This is one way in which the two cultures were different. It says nothing about how strong Nubia was at the time.',
  'published', 'command_of_evidence');

-- Q185 · Wilcox on love's disappearance
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q185', 'information_and_ideas',
  '"Songs from the Turret" is an 1897 poem cycle by Ella Wheeler Wilcox. In the text, one of Wilcox''s narrators claims that the disappearance of love is a cause of considerable sorrow:',
  null,
  'Which quotation from "Songs from the Turret" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 52s on average; the middle half of correct answers take 30s to 1:29.',
  '[
    {"label": "A", "body": "\"Some day, some beauteous day, / Joy will come back again. / Sorrow must fly away.\""},
    {"label": "B", "body": "\"No splendor rests on any mountain height, / No scene spreads fair, and beauteous, to the sight.\""},
    {"label": "C", "body": "\"Love lends to life its grandeur and its might, / Love goes, and leaves behind it gloom and blight.\""},
    {"label": "D", "body": "\"Love is the source of all supreme delight, / Love is the bitter fountain of despair.\""}]'::jsonb,
  'C', 'Why C is correct: The claim says that losing love causes great sorrow. Choice C shows the cause and the effect together: "Love goes," and what it leaves behind is "gloom and blight."

Why the others are wrong
A: This looks forward to joy coming back. It does not mention love or its loss.
B: This describes a view that has lost its beauty. It does not say that the loss of love is the cause.
D: This is a tempting choice because it links love with despair. However, it says that love itself brings both delight and despair, not that despair comes when love disappears.',
  'published', 'command_of_evidence');

-- Q186 · Betham's "Human Pleasure or Pain"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q186', 'information_and_ideas',
  '"Human Pleasure or Pain" is a 1797 poem by Matilda Betham. In the poem, Betham''s narrator surveys a landscape and anticipates that troubling conditions will improve: ______',
  null,
  'Which quotation from "Human Pleasure or Pain" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 80% of its users answer it correctly, in 51s on average; the middle half of correct answers take 32s to 1:17.',
  '[
    {"label": "A", "body": "\"Loud beats the rain! The hollow groan / Of rushing winds I hear, / That with a deep and sullen moan, / Pass slowly by the ear.\""},
    {"label": "B", "body": "\"There will, at some far-distant spot, / A streak of light appear, / Or, when the sullen vapours break, / The ether will be clear.\""},
    {"label": "C", "body": "\"If the sun illumes the east, / And sheds his gladsome ray, / Some boding mist, or passing cloud / Will threat the rising day.\""},
    {"label": "D", "body": "\"The heart rejoicing in the view, / And dancing with delight, / Oft feels the touch of palsied fear, / And sinks at thought of night.\""}]'::jsonb,
  'B', 'Why B is correct: The claim says that bad conditions are expected to get better. In choice B, the narrator predicts that "a streak of light" will appear and that the sky will be "clear" once the "sullen vapours break."

Why the others are wrong
A: This describes the storm as it is now. It gives no sign that the weather will improve.
C: This shows the opposite change: the day starts sunny, and then mist or cloud threatens it.
D: This also moves from good to bad: a happy heart becomes afraid when it thinks of night.',
  'published', 'command_of_evidence');

-- Q187 · Lockwood on Heathcliff
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q187', 'information_and_ideas',
  'Wuthering Heights is an 1847 novel by Emily Brontë. In the novel, a narrator named Lockwood encounters Heathcliff, a wealthy and mysterious man, and is confident that he understands aspects of his new acquaintance''s personality:',
  null,
  'Which quotation from Wuthering Heights most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 85% of its users answer it correctly, in 54s on average; the middle half of correct answers take 33s to 1:23.',
  '[
    {"label": "A", "body": "\"Wuthering Heights is the name of Mr. Heathcliff''s dwelling. ''Wuthering'' being a significant provincial adjective, descriptive of the atmospheric tumult to which its station is exposed in stormy weather.\""},
    {"label": "B", "body": "\"Possibly, some people might suspect [Heathcliff] of a degree of under-bred pride; I have a sympathetic chord within that tells me it is nothing of the sort: I know, by instinct, his reserve springs from an aversion to showy displays of feeling.\""},
    {"label": "C", "body": "\"I''m running on too fast: I bestow my own attributes over-liberally on him. Mr. Heathcliff may have entirely dissimilar reasons for keeping his hand out of the way when he meets a would-be acquaintance, to those which actuate me.\""},
    {"label": "D", "body": "\"My landlord [Heathcliff] halloed for me to stop ere I reached the bottom of the garden, and offered to accompany me across the moor. It was well he did, for the whole hill-back was one billowy, white ocean.\""}]'::jsonb,
  'B', 'Why B is correct: The claim says that Lockwood is sure he understands Heathcliff''s personality. In choice B, he says "I know, by instinct" and explains why Heathcliff is so reserved.

Why the others are wrong
A: This explains the name of Heathcliff''s house. It says nothing about his personality.
C: This shows the opposite of confidence. Lockwood admits that he may be wrong and that Heathcliff may have quite different reasons.
D: This describes something that Heathcliff did and the snow on the moor. Lockwood does not claim to understand Heathcliff''s character.',
  'published', 'command_of_evidence');

-- Q188 · Polixenes in The Winter's Tale
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q188', 'information_and_ideas',
  'The Winter''s Tale is a circa 1611 play by William Shakespeare. In the play, Polixenes, the king of Bohemia, finds that he is confronted with doubt, as is evident when ______',
  null,
  'Which quotation from The Winter''s Tale most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 77% of its users answer it correctly, in 52s on average; the middle half of correct answers take 32s to 1:19.',
  '[
    {"label": "A", "body": "he muses to another character that \"I am question''d by my fears, of what may chance / Or breed upon our absence.\""},
    {"label": "B", "body": "he urges another character to \"Press me not, beseech you, so, / There is no tongue that moves, none, none i'' th'' world.\""},
    {"label": "C", "body": "another character questions him and he asserts that \"we knew not / The doctrine of ill-doing, nor dream''d / That any did.\""},
    {"label": "D", "body": "his observations turn to another character, leading him to tell this companion that \"Your chang''d complexions are to me a mirror / Which shows me mine chang''d too.\""}]'::jsonb,
  'A', 'Why A is correct: Doubt means being unsure or worried about what is true or what will happen. In choice A, Polixenes says that his "fears" question him about what may happen while he is away from home.

Why the others are wrong
B: Here he firmly asks someone to stop pressing him. He sounds certain, not doubtful.
C: Here he remembers a time of innocence, when he and a friend knew nothing about doing wrong. He states this as a fact and shows no doubt.
D: Here he notices that another person''s face has changed and that his own has changed too. He is describing what he sees, not saying that he is unsure.',
  'published', 'command_of_evidence');

-- Q189 · The manorial system
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q189', 'information_and_ideas',
  'During the Middle Ages, economic life in Europe centered on the so-called manorial system. Farming, trade, and regional culture centered on a central manor estate, with members of the aristocracy holding considerable political authority. However, most people who lived under the manorial system ______',
  null,
  'Which choice most effectively completes the statement with relevant information from the table?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 42s on average; the middle half of correct answers take 24s to 1:11.',
  '[
    {"label": "A", "body": "were classified as serfs."},
    {"label": "B", "body": "enjoyed judicial authority due to their status as free tenants."},
    {"label": "C", "body": "could be categorized as free tenants."},
    {"label": "D", "body": "paid rent in cash but did not enjoy aristocratic privileges."}]'::jsonb,
  'A', 'Why A is correct: The blank must be true of most people. The table shows that serfs made up 60-70% of the population, which is more than half.

Why the others are wrong
B: The table gives judicial authority to the aristocracy, not to free tenants. Free tenants were also only 10-15% of the population.
C: Free tenants were only 10-15% of the population, so this was not true of most people.
D: This describes free tenants, who paid rent in cash. They were only 10-15% of the population.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q189.png');

-- Q190 · Marigolds, basil, and parsley
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q190', 'information_and_ideas',
  'A botanist wanted to evaluate whether cultivating a combination of basil plants (which mainly deter plant-eating pests) and parsley plants (which mainly attract pollinators) could yield the same results as cultivating only marigolds, which both attract pollinators and repel pests. Such a combination indeed proved to be viable, since the botanist discovered that ______',
  null,
  'Which choice most effectively uses information from the graph to complete the statement?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 59s on average; the middle half of correct answers take 35s to 1:39.',
  '[
    {"label": "A", "body": "a relatively large number of parsley plants would be likely to attract pests, but a relatively large number of basil plants would repel both pests and pollinators."},
    {"label": "B", "body": "growing 10 basil plants and 20 parsley plants attracted nearly as many pollinator insects as growing marigolds only."},
    {"label": "C", "body": "growing 15 basil plants and 15 parsley plants resulted in nearly the same number of visits, for both pests and pollinators, as growing marigolds alone."},
    {"label": "D", "body": "growing 15 or more parsley plants in a combination of basil plants and parsley plants would attract nearly 300 pollinators."}]'::jsonb,
  'C', 'Why C is correct: The combination must give the same results as marigolds for both pests and pollinators. With 15 basil and 15 parsley plants, there were about 60 pests and 275 pollinators. For marigolds, there were just under 60 pests and about 290 pollinators, so the results are very close.

Why the others are wrong
A: This describes the two uneven mixes. It does not show that any mix works as well as marigolds.
B: This mix brought about 220 pollinators, well below the marigolds'' 290 or so. It also brought more than twice as many pests, about 125.
D: This is not true of every such mix: with 20 parsley plants, there were only about 220 pollinators. It also leaves out pests.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q190.png');

-- Q191 · Doubt in "Crossing Brooklyn Ferry"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q191', 'information_and_ideas',
  '"Crossing Brooklyn Ferry" is a poem by Walt Whitman. In this text, Whitman occasionally deviates from a celebratory tone to express personal doubts.',
  null,
  'Which choice from "Crossing Brooklyn Ferry" best illustrates this claim?',
  'hard', 'OnePrep rates this hard: 84% of its users answer it correctly, in 47s on average; the middle half of correct answers take 31s to 1:12.',
  '[
    {"label": "A", "body": "\"It avails not, time nor place—distance avails not, / I am with you, you men and women of a generation, or ever so many generations hence.\""},
    {"label": "B", "body": "\"These and all else were to me the same as they are to you, / I loved well those cities, loved well the stately and rapid river.\""},
    {"label": "C", "body": "\"The best I had done seem''d to me blank and suspicious, / My great thoughts as I supposed them, were they not in reality meagre?\""},
    {"label": "D", "body": "\"Sound out, voices of young men! loudly and musically call me by my nighest name! / Live, old life! play the part that looks back on the actor or actress!\""}]'::jsonb,
  'C', 'Why C is correct: The claim is about personal doubts. In choice C, the speaker questions his own work and ideas: his best seemed "blank and suspicious," and he asks whether his "great thoughts" were really "meagre."

Why the others are wrong
A: This is confident. The speaker says that time and distance cannot separate him from his readers.
B: This expresses love for the cities and the river. It is warm and shows no doubt.
D: This is an excited call for the young men to shout and for life to go on. The tone is celebratory.',
  'published', 'command_of_evidence');

-- Q192 · Shelley's "The Cloud"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q192', 'information_and_ideas',
  'Percy Bysshe Shelley''s early 1800s poem "The Cloud" is narrated from the perspective of a cloud itself. As presented in the poem, this cloud is a beneficial force closely connected to other aspects of nature:',
  null,
  'Which quotation from "The Cloud" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 89% of its users answer it correctly, in 45s on average; the middle half of correct answers take 29s to 1:07.',
  '[
    {"label": "A", "body": "\"I bring fresh showers for the thirsting flowers, / From the seas and the streams; / I bear light shade for the leaves when laid / In their noonday dreams.\""},
    {"label": "B", "body": "\"I wield the flail of the lashing hail, / And whiten the green plains under, / And then again I dissolve it in rain, / And laugh as I pass in thunder.\""},
    {"label": "C", "body": "\"I sift the snow on the mountains below, / And their great pines groan aghast; / And all the night ''tis my pillow white, / While I sleep in the arms of the blast.\""},
    {"label": "D", "body": "\"That orbèd maiden with white fire laden, / Whom mortals call the Moon, / Glides glimmering o''er my fleece-like floor, / By the midnight breezes strewn.\""}]'::jsonb,
  'A', 'Why A is correct: The claim has two parts: the cloud helps, and it is connected to the rest of nature. In choice A, it brings rain to thirsty flowers and shade to leaves, and the water comes from "the seas and the streams."

Why the others are wrong
B: This connects the cloud to nature, but it shows the cloud beating the plains with hail and laughing. That is forceful, not helpful.
C: Here the cloud drops snow, and the pine trees "groan aghast." This does not show the cloud doing good.
D: This describes the moon passing over the cloud. The cloud does nothing to help anything.',
  'published', 'command_of_evidence');

-- Q193 · Doctor Reefy in "Paper Pills"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q193', 'information_and_ideas',
  '"Paper Pills" is a 1919 short story by Sherwood Anderson. In the story, Anderson depicts Dr. Reefy, a man whose complexities are overlooked by the other residents of the small town of Winesburg:',
  null,
  'Which quotation from "Paper Pills" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 41s to 1:42.',
  '[
    {"label": "A", "body": "\"He smoked a cob pipe and after his wife''s death sat all day in his empty office close by a window that was covered with cobwebs. He never opened the window. Once on a hot day in August he tried but found it stuck fast and after that he forgot all about it.\""},
    {"label": "B", "body": "\"Winesburg had forgotten the old man, but in Doctor Reefy there were the seeds of something very fine. Alone in his musty office in the Heffner Block above the Paris Dry Goods Company''s store, he worked ceaselessly, building up something that he himself destroyed.\""},
    {"label": "C", "body": "\"The story of Doctor Reefy and his courtship of the tall dark girl who became his wife and left her money to him is a very curious story. It is delicious, like the twisted little apples that grow in the orchards of Winesburg.\""},
    {"label": "D", "body": "\"One by one the mind of Doctor Reefy had made the thoughts. Out of many of them he formed a truth that arose gigantic in his mind. The truth clouded the world.\""}]'::jsonb,
  'B', 'Why B is correct: The claim has two parts: Dr. Reefy is complex, and the town does not notice. Choice B has both: "Winesburg had forgotten the old man," but he had "the seeds of something very fine" and kept building up and destroying his work.

Why the others are wrong
A: This shows Dr. Reefy sitting alone in his office. It does not show his complexity or what the town thinks of him.
C: This calls the story of his marriage curious and delicious. It does not say that the town overlooks him.
D: This shows that his mind is complex, but it does not say that other people fail to notice.',
  'published', 'command_of_evidence');

-- Q194 · Julie Mehretu's paintings
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q194', 'information_and_ideas',
  'Abstract artist Julie Mehretu''s defining works include large wall-mounted canvases featuring dynamic, fragmentary shapes. Four of these canvases—Empirical Construction, Istanbul; Stadia II; Zero Canyon; and Everywhen—stand out for their considerable proportions, and the largest of these four is ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 97% of its users answer it correctly, in 45s on average; the middle half of correct answers take 26s to 1:20.',
  '[
    {"label": "A", "body": "Empirical Construction, Istanbul."},
    {"label": "B", "body": "Stadia II."},
    {"label": "C", "body": "Zero Canyon."},
    {"label": "D", "body": "Everywhen."}]'::jsonb,
  'A', 'Why A is correct: To find the largest canvas, multiply width by height. Empirical Construction, Istanbul is 15 by 10 feet, or 150 square feet, which is the largest area in the table.

Why the others are wrong
B: Stadia II is 12 by 9 feet, or 108 square feet. This is less than 150.
C: Zero Canyon is 7 by 10 feet, or 70 square feet. It is the smallest of the four.
D: Everywhen is 10 by 10 feet, or 100 square feet. This is less than 150.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q194.png');

-- Q195 · Electron beams from Hyperion
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q195', 'information_and_ideas',
  'When NASA''s Cassini spacecraft flew relatively close to Hyperion, one of Saturn''s moons, in 2005, an electron beam reached the Cassini vessel. Readings from the occurrence indicate that Hyperion itself is subject to electrostatic buildup: incoming radiation from the Sun and plasma (highly ionized gas) from the vicinity of Saturn itself combine to create static charges on Hyperion''s surface. Researchers have since proposed that a sufficient accumulation of energy from these outside sources eventually leads to the presence of electrostatic charges that move outward from Hyperion itself once a critical concentration of electrostatic force is reached.',
  null,
  'Which finding, if true, would most directly contradict the explanation proposed by the researchers?',
  'hard', 'OnePrep rates this hard: 62% of its users answer it correctly, in 1:35 on average; the middle half of correct answers take 1:03 to 2:15.',
  '[
    {"label": "A", "body": "The electron beam that emanated from Hyperion in 2005 was not sufficiently powerful to damage the Cassini spacecraft."},
    {"label": "B", "body": "The Cassini spacecraft is one of the very few vessels to fly near Hyperion in the recent past."},
    {"label": "C", "body": "Hyperion''s surface contains numerous icy patches that might facilitate the expulsion of electrons from regions on the moon."},
    {"label": "D", "body": "Hyperion emits electron beams from areas that are low in plasma content and receive small amounts of sunlight."}]'::jsonb,
  'D', 'Why D is correct: The researchers say that sunlight and plasma build up a charge on Hyperion until the charge moves outward. Choice D says that beams come from areas with little of either. If so, the buildup from these two sources could not explain the beams.

Why the others are wrong
A: This is about how strong the 2005 beam was. A weak beam could still come from a buildup of charge.
B: This tells how many spacecraft have flown near Hyperion. It does not say anything about what causes the beams.
C: This suggests that ice may help electrons leave the surface. It fits with the idea that charges move outward from Hyperion.',
  'published', 'command_of_evidence');

-- Q196 · Earth's biomass
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q196', 'information_and_ideas',
  'Earth''s total biomass, or composite mass of organisms, can be understood in terms of three separate types of global environments: terrestrial (land-based), marine (water-based), and subsurface (within and below the ground). Biomass in any given environment will include single-celled organisms such as bacteria and archaea as well as more sizable multicellular organisms such as fungi, plants, and animals, leading one student to claim that large animals constitute most of Earth''s current biomass.',
  null,
  'Which finding, if true, would most directly weaken the student''s claim?',
  'easy', 'OnePrep rates this easy: 75% of its users answer it correctly, in 40s on average; the middle half of correct answers take 26s to 1:01.',
  '[
    {"label": "A", "body": "At present, plants constitute roughly 80% of Earth''s biomass."},
    {"label": "B", "body": "Bacteria account for a small percentage of Earth''s biomass."},
    {"label": "C", "body": "Millions of years ago, large animals made up a larger percentage of Earth''s biomass than they do at present."},
    {"label": "D", "body": "Most of Earth''s biomass can be found on land."}]'::jsonb,
  'A', 'Why A is correct: The student says that large animals make up most of the biomass today. If plants make up about 80%, only about 20% is left for everything else, so large animals cannot be more than half.

Why the others are wrong
B: This rules out bacteria as the largest group. Large animals could still make up most of the biomass.
C: This compares the past with today. Even if the share of large animals has fallen, it could still be more than half.
D: This tells where the biomass is, not which organisms it comes from. Many large animals live on land.',
  'published', 'command_of_evidence');

-- Q197 · The Content Productivity Index
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q197', 'information_and_ideas',
  'For the evaluation of desired outcomes in the dissemination of Internet-based content, analysts of trends in mass media resort to a metric—the Content Productivity Index (CPI)—that can quantify the outcomes attained by individuals and corporations (page views, shared media, conversions of clicks to sales) for a country as a whole. Yet, rather than understanding a CPI as a proxy for a country''s percent of global web content creation or global Internet exposure, users of this metric must construe it as an independent benchmark, as demonstrated by the fact that ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:35 on average; the middle half of correct answers take 59s to 2:23.',
  '[
    {"label": "A", "body": "English speakers constitute a high percentage of Internet users, produce a high percentage of all Internet content, and earn a high CPI rating, yet the number of English speakers is only slightly higher than the number of Mandarin speakers."},
    {"label": "B", "body": "Spanish speakers produce a higher percentage of Internet content than is produced by speakers of either Arabic or Mandarin, a fact that explains the relatively high CPI rating for Spanish."},
    {"label": "C", "body": "the CPI rating for Spanish is higher than for Mandarin, even though Spanish-speaking Internet users produce a lower percentage of Internet content than Mandarin-speaking users do and are less numerous than Chinese Internet users."},
    {"label": "D", "body": "English carries an especially high CPI rating, though Spanish, which is spoken by considerably fewer people worldwide, carries a surprisingly high CPI rating for a less prevalent language."}]'::jsonb,
  'C', 'Why C is correct: The blank must show that the CPI does not simply follow a language''s share of web content or of Internet users. Spanish has a lower share than Mandarin in both (4.0 and 4.6 percent of content; 7.9 and 23.0 percent of users), but its CPI is higher: Medium, not Low.

Why the others are wrong
A: For English, the CPI, the share of users, and the share of content are all high. This would suggest that the three go together, not that the CPI is independent.
B: This does not match the table. Spanish has 4.0 percent of web content, which is less than Mandarin''s 4.6 percent.
D: This compares the CPI with the number of speakers. The passage is about the share of web content and of Internet users, and the CPI for Spanish is only Medium.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q197.png');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-COE-Q%';

-- --------------------------------------------------- into the pool ----
-- After whatever the pool already holds, in OnePrep's order. A question
-- already there keeps its position, so a second run changes nothing.
with pool as (
  select id from question_sets
   where subject = 'english' and kind = 'practice' and is_active
),
refs as (
  select r.ref, r.ord
    from unnest(array[
    'ENG-PRACTICE-COE-Q139',
    'ENG-PRACTICE-COE-Q140',
    'ENG-PRACTICE-COE-Q141',
    'ENG-PRACTICE-COE-Q142',
    'ENG-PRACTICE-COE-Q143',
    'ENG-PRACTICE-COE-Q144',
    'ENG-PRACTICE-COE-Q145',
    'ENG-PRACTICE-COE-Q146',
    'ENG-PRACTICE-COE-Q147',
    'ENG-PRACTICE-COE-Q148',
    'ENG-PRACTICE-COE-Q149',
    'ENG-PRACTICE-COE-Q150',
    'ENG-PRACTICE-COE-Q151',
    'ENG-PRACTICE-COE-Q152',
    'ENG-PRACTICE-COE-Q153',
    'ENG-PRACTICE-COE-Q154',
    'ENG-PRACTICE-COE-Q155',
    'ENG-PRACTICE-COE-Q156',
    'ENG-PRACTICE-COE-Q157',
    'ENG-PRACTICE-COE-Q158',
    'ENG-PRACTICE-COE-Q159',
    'ENG-PRACTICE-COE-Q160',
    'ENG-PRACTICE-COE-Q161',
    'ENG-PRACTICE-COE-Q162',
    'ENG-PRACTICE-COE-Q163',
    'ENG-PRACTICE-COE-Q164',
    'ENG-PRACTICE-COE-Q165',
    'ENG-PRACTICE-COE-Q166',
    'ENG-PRACTICE-COE-Q167',
    'ENG-PRACTICE-COE-Q168',
    'ENG-PRACTICE-COE-Q169',
    'ENG-PRACTICE-COE-Q170',
    'ENG-PRACTICE-COE-Q171',
    'ENG-PRACTICE-COE-Q172',
    'ENG-PRACTICE-COE-Q173',
    'ENG-PRACTICE-COE-Q174',
    'ENG-PRACTICE-COE-Q175',
    'ENG-PRACTICE-COE-Q176',
    'ENG-PRACTICE-COE-Q177',
    'ENG-PRACTICE-COE-Q178',
    'ENG-PRACTICE-COE-Q179',
    'ENG-PRACTICE-COE-Q180',
    'ENG-PRACTICE-COE-Q181',
    'ENG-PRACTICE-COE-Q182',
    'ENG-PRACTICE-COE-Q183',
    'ENG-PRACTICE-COE-Q184',
    'ENG-PRACTICE-COE-Q185',
    'ENG-PRACTICE-COE-Q186',
    'ENG-PRACTICE-COE-Q187',
    'ENG-PRACTICE-COE-Q188',
    'ENG-PRACTICE-COE-Q189',
    'ENG-PRACTICE-COE-Q190',
    'ENG-PRACTICE-COE-Q191',
    'ENG-PRACTICE-COE-Q192',
    'ENG-PRACTICE-COE-Q193',
    'ENG-PRACTICE-COE-Q194',
    'ENG-PRACTICE-COE-Q195',
    'ENG-PRACTICE-COE-Q196',
    'ENG-PRACTICE-COE-Q197'
    ]) with ordinality as r(ref, ord)
),
fresh as (
  select q.id, r.ord
    from refs r
    join questions q on q.source_ref = r.ref
   where not exists (
     select 1 from question_set_items i, pool p
      where i.set_id = p.id and i.question_id = q.id)
)
insert into question_set_items (set_id, question_id, position)
select p.id, f.id,
       coalesce((select max(position) from question_set_items i where i.set_id = p.id), 0)
         + row_number() over (order by f.ord)
  from fresh f, pool p;

-- All 59 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-COE-Q139',
    'ENG-PRACTICE-COE-Q140',
    'ENG-PRACTICE-COE-Q141',
    'ENG-PRACTICE-COE-Q142',
    'ENG-PRACTICE-COE-Q143',
    'ENG-PRACTICE-COE-Q144',
    'ENG-PRACTICE-COE-Q145',
    'ENG-PRACTICE-COE-Q146',
    'ENG-PRACTICE-COE-Q147',
    'ENG-PRACTICE-COE-Q148',
    'ENG-PRACTICE-COE-Q149',
    'ENG-PRACTICE-COE-Q150',
    'ENG-PRACTICE-COE-Q151',
    'ENG-PRACTICE-COE-Q152',
    'ENG-PRACTICE-COE-Q153',
    'ENG-PRACTICE-COE-Q154',
    'ENG-PRACTICE-COE-Q155',
    'ENG-PRACTICE-COE-Q156',
    'ENG-PRACTICE-COE-Q157',
    'ENG-PRACTICE-COE-Q158',
    'ENG-PRACTICE-COE-Q159',
    'ENG-PRACTICE-COE-Q160',
    'ENG-PRACTICE-COE-Q161',
    'ENG-PRACTICE-COE-Q162',
    'ENG-PRACTICE-COE-Q163',
    'ENG-PRACTICE-COE-Q164',
    'ENG-PRACTICE-COE-Q165',
    'ENG-PRACTICE-COE-Q166',
    'ENG-PRACTICE-COE-Q167',
    'ENG-PRACTICE-COE-Q168',
    'ENG-PRACTICE-COE-Q169',
    'ENG-PRACTICE-COE-Q170',
    'ENG-PRACTICE-COE-Q171',
    'ENG-PRACTICE-COE-Q172',
    'ENG-PRACTICE-COE-Q173',
    'ENG-PRACTICE-COE-Q174',
    'ENG-PRACTICE-COE-Q175',
    'ENG-PRACTICE-COE-Q176',
    'ENG-PRACTICE-COE-Q177',
    'ENG-PRACTICE-COE-Q178',
    'ENG-PRACTICE-COE-Q179',
    'ENG-PRACTICE-COE-Q180',
    'ENG-PRACTICE-COE-Q181',
    'ENG-PRACTICE-COE-Q182',
    'ENG-PRACTICE-COE-Q183',
    'ENG-PRACTICE-COE-Q184',
    'ENG-PRACTICE-COE-Q185',
    'ENG-PRACTICE-COE-Q186',
    'ENG-PRACTICE-COE-Q187',
    'ENG-PRACTICE-COE-Q188',
    'ENG-PRACTICE-COE-Q189',
    'ENG-PRACTICE-COE-Q190',
    'ENG-PRACTICE-COE-Q191',
    'ENG-PRACTICE-COE-Q192',
    'ENG-PRACTICE-COE-Q193',
    'ENG-PRACTICE-COE-Q194',
    'ENG-PRACTICE-COE-Q195',
    'ENG-PRACTICE-COE-Q196',
    'ENG-PRACTICE-COE-Q197'
     ])
     and q.skill = 'command_of_evidence'
     and q.status = 'published';
  if n <> 59 then
    raise exception 'Command of Evidence practice questions (batch 2): % of 59 in the English pool', n;
  end if;
end $check$;
