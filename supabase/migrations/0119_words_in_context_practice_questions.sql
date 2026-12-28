-- ============================================================================
--  0119 — 207 Words in Context questions for the practice pool
--
--  The OnePrep Words in Context set, into the English practice pool —
--  105 easy, 53 medium, 49 hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → Craft and Structure → Words in Context, 219 questions, sent in
--  December 2026 and numbered as OnePrep numbers them.
--
--  WHAT IS LEFT OUT.
--    * Q11, Q21, Q31 are locked on OnePrep.
--    * Q41, Q51, Q61 have not been sent.
--    * OnePrep repeats six questions: Q42 (= Q37), Q75 (= Q58),
--      Q142 (= Q121), Q199 (= Q94), Q203 (= Q74), Q219 (= Q8).
--
--  WHAT GOES WHERE (as in 0113).
--    * passage      the text, with the blank written as six underscores.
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
--    * Q5    "widely recognized and widely taught" loses its hyphens;
--    * Q12   other recycling genes can stand in for ATG4D in some cells,
--            perhaps not in neurons;
--    * Q17   no year given for the poem;
--    * Q25   the poem is from Tagore's 1913 collection The Gardener;
--    * Q28, Q72, Q153, Q167 Sackville-West, Du Bois, "minuscule" and Lloyd
--            spelled correctly;
--    * Q29   the full name of the University of Maryland, Baltimore County;
--    * Q34   "mid-1900s";
--    * Q35   the officials are the people who work in his department;
--    * Q37   the inner edge, not the outer;
--    * Q38   an 1841 poem, not 1847;
--    * Q44   "biennial", not "biannual";
--    * Q45   the kitchen items are cutting boards and bottle tops;
--    * Q47   "mid-nineteenth";
--    * Q50   Chiara Daraio is an engineer, not a biologist;
--    * Q56   the 1600s, not the 1700s;
--    * Q57   Nepal's climbers, not Tibet's;
--    * Q62   Emerson removed; "a director of finance", not "Director of
--            Agriculture";
--    * Q63   Phillis, not Phyllis;
--    * Q66   passage rewritten to match the USDA report behind it;
--    * Q69   Keyman is software made by the organization SIL, not a
--            company;
--    * Q79   the rats came during guano mining;
--    * Q80, Q96, Q163, Q215 stray words, dashes and breaks;
--    * Q81   The Travellers' Tour;
--    * Q83   1909, not 1890;
--    * Q84   the Russo-Japanese War ran 1904-1905 and was not yet lost;
--    * Q89   1915, not 1921;
--    * Q97   1902, not 1903;
--    * Q99   which objects are on the Moon and which were lost in Earth's
--            orbit;
--    * Q101  a German artist;
--    * Q104, Q175 speaker labels use colons;
--    * Q110  "moved directly to iron";
--    * Q115  terra-cotta figurines, not stone;
--    * Q118  "electrically polarized", not "charge carrying";
--    * Q122  an 1851 poem, with its own spellings;
--    * Q123  Tomio Maruyama, not Tomoio Murayama;
--    * Q131  "thick shafts", not "wide bases";
--    * Q146  1815, not 1835;
--    * Q150  more than 20 fragments; the scars lasted months, in the
--            atmosphere;
--    * Q154  the gas is in the sealed tubes holding the rock samples;
--    * Q155  1862, not 1876;
--    * Q173  1897, not 1898;
--    * Q175  Sir Oliver is a visitor posing as a moneylender named Mr.
--            Premium;
--    * Q187  off Labrador, not Newfoundland;
--    * Q191  a frog, but not a tree frog;
--    * Q193  Rem Koolhaas, not Remy;
--    * Q205  Earth "rotates", not "revolves";
--    * Q209  "17,000-year-old";
--    * Q212  a tea house is a chashitsu; "shitsu" is only "room".
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q1 · Hawkfish on one reef
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q1', 'craft_and_structure',
  'Marine biologist Beverly French has studied the noteworthy biodiversity of hawkfish. Her work supports the idea that a single coral reef system can ______ multiple hawkfish species, since hawkfish in the same area coexist by gravitating to different food sources.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 37s.',
  '[
    {"label": "A", "body": "parallel"},
    {"label": "B", "body": "revise"},
    {"label": "C", "body": "sustain"},
    {"label": "D", "body": "approve"}]'::jsonb,
  'C', 'Why C is correct: The text says that hawkfish in the same area "coexist by gravitating to different food sources." If the species are not competing for the same food, then one reef can keep all of them alive. "Sustain" means to support or keep going, so it fits.

Why the others are wrong
A: "Parallel" means to be similar to or match. A reef does not resemble the fish that live on it.
B: "Revise" means to change or correct, as with a piece of writing. The text is about species living together, not about changing them.
D: "Approve" means to agree to or accept officially. A reef cannot give its approval.',
  'published', 'words_in_context');

-- Q2 · One-way sound waves
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q2', 'craft_and_structure',
  'Sound waves move both forward and backward, at least after being emitted under normal circumstances. However, in 2024, researchers from the Swiss Federal Institute of Technology undertook research to ______ the backward movement of some sound waves. Forward-only waves were the desired outcome.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 66% of its users answer it correctly, in 34s on average; the middle half of correct answers take 22s to 51s.',
  '[
    {"label": "A", "body": "pass through"},
    {"label": "B", "body": "improve"},
    {"label": "C", "body": "rule out"},
    {"label": "D", "body": "translate"}]'::jsonb,
  'C', 'Why C is correct: The text says that "forward-only waves were the desired outcome." The researchers therefore wanted no backward movement at all. To "rule out" something is to make it impossible or prevent it, so it fits.

Why the others are wrong
A: The goal was to stop the backward movement. "Pass through" would mean going from one side of it to the other, which does not make sense here.
B: This is the opposite of the goal. The researchers wanted to get rid of backward movement, not make it better.
D: "Translate" means to change into another form or language. The text describes removing a kind of movement, not converting it.',
  'published', 'words_in_context');

-- Q3 · Miss Civilization
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q3', 'craft_and_structure',
  'The following text is from Richard Harding Davis''s 1905 play Miss Civilization. Hatch, a burglar, is trying to defend his life of crime.

HATCH: Stupid? Why, I make a living at it.
ALICE: How much of a living?
HATCH: Ten thousand a year.
ALICE: Ten thousand—well, suppose you made FIFTY thousand. What good is even a hundred thousand for ONE year, if to get it you risk going to prison for twenty years? That''s not sensible. Merely as a business proposition, to take the risk you do for ten thousand dollars is stupid isn''t it?',
  null,
  'As used in the text, what does the word “sensible” most nearly mean?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 30s on average; the middle half of correct answers take 19s to 47s.',
  '[
    {"label": "A", "body": "Informed"},
    {"label": "B", "body": "Sympathetic"},
    {"label": "C", "body": "Alert"},
    {"label": "D", "body": "Practical"}]'::jsonb,
  'D', 'Why D is correct: Alice weighs a year of earnings against the risk of twenty years in prison. She judges crime "merely as a business proposition" and calls the risk "stupid." By "not sensible," she means that it is a poor, unrealistic choice. In other words, it is not practical.

Why the others are wrong
A: Alice does not say that Hatch lacks information. Her point is that the reward is not worth the risk.
B: "Sensible" can be linked to feeling, but Alice is talking about money and risk, not about kindness.
C: "Alert" means watchful. Alice is judging whether a plan makes sense, not whether someone is paying attention.',
  'published', 'words_in_context');

-- Q4 · Vathek
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q4', 'craft_and_structure',
  'The following text is from William Beckford''s 1786 novel Vathek, An Arabian Tale.

It was not long before Vathek discovered abundant reason to regret his precipitation; for, though he could not decipher the characters himself, yet, by constantly poring upon them, he plainly perceived that they every day changed; and, unfortunately, no other candidate offered to explain them. This perplexing occupation inflamed his blood, dazzled his sight, and brought on such a giddiness and debility that he could hardly support himself.',
  null,
  'As used in the text, what does the word “occupation” most nearly mean?',
  'hard', 'OnePrep rates this hard: 61% of its users answer it correctly, in 42s on average; the middle half of correct answers take 26s to 1:08.',
  '[
    {"label": "A", "body": "Invasion"},
    {"label": "B", "body": "Fixation"},
    {"label": "C", "body": "Tenure"},
    {"label": "D", "body": "Amusement"}]'::jsonb,
  'B', 'Why B is correct: The "occupation" is what Vathek has just been doing: "constantly poring upon" characters that he cannot read. He keeps at it until he is dizzy and weak. An activity that takes over someone''s mind like this is a fixation.

Why the others are wrong
A: "Occupation" can mean taking over a place by force, but nobody is seizing territory here.
C: "Tenure" means the time that someone holds a job or position. Studying the characters is not a post that Vathek holds.
D: An amusement is enjoyable. This activity is "perplexing" and makes Vathek ill.',
  'published', 'words_in_context');

-- Q5 · Achebe's favorite novel
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q5', 'craft_and_structure',
  'An author''s personal "favoritism" for a specific text is no guarantee of public acceptance, as the case of Nigerian novelist Chinua Achebe demonstrates. Achebe has explained that, upon revisiting his writings, he finds his novel Arrow of God to be the most ______; nevertheless, his most widely recognized and widely taught novel is the earlier title Things Fall Apart.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 44% of its users answer it correctly, in 41s on average; the middle half of correct answers take 26s to 1:03.',
  '[
    {"label": "A", "body": "embellished"},
    {"label": "B", "body": "satisfying"},
    {"label": "C", "body": "perplexing"},
    {"label": "D", "body": "flamboyant"}]'::jsonb,
  'B', 'Why B is correct: Achebe is given as an example of an author''s "favoritism" for one text, so the blank must show that he likes Arrow of God best. "Nevertheless" then contrasts his choice with the public''s. "Satisfying" is the only choice that expresses a personal preference.

Why the others are wrong
A: "Embellished" means decorated or exaggerated. It describes a style and does not show that Achebe prefers the book.
C: "Perplexing" means confusing. That would not explain why the novel is his favorite.
D: "Flamboyant" means showy. Like "embellished," it describes a style, not a preference.',
  'published', 'words_in_context');

-- Q6 · Machu Picchu
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q6', 'craft_and_structure',
  'Like the modern metropolises of today''s world, the ancient Inca cultural center Machu Picchu represented a point of ______ for visitors and residents who initially hailed from different regions. DNA analysis confirms this characterization: in 2023, a multi-institution research project considered the genomes of 34 individuals buried at Machu Picchu and revealed that these individuals came from far-flung parts of South America.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 29s on average; the middle half of correct answers take 17s to 47s.',
  '[
    {"label": "A", "body": "origin"},
    {"label": "B", "body": "intersection"},
    {"label": "C", "body": "departure"},
    {"label": "D", "body": "leisure"}]'::jsonb,
  'B', 'Why B is correct: The text says that people at Machu Picchu "hailed from different regions" and that those buried there "came from far-flung parts of South America." It was a place where people from many places came together. An "intersection" is a meeting point, so it fits.

Why the others are wrong
A: This is the opposite of what the text says. The people came from elsewhere, so Machu Picchu was not where they began.
C: The text is about people arriving and living at Machu Picchu, not leaving it.
D: The text mentions visitors, but the DNA evidence is about where people came from. It says nothing about relaxation.',
  'published', 'words_in_context');

-- Q7 · The Father
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q7', 'craft_and_structure',
  'The following text is from August Strindberg''s 1887 play The Father, translated by Edith and Warner Oland. Laura and the Doctor are discussing Laura''s husband.

LAURA: That is just what we fear, too. You see he has sometimes the most extraordinary ideas which, of course, one might expect in a learned man, if they did not have a disastrous effect on the welfare of his whole family. For instance, one of his whims is buying all kinds of things.
DOCTOR: That is serious, but what does he buy?
LAURA: Whole boxes of books that he never reads.',
  null,
  'As used in the text, what does the word “extraordinary” most nearly mean?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 31s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "Legendary"},
    {"label": "B", "body": "Indescribable"},
    {"label": "C", "body": "Outlandish"},
    {"label": "D", "body": "Magnified"}]'::jsonb,
  'C', 'Why C is correct: Laura is complaining, not praising. She says that her husband''s ideas have a "disastrous effect" on the family and calls one of them a "whim": buying boxes of books "that he never reads." She means that his ideas are very strange, or outlandish.

Why the others are wrong
A: "Legendary" means famous or admired. Laura thinks that the ideas are harmful.
B: Laura has no trouble describing the ideas. She gives an example straight away.
D: "Magnified" means made larger. Laura is saying that the ideas are odd, not that they have been enlarged.',
  'published', 'words_in_context');

-- Q8 · Opossums
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q8', 'craft_and_structure',
  'Marsupials native to North America, opossums are remarkably ______. These mammals subsist on a wide range of food sources, from meat to fruit. Opossums can also adapt well to urban areas, densely forested wildernesses, and everything in between.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 92% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 32s.',
  '[
    {"label": "A", "body": "disinterested"},
    {"label": "B", "body": "aggressive"},
    {"label": "C", "body": "versatile"},
    {"label": "D", "body": "questionable"}]'::jsonb,
  'C', 'Why C is correct: The text says that opossums eat "a wide range of food sources" and "adapt well" to cities, forests "and everything in between." "Versatile" means able to adjust to many different conditions, which is what both details show.

Why the others are wrong
A: "Disinterested" means impartial or not concerned. The text is about how opossums cope with different foods and places, not about their attitude.
B: The text says nothing about opossums attacking or threatening other animals.
D: "Questionable" means doubtful. The text gives clear evidence of what opossums can do.',
  'published', 'words_in_context');

-- Q9 · African penguin dots
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q9', 'craft_and_structure',
  'The torsos of African penguins bear distinctive dots that, on the basis of recent research performed in Italy, are most likely ______ clues in helping a given penguin identify the various members of its social group. When shown pictures that had been altered so that the torso dots were removed, a male penguin, for instance, would have trouble distinguishing even its female mate from other known penguins.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 46% of its users answer it correctly, in 34s on average; the middle half of correct answers take 21s to 55s.',
  '[
    {"label": "A", "body": "expressive"},
    {"label": "B", "body": "tangential"},
    {"label": "C", "body": "instrumental"},
    {"label": "D", "body": "fleeting"}]'::jsonb,
  'C', 'Why C is correct: The second sentence shows what happens without the dots: a penguin has trouble picking out "even its female mate." So the dots play a key part in recognition. "Instrumental" means important in making something happen, which is exactly that role.

Why the others are wrong
A: "Expressive" means showing feeling or meaning. The dots help penguins tell each other apart, but nothing in the text says that they convey emotion.
B: "Tangential" means only slightly connected. That is the opposite of the text, where removing the dots causes real trouble.
D: "Fleeting" means lasting a very short time. The text calls the dots "distinctive" and says nothing about them fading or disappearing naturally.',
  'published', 'words_in_context');

-- Q10 · The Riddle Solved
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q10', 'craft_and_structure',
  'The following text is from Rabindranath Tagore''s 1893 short story "The Riddle Solved," in an English translation from the Bengali original.

Krishna Gopal became uneasy at finding that times should have changed so much. "Well, well," he murmured to himself, "the younger generation knows best, I suppose. Our old-fashioned methods won''t do now. If I interfere, my son might refuse to manage the property, and insist on my going back. No, thank you—I would rather not."',
  null,
  'As used in the text, what does the word “interfere” most nearly mean?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 36s on average; the middle half of correct answers take 21s to 57s.',
  '[
    {"label": "A", "body": "Reject any compromise"},
    {"label": "B", "body": "Set up a barrier"},
    {"label": "C", "body": "Intrude on another person’s affairs"},
    {"label": "D", "body": "Encourage discord"}]'::jsonb,
  'C', 'Why C is correct: Krishna Gopal''s son now manages the property. Krishna Gopal dislikes the changes but decides to stay out of it, because stepping in might make his son "refuse to manage the property." Here, "interfere" means to get involved in something that is now his son''s business.

Why the others are wrong
A: Krishna Gopal is thinking about whether to get involved at all, not about refusing a deal. No compromise has been offered.
B: "Interfere" can suggest getting in the way, but he is not thinking of blocking anything. He is thinking of having a say in how the property is run.
D: A quarrel might be a result of interfering, but it is not what the word means. He has no wish to stir up trouble.',
  'published', 'words_in_context');

-- Q12 · Cellular recycling
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q12', 'craft_and_structure',
  'Cellular recycling, by which a mostly healthy cell absorbs and eliminates any structures ______ its proper functions, is known to be largely regulated by the ATG4D gene. Nonetheless, research from the National Institutes of Health suggests that other genes can effectively govern cellular recycling in some cells when ATG4D is impaired, though perhaps not in sensitive nervous system cells such as neurons.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 48s.',
  '[
    {"label": "A", "body": "hampering"},
    {"label": "B", "body": "facilitating"},
    {"label": "C", "body": "sequencing"},
    {"label": "D", "body": "verifying"}]'::jsonb,
  'A', 'Why A is correct: The cell "absorbs and eliminates" these structures even though it is "mostly healthy." It makes sense for a cell to get rid of parts that stop it from working properly. "Hampering" means getting in the way of, so it fits.

Why the others are wrong
B: "Facilitating" means making easier. A cell would keep structures that help it work, not eliminate them.
C: "Sequencing" means putting in order. It may sound right beside the word "gene," but it does not explain why the cell would remove the structures.
D: "Verifying" means confirming that something is true. It gives no reason for the cell to eliminate the structures.',
  'published', 'words_in_context');

-- Q13 · Neela Saldanha
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q13', 'craft_and_structure',
  'Behavioral scientist Neela Saldanha works to ______ economic discussions by focusing on geography. Many discussions of economic development are based on premises derived from European and North American history. Instead, Saldanha sees the societies of South America, Africa, and parts of Asia as deserving heightened interest.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 39s.',
  '[
    {"label": "A", "body": "reframe"},
    {"label": "B", "body": "collect"},
    {"label": "C", "body": "reject"},
    {"label": "D", "body": "follow"}]'::jsonb,
  'A', 'Why A is correct: Many discussions start from "European and North American history." The word "Instead" shows that Saldanha wants a different starting point: South America, Africa and parts of Asia. She is changing how the topic is looked at, and "reframe" means to present something from a new point of view.

Why the others are wrong
B: "Collect" means to gather. The text is about shifting the focus of the discussions, not gathering them together.
C: "Reject" goes too far. Saldanha still takes part in economic discussions but wants them to focus on different places.
D: "Follow" would mean going along with the usual approach. "Instead" shows that Saldanha does something different.',
  'published', 'words_in_context');

-- Q14 · The Birthday of the Infanta
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q14', 'craft_and_structure',
  'The following text is from Oscar Wilde''s 1891 short story "The Birthday of the Infanta."

The little Princess herself walked up and down the terrace with her companions, and played at hide and seek round the stone vases and the old moss-grown statues. On ordinary days she was only allowed to play with children of her own rank, so she had always to play alone, but her birthday was an exception.',
  null,
  'As used in the text, what does the word “ordinary” most nearly mean?',
  'medium', 'OnePrep rates this medium: 91% of its users answer it correctly, in 19s on average; the middle half of correct answers take 12s to 30s.',
  '[
    {"label": "A", "body": "Typical"},
    {"label": "B", "body": "Modest"},
    {"label": "C", "body": "Uninteresting"},
    {"label": "D", "body": "Indifferent"}]'::jsonb,
  'A', 'Why A is correct: The text sets "ordinary days" against the Princess''s birthday, which "was an exception." An exception breaks the usual pattern, so "ordinary" days are the usual, or typical, ones.

Why the others are wrong
B: "Modest" means humble or limited in size. The contrast is between usual days and a special one, not between plain and grand things.
C: The Princess may well find these days dull, but the word tells us how usual they are, not how interesting.
D: "Indifferent" means not caring, or not very good. It does not describe the opposite of an exception.',
  'published', 'words_in_context');

-- Q15 · Marriage and comedy
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q15', 'craft_and_structure',
  'Marriage motivates several of Richard Brinsley Sheridan''s eighteenth-century stage comedies. In the centuries since, this association between marriage and humor has ______. Several comedic novels and plays from the nineteenth century conclude in marriage, as do movies, television shows, and works of theater from our own time.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 29s on average; the middle half of correct answers take 19s to 46s.',
  '[
    {"label": "A", "body": "persisted"},
    {"label": "B", "body": "disappeared"},
    {"label": "C", "body": "weakened"},
    {"label": "D", "body": "reversed"}]'::jsonb,
  'A', 'Why A is correct: The last sentence follows the link between marriage and comedy from the nineteenth century to "our own time." The link has kept going since Sheridan''s day, and "persisted" means continued.

Why the others are wrong
B: The later examples show that the link is still there, so it has not disappeared.
C: The text gives examples from every period up to today. Nothing suggests that the link has become weaker.
D: "Reversed" would mean that comedy had turned away from marriage. The later works still end in marriage.',
  'published', 'words_in_context');

-- Q16 · The uncanny
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q16', 'craft_and_structure',
  'Sigmund Freud''s theory of "the uncanny" identifies what makes a specific sight or event ______. Uncanny episodes are not disturbing because they are completely unusual. Rather, these troubling occurrences combine the expected and the unexpected in a bizarre manner.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 64% of its users answer it correctly, in 29s on average; the middle half of correct answers take 16s to 48s.',
  '[
    {"label": "A", "body": "artistic"},
    {"label": "B", "body": "disconcerting"},
    {"label": "C", "body": "insightful"},
    {"label": "D", "body": "impossible"}]'::jsonb,
  'B', 'Why B is correct: The next sentences explain why uncanny episodes are "disturbing" and call them "troubling occurrences." "Disconcerting" means unsettling, so it matches both words. Read the "not" carefully: the text denies that the episodes are "completely unusual," not that they are disturbing.

Why the others are wrong
A: The text never mentions art. It describes how certain sights and events make people feel.
C: "Insightful" means showing deep understanding. Freud''s theory might be insightful, but the blank describes the sight or event.
D: These events do happen. They mix "the expected and the unexpected," so they are strange but not impossible.',
  'published', 'words_in_context');

-- Q17 · I Am the Wind
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q17', 'craft_and_structure',
  'The following text is adapted from Zoe Akins''s poem "I Am the Wind."

I am the wind that wavers,
You are the certain land;
I am the shadow that passes
Over the sand.
I am the leaf that quivers,
You the unshaken tree;
You are the stars that are steadfast,
I am the sea.',
  null,
  'As used in the text, what does the word “unshaken” most nearly mean?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 19s on average; the middle half of correct answers take 12s to 31s.',
  '[
    {"label": "A", "body": "Untested"},
    {"label": "B", "body": "Brittle"},
    {"label": "C", "body": "Unmixed"},
    {"label": "D", "body": "Firm"}]'::jsonb,
  'D', 'Why D is correct: The poem sets a changeable "I" against a steady "you." The leaf "quivers" while the tree is "unshaken," and "you" is also "the certain land" and the "steadfast" stars. An unshaken tree is one that stands steady, or firm.

Why the others are wrong
A: "Untested" means not yet tried. The poem is about how steady the tree is, not whether anything has tested it.
B: "Brittle" means easily broken. That is close to the opposite of the steady "you" in the poem.
C: "Unmixed" means pure. It takes "shaken" in the sense of a shaken drink, which has nothing to do with a tree.',
  'published', 'words_in_context');

-- Q18 · Puppets in experiments
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q18', 'craft_and_structure',
  'Puppets are ______ deployed in experiments that feature toddlers as participants, in part because toddlers'' reactions to puppets are easier to gauge than reactions to other toddlers (who may be unruly or uncooperative in group settings) and may be more straightforward than their reactions to adults (who can intimidate some toddlers). As one 2013 paper asserts, puppets give toddlers license to "show realistic social behaviors."',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 20s on average; the middle half of correct answers take 11s to 36s.',
  '[
    {"label": "A", "body": "frequently"},
    {"label": "B", "body": "concurrently"},
    {"label": "C", "body": "retroactively"},
    {"label": "D", "body": "tentatively"}]'::jsonb,
  'A', 'Why A is correct: After "in part because," the text lists advantages of puppets: reactions to them are "easier to gauge" and "more straightforward." Advantages like these explain why researchers would use puppets often, so "frequently" fits.

Why the others are wrong
B: "Concurrently" means at the same time. The text compares puppets with toddlers and adults but does not say that they are all used at once.
C: "Retroactively" means applying to the past. Puppets cannot be used in an experiment after it is over.
D: "Tentatively" means with hesitation. The text gives strong reasons for using puppets, not doubts about them.',
  'published', 'words_in_context');

-- Q19 · Hyacinth Halvey
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q19', 'craft_and_structure',
  'The following text is from Augusta Gregory''s 1906 play Hyacinth Halvey. In the scene that follows, the title character arrives at a post office in a small town.

SERGEANT: I suppose you are Hyacinth Halvey? I had a letter about you from the resident magistrate.
HYACINTH: I heard he was writing. It was my mother got a friend he deals with to ask him.
SERGEANT: He gives you a very high character.
HYACINTH: It is very kind of him, indeed, and he not knowing me at all. But, indeed, all the neighbors were very friendly. Anything any one could do to help me they did it.',
  null,
  'As used in the text, what does the word “character” most nearly mean?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 34s on average; the middle half of correct answers take 20s to 53s.',
  '[
    {"label": "A", "body": "Idiosyncrasy"},
    {"label": "B", "body": "Temperament"},
    {"label": "C", "body": "Recommendation"},
    {"label": "D", "body": "Personality"}]'::jsonb,
  'C', 'Why C is correct: The magistrate has written a letter about Hyacinth, and the Sergeant is reporting what it says. A "character" here is something the magistrate "gives" Hyacinth, and Hyacinth calls it "very kind of him." In this older use, the word means a statement of someone''s good qualities: a recommendation.

Why the others are wrong
A: An idiosyncrasy is an odd habit. Hyacinth would not thank the magistrate for pointing one out.
B: Temperament is a person''s usual mood or nature. The magistrate cannot "give" Hyacinth that, and he does not even know Hyacinth.
D: This is the most common meaning of "character," but it does not fit. A letter can give a person praise, not a personality.',
  'published', 'words_in_context');

-- Q20 · Opera translations
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q20', 'craft_and_structure',
  'Operas are rarely translated into new languages. Regardless of where it is ______, an Italian opera like Giuseppe Verdi''s Rigoletto, for instance, will follow Verdi''s original Italian text. Some opera houses help audiences to follow along in novel ways: small screens on the backs or armrests of opera seats, for instance, can display translations.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 16s on average; the middle half of correct answers take 10s to 27s.',
  '[
    {"label": "A", "body": "researched"},
    {"label": "B", "body": "challenged"},
    {"label": "C", "body": "replaced"},
    {"label": "D", "body": "performed"}]'::jsonb,
  'D', 'Why D is correct: The text is about opera houses and the audiences sitting in them. It says that the opera keeps its Italian words wherever this happens, so the blank must name what is done with an opera in different places: it is "performed."

Why the others are wrong
A: Someone could research an opera anywhere, but the text is about audiences watching one in an opera house.
B: "Challenged" would mean that people objected to the opera. The text describes no objections.
C: If the opera were replaced, it would not be put on at all, so it could not "follow Verdi''s original Italian text."',
  'published', 'words_in_context');

-- Q22 · The Secret Adversary
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q22', 'craft_and_structure',
  'The following text is from Agatha Christie''s 1922 novel The Secret Adversary. Tommy is one of the founders of a detective agency, Young Adventurers Ltd, and is following a suspect.

It was at this juncture that Tommy lost his head. What he ought to have done, what any sane man would have done, was to remain patiently where he was and wait for his man to come out again. What he did do was entirely foreign to the sober common sense which was, as a rule, his leading characteristic.',
  null,
  'As used in the text, what does the word “foreign” most nearly mean?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 31s on average; the middle half of correct answers take 19s to 48s.',
  '[
    {"label": "A", "body": "Contrary"},
    {"label": "B", "body": "Exiled"},
    {"label": "C", "body": "Exotic"},
    {"label": "D", "body": "Remote"}]'::jsonb,
  'A', 'Why A is correct: Tommy "lost his head." The text contrasts what he "ought to have done" with what he "did do," and says that his usual quality is "sober common sense." His action went against that common sense, so "foreign to" here means contrary to.

Why the others are wrong
B: "Exiled" means forced to leave a place. The text describes how Tommy acted, not someone being sent away.
C: "Exotic" is linked to another meaning of "foreign": coming from a distant country. Nothing here is about other countries.
D: "Remote" means far away. It has a similar flavor to "foreign," but the point is that Tommy''s action clashed with his common sense, not that it was at a distance.',
  'published', 'words_in_context');

-- Q23 · Controlling an experiment
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q23', 'craft_and_structure',
  'Even those students performing a seemingly simple investigation must be careful to ______ influences that could skew results. For instance, any plants used in a biology experiment should be isolated from insects, pathogens, and extreme temperature changes.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 26s on average; the middle half of correct answers take 15s to 43s.',
  '[
    {"label": "A", "body": "convert"},
    {"label": "B", "body": "nullify"},
    {"label": "C", "body": "portray"},
    {"label": "D", "body": "reinforce"}]'::jsonb,
  'B', 'Why B is correct: The influences "could skew results," so students should stop them from having any effect. The example shows how: plants are "isolated" from insects, pathogens and temperature changes. "Nullify" means to cancel out, so it fits.

Why the others are wrong
A: "Convert" means to change into something else. The example is about keeping influences away, not changing them into something different.
C: "Portray" means to show or describe. Describing an influence would not stop it from skewing the results.
D: "Reinforce" means to make stronger. That would make the results less reliable, the opposite of being careful.',
  'published', 'words_in_context');

-- Q24 · Gnathia jimmybuffetti
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q24', 'craft_and_structure',
  'The genus and species names that scientists assign to organisms sometimes involve ______ allusions, even for organisms with seemingly mundane traits. One recently discovered crustacean, Gnathia jimmybuffetti, was named to commemorate Jimmy Buffett, a vibrant musician who himself had an offbeat sense of humor; for its part, G. jimmybuffetti is a tiny parasite that feeds on the blood of fish.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 47s.',
  '[
    {"label": "A", "body": "tiresome"},
    {"label": "B", "body": "derogatory"},
    {"label": "C", "body": "erudite"},
    {"label": "D", "body": "playful"}]'::jsonb,
  'D', 'Why D is correct: The example shows what kind of allusion is meant: a tiny blood-feeding parasite is named after a "vibrant musician" with "an offbeat sense of humor." The mismatch is lighthearted, so "playful" fits. The words "even for organisms with seemingly mundane traits" add that the names can be more fun than the creatures.

Why the others are wrong
A: "Tiresome" means boring or annoying. The text presents the name as lively, in contrast with the creature''s "mundane traits."
B: "Derogatory" means insulting. Being named after a parasite might sound like an insult, but the text says that the name was meant "to commemorate" Buffett.
C: "Erudite" means showing deep learning. A reference to a popular musician known for his humor is not a scholarly one.',
  'published', 'words_in_context');

-- Q25 · The Gardener
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q25', 'craft_and_structure',
  'The following text is adapted from a poem in Rabindranath Tagore''s 1913 collection The Gardener.

Amidst the rush and roar of life, O Beauty, carved in stone, you stand mute and still, alone and aloof.
Great Time sits enamoured at your feet and murmurs:
"Speak, speak to me, my love; speak, my bride!"
But your speech is shut up in stone, O Immovable Beauty!',
  null,
  'As used in the text, what does the word “alone” most nearly mean?',
  'easy', 'OnePrep rates this easy: 67% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 51s.',
  '[
    {"label": "A", "body": "Distant"},
    {"label": "B", "body": "Rejected"},
    {"label": "C", "body": "Unknown"},
    {"label": "D", "body": "Neglected"}]'::jsonb,
  'A', 'Why A is correct: The poem pairs "alone" with "aloof," which means keeping apart from others. Beauty stands "mute and still" while life rushes past, and never answers Time. She is set apart from everything around her, so "distant" fits.

Why the others are wrong
B: Nobody turns Beauty away. Time is "enamoured," or in love with her, and begs her to speak.
C: Beauty is not unknown. Time knows her well enough to call her "my love" and "my bride."
D: "Neglected" means not cared for. Time sits at Beauty''s feet and gives her full attention.',
  'published', 'words_in_context');

-- Q26 · Epiphanies in short stories
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q26', 'craft_and_structure',
  'Multiple short stories from the past century or so, from James Joyce''s vignettes in Dubliners to Raymond Carver''s character studies, culminate in epiphanies—moments of intense revelation when uncomfortable truths are acknowledged, possibilities for change are embraced, or once-denied conditions are finally ______.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 40% of its users answer it correctly, in 42s on average; the middle half of correct answers take 27s to 1:05.',
  '[
    {"label": "A", "body": "divulged"},
    {"label": "B", "body": "exaggerated"},
    {"label": "C", "body": "effaced"},
    {"label": "D", "body": "personified"}]'::jsonb,
  'A', 'Why A is correct: The dash introduces a definition: epiphanies are "moments of intense revelation." The conditions were "once-denied," and "finally" signals that this changes. The opposite of denying something is bringing it into the open, and "divulged" means revealed.

Why the others are wrong
B: "Exaggerated" means made to seem bigger than it is. An epiphany shows the truth; it does not stretch it.
C: "Effaced" means erased. That would hide the conditions further, which is the opposite of a revelation.
D: "Personified" means given human qualities. The text is about admitting hard truths, not about describing things as people.',
  'published', 'words_in_context');

-- Q27 · The Gift
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q27', 'craft_and_structure',
  'The following text is adapted from H.D.''s 1916 poem "The Gift."

The world is yet unspoiled for you,
you wait, expectant—
you are like the children
who haunt your own steps
for chance bits—a comb
that may have slipped,
a gold tassel, unravelled,
plucked from your scarf,
twirled by your slight fingers
into the street—
a flower dropped.',
  null,
  'As used in the text, what does the word “slight” most nearly mean?',
  'hard', 'OnePrep rates this hard: 57% of its users answer it correctly, in 31s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "Minor"},
    {"label": "B", "body": "Dainty"},
    {"label": "C", "body": "Reduced"},
    {"label": "D", "body": "Agile"}]'::jsonb,
  'B', 'Why B is correct: "Slight" describes the fingers that twirl a gold tassel. The things around them, a comb, a tassel and a flower, are all small and delicate. When "slight" describes a part of the body, it means slender and delicate, so "dainty" is the closest match.

Why the others are wrong
A: "Minor" means unimportant, as in "a slight problem." It does not describe what someone''s fingers look like.
C: "Reduced" means made smaller than before. Nothing suggests that the fingers have shrunk.
D: "Agile" means quick and nimble. The fingers do twirl the tassel, which makes this tempting, but "slight" describes their build, not how they move.',
  'published', 'words_in_context');

-- Q28 · Disillusion
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q28', 'craft_and_structure',
  'The following text is from Vita Sackville-West''s 1917 poem "Disillusion."

I wrote the burning words to you
That meant so much to me.
I sent them speeding straight to you,
To you across the sea;
I waited with sure reckoning
For your reply to me.
I waited, and the counted day
Fruitlessly came and went;
I made excuse for the delay,
Pitiable confident.',
  null,
  'As used in the text, what does the word “burning” most nearly mean?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 30s.',
  '[
    {"label": "A", "body": "Dangerous"},
    {"label": "B", "body": "Insulting"},
    {"label": "C", "body": "Passionate"},
    {"label": "D", "body": "Raging"}]'::jsonb,
  'C', 'Why C is correct: The speaker says that the words "meant so much to me," sends them "speeding" overseas and waits confidently for a reply. These are words full of strong feeling for someone the speaker cares about, so "burning" means passionate.

Why the others are wrong
A: Fire can be dangerous, but the speaker expects a warm reply. Nothing suggests that the words could cause harm.
B: The speaker would not wait confidently for an answer, or make excuses for the delay, after sending insults.
D: "Raging" suggests violent anger. The speaker is hopeful and caring, not furious.',
  'published', 'words_in_context');

-- Q29 · Downtown decline
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q29', 'craft_and_structure',
  'One signal of the apparent ______ of downtown areas in major American cities is the current abundance of empty, often run-down office buildings. Professor John Rennie Short of the University of Maryland, Baltimore County, does not believe that emphasizing business activity will revitalize these downtown districts; instead, promoting "recreational opportunities or green spaces" could reverse the deterioration and abandonment of downtowns.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 24s on average; the middle half of correct answers take 14s to 44s.',
  '[
    {"label": "A", "body": "decline"},
    {"label": "B", "body": "universality"},
    {"label": "C", "body": "renewal"},
    {"label": "D", "body": "popularity"}]'::jsonb,
  'A', 'Why A is correct: The signal is an "abundance of empty, often run-down office buildings," and the text ends by describing "the deterioration and abandonment of downtowns." Both point to things getting worse, which is what "decline" means.

Why the others are wrong
B: "Universality" means being found everywhere. Empty buildings do not show that downtown areas are everywhere.
C: "Renewal" is the opposite. Short is looking for a way to "revitalize" downtowns, so renewal has not happened yet.
D: If downtowns were popular, their office buildings would not be empty.',
  'published', 'words_in_context');

-- Q30 · Bioluminescent insects
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q30', 'craft_and_structure',
  'Biologists are well aware that insects can exhibit bioluminescence, or light production through chemical reactions, at different growth stages: Orfelia fultoni flies glow primarily at an early, larval stage of their life cycle, while various firefly species emit light in both their ______ and mature stages.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 23s on average; the middle half of correct answers take 16s to 36s.',
  '[
    {"label": "A", "body": "juvenile"},
    {"label": "B", "body": "vulnerable"},
    {"label": "C", "body": "known"},
    {"label": "D", "body": "isolated"}]'::jsonb,
  'A', 'Why A is correct: The sentence is about "different growth stages." One fly glows mainly at "an early, larval stage," while fireflies glow in "both" the missing stage and their "mature" one. The blank needs the stage that comes before maturity, and "juvenile" means young.

Why the others are wrong
B: Young insects may be vulnerable, but the word does not name a growth stage. The sentence needs a partner for "mature."
C: "Known" does not contrast with "mature." Both stages are known to biologists.
D: "Isolated" means alone or apart. The text says nothing about whether the fireflies live alone.',
  'published', 'words_in_context');

-- Q32 · Vietnamese mossy frogs
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q32', 'craft_and_structure',
  'When they are in their juvenile state, Vietnamese mossy frogs have vivid green and red skin coloration. These bright hues are not ______, though. Mature Vietnamese mossy frogs exhibit more muted patches of brownish green and brownish red, along with some blackish skin coloring that is useful for camouflage.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 36s.',
  '[
    {"label": "A", "body": "permanent"},
    {"label": "B", "body": "compelling"},
    {"label": "C", "body": "truthful"},
    {"label": "D", "body": "notable"}]'::jsonb,
  'A', 'Why A is correct: Young frogs are "vivid green and red," but mature frogs are "more muted." The bright colors fade as the frogs grow up, so they do not last. "Not permanent" says exactly that.

Why the others are wrong
B: "Compelling" means very interesting or convincing. The text compares the colors at two ages, not how interesting they are.
C: "Truthful" means honest. Colors cannot be honest or dishonest in this sense.
D: "Not notable" would mean that the colors are easy to overlook, but the text calls them "vivid" and "bright."',
  'published', 'words_in_context');

-- Q33 · A reviewer's quandary
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q33', 'craft_and_structure',
  'This book is a surprising showing—one that puts reviewers in a true quandary. ______ its author, a venerable scholar of pre-Columbian art and culture in the Americas, on account of this truly deficient work would pose a risk to any critic''s professional standing, but there is no denying that this latest book''s core argument is easily refuted.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 42% of its users answer it correctly, in 46s on average; the middle half of correct answers take 29s to 1:14.',
  '[
    {"label": "A", "body": "Reproaching"},
    {"label": "B", "body": "Entrenching"},
    {"label": "C", "body": "Mitigating"},
    {"label": "D", "body": "Inciting"}]'::jsonb,
  'A', 'Why A is correct: A quandary is a difficult choice. The book is "truly deficient," so critics have a reason to find fault, but its author is "venerable," or highly respected, so finding fault is risky. "Reproaching" means criticizing someone for a failing, which is the risky act described here.

Why the others are wrong
B: "Entrenching" means fixing firmly in place. A critic would not secure an author''s position because of a bad book.
C: "Mitigating" means making something less severe. You can mitigate a problem or a punishment, but not a person.
D: "Inciting" means stirring someone up to act. The text does not say that critics want to provoke the author into doing anything.',
  'published', 'words_in_context');

-- Q34 · From Bauhaus to Our House
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q34', 'craft_and_structure',
  'In his 1981 tract From Bauhaus to Our House, Tom Wolfe argued that a spirit of ______ had overwhelmed architecture in the United States: where the 1800s and the early 1900s accommodated an array of styles, the mid-1900s were increasingly dominated by predictable "glass boxes," in Wolfe''s view.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 29s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "transcendence"},
    {"label": "B", "body": "pragmatism"},
    {"label": "C", "body": "miscellany"},
    {"label": "D", "body": "homogeneity"}]'::jsonb,
  'D', 'Why D is correct: The colon introduces an explanation. Earlier periods had "an array of styles," but the mid-1900s were "dominated by predictable ''glass boxes.''" Variety gave way to buildings that all looked alike. "Homogeneity" means sameness.

Why the others are wrong
A: "Transcendence" means rising above ordinary limits. Wolfe calls the buildings "predictable," which is a complaint, not praise.
B: "Pragmatism" means a practical approach. Glass boxes might be practical, but the contrast here is between variety and sameness.
C: "Miscellany" means a mixture of different things. That describes the earlier "array of styles," not what replaced it.',
  'published', 'words_in_context');

-- Q35 · The Overcoat
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q35', 'craft_and_structure',
  'The following text is from Nikolai Gogol''s 1842 short story "The Overcoat." Akaky Akakiyevich is an office clerk who lives in a Russian city, and the officials are the people who work in his department.

You must know that Akaky Akakiyevich''s cloak served as an object of ridicule to the officials. They even refused it the noble name of cloak, and called it a cape. In fact, it was of singular make, its collar diminishing year by year to serve to patch its other parts. The patching did not exhibit great skill on the part of the tailor, and was, in fact, baggy and ugly.',
  null,
  'As used in the text, what does the word “great” most nearly mean?',
  'medium', 'OnePrep rates this medium: 91% of its users answer it correctly, in 33s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "Bulky"},
    {"label": "B", "body": "Exaggerated"},
    {"label": "C", "body": "Praiseworthy"},
    {"label": "D", "body": "Oversized"}]'::jsonb,
  'C', 'Why C is correct: "Great" describes the tailor''s skill. The patching "did not exhibit great skill" and was "baggy and ugly," so the work was poor. The kind of skill that is missing is skill worth admiring, or praiseworthy skill.

Why the others are wrong
A: "Bulky" could describe the cloak, but "great" describes the tailor''s skill, and skill cannot be bulky.
B: "Exaggerated" means made to seem larger or better than it is. The text says that the skill was lacking, not overstated.
D: "Oversized" fits the word "baggy," which makes it tempting. But "great" goes with "skill," not with the size of the cloak.',
  'published', 'words_in_context');

-- Q36 · Women in Japanese theater
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q36', 'craft_and_structure',
  'While some of Japan''s ______ theatrical forms, particularly kabuki and noh performances, have mostly deployed male actors, female performers have also been significant in the long histories of these modes. In the 1600s, a dancer named Okuni and her company of female dancers set the template for kabuki routines while touring the Japanese countryside.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 90% of its users answer it correctly, in 19s on average; the middle half of correct answers take 12s to 34s.',
  '[
    {"label": "A", "body": "vexing"},
    {"label": "B", "body": "controversial"},
    {"label": "C", "body": "private"},
    {"label": "D", "body": "traditional"}]'::jsonb,
  'D', 'Why D is correct: The text says that kabuki and noh have "long histories" and gives an example from the 1600s. Art forms practiced for centuries are "traditional."

Why the others are wrong
A: "Vexing" means annoying or puzzling. Nothing in the text says that these performances trouble anyone.
B: "Controversial" means causing public disagreement. The text describes who performed, not a dispute about the art forms.
C: "Private" means not open to the public. Okuni''s company toured the countryside, so the performances were not private.',
  'published', 'words_in_context');

-- Q37 · The Oort Cloud
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q37', 'craft_and_structure',
  'At the edge of our solar system is the Oort Cloud, a vast field of icy and rocky objects. Reaching the inner edge of the Oort Cloud from Earth would take 300 years, and ______ would take even longer. In fact, after entering the Oort Cloud, a space probe would travel for 30,000 years before exiting on the other side.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 44s.',
  '[
    {"label": "A", "body": "motioning towards"},
    {"label": "B", "body": "traveling through"},
    {"label": "C", "body": "learning about"},
    {"label": "D", "body": "selecting"}]'::jsonb,
  'B', 'Why B is correct: The blank names something that takes "even longer" than reaching the Oort Cloud. The next sentence says what it is: after entering, a probe "would travel for 30,000 years before exiting on the other side." Going in one side and out the other is "traveling through."

Why the others are wrong
A: "Motioning towards" means gesturing at something. That would take a moment, not thousands of years.
C: "Learning about" the cloud is never mentioned. The 30,000 years are spent crossing it, not studying it.
D: "Selecting" means choosing. The text describes a journey, not a choice.',
  'published', 'words_in_context');

-- Q38 · The Snow-Storm
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q38', 'craft_and_structure',
  'The following text is adapted from Ralph Waldo Emerson''s 1841 poem "The Snow-Storm."

Announced by all the trumpets of the sky,
Arrives the snow, and, driving o''er the fields,
Seems nowhere to alight: the whited air
Hides hills and woods, the river, and the heaven,
And veils the farm-house at the garden''s end.
The sled and traveler stopped, the courier''s feet
Delayed, all friends shut out, the housemates sit
Around the radiant fireplace, enclosed
In a tumultuous privacy of storm.',
  null,
  'As used in the text, what does the word “stopped” most nearly mean?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 34s on average; the middle half of correct answers take 19s to 56s.',
  '[
    {"label": "A", "body": "Halted"},
    {"label": "B", "body": "Suppressed"},
    {"label": "C", "body": "Defeated"},
    {"label": "D", "body": "Stabilized"}]'::jsonb,
  'A', 'Why A is correct: The snow is so thick that it "hides hills and woods," and it keeps people from getting around: the courier is "delayed" and friends are "shut out." In the same way, the sled and traveler can go no farther. They have "halted."

Why the others are wrong
B: "Suppressed" means held down or kept from being expressed, as with a revolt or a feeling. It does not describe a sled that can no longer move.
C: "Defeated" means beaten in a contest. The storm does get in the traveler''s way, but the lines are about movement ending, not about someone losing.
D: "Stabilized" means made steady. The sled and traveler are not wobbling and then made secure; they are prevented from going on.',
  'published', 'words_in_context');

-- Q39 · Realism in medieval art
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q39', 'craft_and_structure',
  'The idea that the schematic figures of medieval art represent a haphazard "loss" of realistic techniques in anatomic modeling and representation of perspective has been ______ by art historians who specialize in the Middle Ages. Such figures, these specialists argue, achieve new expressive and decorative potential through intentional departures from realism.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 38s on average; the middle half of correct answers take 23s to 1:02.',
  '[
    {"label": "A", "body": "disputed"},
    {"label": "B", "body": "corroborated"},
    {"label": "C", "body": "expounded"},
    {"label": "D", "body": "hyperbolized"}]'::jsonb,
  'A', 'Why A is correct: The idea is that medieval artists lost realistic techniques in a "haphazard," or unplanned, way. The specialists argue the opposite: the departures from realism were "intentional" and achieved something new. They disagree with the idea, so it has been "disputed."

Why the others are wrong
B: "Corroborated" means supported with evidence. The specialists argue against the idea of a haphazard loss.
C: "Expounded" means explained in detail. That suggests that the specialists present the idea as their own, but their view is the opposite one.
D: "Hyperbolized" means exaggerated. The specialists offer a different explanation; they do not overstate this one.',
  'published', 'words_in_context');

-- Q40 · New Criticism
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q40', 'craft_and_structure',
  'Popular from the 1940s onwards, the method of literary analysis variously known as "New Criticism" or "Formalism" avoided sociological and political readings of texts. Instead, it ______ its approach to considerations of technique and "internal" meanings, treating any given text as a closed system.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 69% of its users answer it correctly, in 32s on average; the middle half of correct answers take 21s to 53s.',
  '[
    {"label": "A", "body": "confined"},
    {"label": "B", "body": "obscured"},
    {"label": "C", "body": "questioned"},
    {"label": "D", "body": "erased"}]'::jsonb,
  'A', 'Why A is correct: The method "avoided" social and political readings and treated a text as "a closed system." So it kept its approach within limits: technique and "internal" meanings only. "Confined ... to" means limited to.

Why the others are wrong
B: "Obscured" means hid or made unclear. The text says clearly what the method focused on.
C: "Questioned" means doubted. The text describes what the method did, not doubts that it had about itself.
D: "Erased" means removed completely. The method still had an approach; it was just a narrow one.',
  'published', 'words_in_context');

-- Q43 · Evelina
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q43', 'craft_and_structure',
  'The following text is from Frances Burney''s 1778 novel Evelina, or the History of a Young Lady''s Entrance into the World. Evelina herself is the narrator.

There is something to me half melancholy in writing an account of our last adventures in London. However, as this day is merely appropriated to packing and preparations for our journey, and as I shall shortly have no more adventures to write, I think I may as well complete my town journal at once.',
  null,
  'As used in the text, what does the word “last” most nearly mean?',
  'hard', 'OnePrep rates this hard: 86% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 45s.',
  '[
    {"label": "A", "body": "Concluding"},
    {"label": "B", "body": "Farthest"},
    {"label": "C", "body": "Decisive"},
    {"label": "D", "body": "Remotest"}]'::jsonb,
  'A', 'Why A is correct: Evelina is packing to leave London, will "shortly have no more adventures to write," and wants to "complete" her journal. These adventures are the ones that bring her stay to an end, so "last" means concluding.

Why the others are wrong
B: "Farthest" is about distance. The adventures took place in London, where she has been staying, not in a faraway place.
C: "Decisive" means settling a matter. Nothing says that these adventures decided anything, only that they came at the end.
D: "Remotest" means most distant in place or time. These adventures are recent: she is only now writing them down.',
  'published', 'words_in_context');

-- Q44 · The Living Planet Report
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q44', 'craft_and_structure',
  'When publishing its biennial "Living Planet Report," the World Wildlife Fund seeks to engage readers. Vivid nature photographs ______ the report as a whole, as do powerful poetry selections by writers such as Craig Santos Perez and Joy Harjo.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 66% of its users answer it correctly, in 27s on average; the middle half of correct answers take 17s to 46s.',
  '[
    {"label": "A", "body": "negotiate with"},
    {"label": "B", "body": "measure"},
    {"label": "C", "body": "enliven"},
    {"label": "D", "body": "subsist upon"}]'::jsonb,
  'C', 'Why C is correct: The World Wildlife Fund wants "to engage readers," and the "vivid" photographs and "powerful" poems help it do that. They make the report more lively and interesting, which is what "enliven" means.

Why the others are wrong
A: "Negotiate with" means try to reach an agreement with. Photographs and poems cannot do that with a report.
B: "Measure" means find the size or amount of something. The photographs add interest to the report; they do not measure it.
D: "Subsist upon" means survive on, as an animal does on food. Photographs do not live on a report.',
  'published', 'words_in_context');

-- Q45 · Counters from recycled plastic
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q45', 'craft_and_structure',
  'Interior designer Mat Barnes has found an ingenious use for plastic from discarded kitchen items such as cutting boards and bottle tops: melting the plastic down and ______ this material to create kitchen counter slabs mottled in the vivid blues and whites of the original items.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 90% of its users answer it correctly, in 21s on average; the middle half of correct answers take 14s to 34s.',
  '[
    {"label": "A", "body": "destroying"},
    {"label": "B", "body": "rejecting"},
    {"label": "C", "body": "repurposing"},
    {"label": "D", "body": "describing"}]'::jsonb,
  'C', 'Why C is correct: The text describes an "ingenious use" for discarded plastic: it is melted and made into "kitchen counter slabs." Giving old material a new use is "repurposing" it.

Why the others are wrong
A: "Destroying" the plastic would leave nothing to make counters from. Even its original colors can still be seen in the slabs.
B: "Rejecting" means refusing to use. Barnes does the opposite by finding a use for plastic that others threw away.
D: "Describing" means putting into words. That would not turn melted plastic into counters.',
  'published', 'words_in_context');

-- Q46 · Quartz crystals
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q46', 'craft_and_structure',
  'Present across a large number of devices, quartz crystals are quite ______. In a car alone, engine components, GPS systems, and stereo systems all use quartz crystals in some form.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 16s on average; the middle half of correct answers take 11s to 27s.',
  '[
    {"label": "A", "body": "obscure"},
    {"label": "B", "body": "predictable"},
    {"label": "C", "body": "lively"},
    {"label": "D", "body": "versatile"}]'::jsonb,
  'D', 'Why D is correct: Quartz crystals are found in "a large number of devices," and the car example lists three very different uses: engine components, GPS and stereos. Something that can be used in many ways is "versatile."

Why the others are wrong
A: "Obscure" means little known or hard to notice. The text is about how widely the crystals are used, not about how few people know of them.
B: "Predictable" means easy to know in advance. The examples show a range of uses, not regular behavior.
C: "Lively" means full of energy. It describes people or events, and nothing here says that the crystals are energetic.',
  'published', 'words_in_context');

-- Q47 · Romantic writers and industry
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q47', 'craft_and_structure',
  'Writers associated with the Romantic movement (the late eighteenth to the mid-nineteenth century) frequently ______ industrialization. For example, poet William Blake wrote vividly about the way in which coal-burning factories afflicted England with air pollution.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 23s on average; the middle half of correct answers take 15s to 38s.',
  '[
    {"label": "A", "body": "compounded"},
    {"label": "B", "body": "structured"},
    {"label": "C", "body": "ignored"},
    {"label": "D", "body": "critiqued"}]'::jsonb,
  'D', 'Why D is correct: "For example" means that Blake shows what these writers often did. He wrote that factories "afflicted England with air pollution," which points out a harm caused by industry. To point out faults is to critique.

Why the others are wrong
A: "Compounded" means made worse or added to. The writers wrote about industrialization; they did not increase it.
B: "Structured" means organized or arranged. Writing about pollution is not a way of organizing industry.
C: "Ignored" means paid no attention to. Blake "wrote vividly" about factories, so he clearly did not ignore them.',
  'published', 'words_in_context');

-- Q48 · Finding exoplanets
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q48', 'craft_and_structure',
  'Multiple methods have been developed for observing planets outside our solar system, or "exoplanets," some dependent on direct photographic observation and others ______ more indirect measurements of movement, gravity, and changes in light signatures. The indirect transit method, which traces the shadows of distant exoplanets, has revealed 4125 such planets according to a recent NASA tally.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 92% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 40s.',
  '[
    {"label": "A", "body": "based on"},
    {"label": "B", "body": "fluent in"},
    {"label": "C", "body": "weakened by"},
    {"label": "D", "body": "famous despite"}]'::jsonb,
  'A', 'Why A is correct: The sentence sets up a pair: "some dependent on" photographs "and others ______" indirect measurements. The blank should match "dependent on," and "based on" does.

Why the others are wrong
B: "Fluent in" means able to use a language easily. It describes people, not methods.
C: "Weakened by" would mean that the measurements harm the methods. In fact, the indirect transit method has found thousands of planets.
D: "Famous despite" would mean that the methods are well known even though they use these measurements. The text says nothing about fame, and the measurements are how the methods work.',
  'published', 'words_in_context');

-- Q49 · Bird conservation
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q49', 'craft_and_structure',
  'While large numbers of people enjoy watching birds in the wild, local ______ bird conservation efforts sometimes falls short. Brooke Bateman of the National Audubon Society hopes to change this situation by stimulating greater community involvement in the welfare of bird species.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 34s.',
  '[
    {"label": "A", "body": "engagement in"},
    {"label": "B", "body": "backlash over"},
    {"label": "C", "body": "negation of"},
    {"label": "D", "body": "friendship with"}]'::jsonb,
  'A', 'Why A is correct: Bateman wants to "change this situation" by encouraging "greater community involvement." So what "falls short" now must be involvement, and "engagement in" means the same thing.

Why the others are wrong
B: "Backlash over" means an angry reaction to. If backlash fell short, that would be good for conservation, and Bateman would not need to change it.
C: "Negation of" means denying or canceling out. The problem is that too few people take part, not that people fail to cancel the efforts.
D: "Friendship with" describes a bond between people. People take part in conservation efforts; they are not friends with them.',
  'published', 'words_in_context');

-- Q50 · Termite nests
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q50', 'craft_and_structure',
  'Termites are ______ for their diet of wood fiber, but engineer Chiara Daraio has gravitated to another defining feature of termites—namely, the insects'' hulking nests—as the inspiration for interdisciplinary research. Specifically, Daraio believes that analyzing the structural properties of these asymmetrical nests could help humans to develop custom-made building techniques of their own.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 14s on average; the middle half of correct answers take 9s to 28s.',
  '[
    {"label": "A", "body": "gathered"},
    {"label": "B", "body": "famous"},
    {"label": "C", "body": "disliked"},
    {"label": "D", "body": "misunderstood"}]'::jsonb,
  'B', 'Why B is correct: The nests are called "another defining feature," so the diet of wood fiber must be a defining feature too: something termites are well known for. "Famous" has that meaning.

Why the others are wrong
A: "Gathered" means collected. The text is about what termites are known for, not about anyone collecting them.
C: "Disliked" may be true of termites in houses, but the text gives no opinion of them. "Another defining feature" shows that the diet is simply something they are known for.
D: "Misunderstood" would mean that people are wrong about the diet. Nothing in the text says that.',
  'published', 'words_in_context');

-- Q52 · The Progressive Era
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q52', 'craft_and_structure',
  'The reforms of the Progressive Era changed labor relations, urban life, and the management of natural resources in sweeping ways. Nonetheless, there were ______ in the Progressive project. By many accounts, the important matter of ensuring racial equality was not enough of a priority for these reformers.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 72% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 48s.',
  '[
    {"label": "A", "body": "details"},
    {"label": "B", "body": "lapses"},
    {"label": "C", "body": "inheritances"},
    {"label": "D", "body": "realities"}]'::jsonb,
  'B', 'Why B is correct: "Nonetheless" signals a turn from the achievements to something negative. The last sentence says what it is: racial equality "was not enough of a priority." That is a failure to do something important, or a "lapse."

Why the others are wrong
A: "Details" is neutral. After "Nonetheless," the blank needs a word for a weakness.
C: "Inheritances" are things passed down from earlier people. The text is about what the reformers failed to do, not what they received.
D: "Realities" is too general. It does not show that something was wrong, which the last sentence makes clear.',
  'published', 'words_in_context');

-- Q53 · Ginkgo trees
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q53', 'craft_and_structure',
  'Considered "living fossils" by some observers, ginkgo trees have existed with relatively few modifications for nearly 150 million years. Individual ginkgos also exhibit amazing ______. Some ginkgo trees attain lifespans of over a thousand years, placing these trees among the longest-living organisms present today.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 20s on average; the middle half of correct answers take 14s to 30s.',
  '[
    {"label": "A", "body": "intellect"},
    {"label": "B", "body": "mobility"},
    {"label": "C", "body": "longevity"},
    {"label": "D", "body": "patience"}]'::jsonb,
  'C', 'Why C is correct: The next sentence explains what is amazing: some trees reach "lifespans of over a thousand years" and are "among the longest-living organisms." "Longevity" means long life.

Why the others are wrong
A: "Intellect" means the ability to think. The text is about how long the trees live.
B: "Mobility" means the ability to move. Nothing in the text is about movement.
D: "Patience" is a human quality of waiting calmly. Living a long time is not the same as being patient.',
  'published', 'words_in_context');

-- Q54 · Publish or perish
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q54', 'craft_and_structure',
  'Some nationwide systems for funding and promoting scholarly research have been criticized for a "publish or perish" mentality that rewards ______ writers regardless of the quality or impact of their output. Hoping to mitigate excesses of this sort, the South African government revised its research subsidy approach with the 2015 Research Outputs Policy in an attempt to foster more selective scholarly projects.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 42% of its users answer it correctly, in 39s on average; the middle half of correct answers take 24s to 1:03.',
  '[
    {"label": "A", "body": "controversial"},
    {"label": "B", "body": "prolific"},
    {"label": "C", "body": "inclusive"},
    {"label": "D", "body": "steadfast"}]'::jsonb,
  'B', 'Why B is correct: A "publish or perish" system rewards publishing as much as possible, "regardless of the quality." The policy tried to reduce these "excesses" and encourage "more selective" work. So the writers being rewarded are the ones who produce a lot: "prolific" writers.

Why the others are wrong
A: "Controversial" means causing disagreement. The systems are criticized, but the writers they reward are not described as controversial.
C: "Inclusive" means open to everyone. It may look like the opposite of "selective," but here the contrast is between publishing a great deal and choosing projects carefully.
D: "Steadfast" means loyal or firm. The problem described is the amount of writing, not how committed the writers are.',
  'published', 'words_in_context');

-- Q55 · Leonardo's small output
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q55', 'craft_and_structure',
  'Leonardo da Vinci''s accomplishments as a painter are of world-historical importance but rest upon a group of works that—at only 17 surviving works, by some estimates—______ the idea that the volume of an artist''s output does not need to correlate with the scope or magnitude of that artist''s importance. More prolific artists of da Vinci''s generation, today, are after all forgotten.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 42s on average; the middle half of correct answers take 27s to 1:05.',
  '[
    {"label": "A", "body": "repudiates"},
    {"label": "B", "body": "precedes"},
    {"label": "C", "body": "emanates from"},
    {"label": "D", "body": "attests to"}]'::jsonb,
  'D', 'Why D is correct: The idea is that an artist does not need a large output to be important. Leonardo has "only 17 surviving works" but is of "world-historical importance," so his works are evidence for that idea. "Attests to" means shows to be true.

Why the others are wrong
A: "Repudiates" means rejects. It is easy to pick if you miss the word "not" in "does not need to correlate." Leonardo''s case supports this idea.
B: "Precedes" means comes before. The text uses the works as evidence for an idea; it does not say which came first.
C: "Emanates from" means comes out of. The paintings did not come from an idea about output and importance.',
  'published', 'words_in_context');

-- Q56 · Misattributed paintings
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q56', 'craft_and_structure',
  'Misidentification of paintings by women from the 1600s is not an ______ phenomenon. A 2022 paper by M.G. Ritchie identifies Judith Leyster, Clara Peeters, and Rachel Ruysch as three painters from the 1600s whose paintings were misattributed—and these three are representative of a much broader trend.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 69% of its users answer it correctly, in 22s on average; the middle half of correct answers take 12s to 41s.',
  '[
    {"label": "A", "body": "artistic"},
    {"label": "B", "body": "isolated"},
    {"label": "C", "body": "irritating"},
    {"label": "D", "body": "academic"}]'::jsonb,
  'B', 'Why B is correct: The three painters are "representative of a much broader trend," so this kind of mistake happened often. The sentence says what the phenomenon is not, and it is not "isolated," meaning rare or happening only once.

Why the others are wrong
A: "Artistic" is connected to the topic, but the last sentence is about how common the problem is. Saying that it is not artistic would not fit with that.
C: "Irritating" means annoying. The text does not discuss how anyone feels about the mistakes.
D: "Academic" means related to study. The example comes from a paper, but the point is that the problem is widespread.',
  'published', 'words_in_context');

-- Q57 · Sherpas and oxygen
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q57', 'craft_and_structure',
  'How do Sherpas, Nepal''s famed climbers, scale intimidating mountain peaks and carry unwieldy knapsacks without losing energy? Physiologist Andrew Murray and his colleagues have a possible explanation for these ______. In Murray''s hypothesis, Sherpas process oxygen with astounding efficiency—leading to increased endurance and muscle performance.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 23s on average; the middle half of correct answers take 14s to 39s.',
  '[
    {"label": "A", "body": "awards"},
    {"label": "B", "body": "problems"},
    {"label": "C", "body": "feats"},
    {"label": "D", "body": "symbols"}]'::jsonb,
  'C', 'Why C is correct: "These" points back to the first sentence: climbing "intimidating mountain peaks" with heavy loads "without losing energy." Those are impressive achievements, or "feats."

Why the others are wrong
A: "Awards" are prizes. The first sentence describes things that Sherpas do, not prizes they receive.
B: "Problems" are difficulties. The text presents these abilities as impressive, not as something that has gone wrong.
D: "Symbols" stand for something else. Climbing and carrying are real actions that Murray is trying to explain.',
  'published', 'words_in_context');

-- Q58 · Actor-Network Theory
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q58', 'craft_and_structure',
  'Much work in sociology prioritizes how people respond to other individuals or groups. Actor-Network Theory sets forth a somewhat different ______: the reactions of humans in the presence of nonhuman objects (tools, buildings, and technologies) provide an interesting basis for the social sciences.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 18s on average; the middle half of correct answers take 11s to 34s.',
  '[
    {"label": "A", "body": "texture"},
    {"label": "B", "body": "flaw"},
    {"label": "C", "body": "principle"},
    {"label": "D", "body": "service"}]'::jsonb,
  'C', 'Why C is correct: The words after the colon explain the blank. They state a basic idea: that human reactions to objects are a good "basis for the social sciences." A basic idea that a theory "sets forth" is a "principle."

Why the others are wrong
A: "Texture" is how something feels or looks on the surface. What follows the colon is an idea.
B: "Flaw" means a fault. The idea is called "interesting," and nothing suggests that it is a mistake.
D: "Service" means help or work done for others. The words after the colon state a belief, not something done for anyone.',
  'published', 'words_in_context');

-- Q59 · Rachel
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q59', 'craft_and_structure',
  'The following text is from Angelina Weld Grimké''s 1916 text Rachel: A Play in Three Acts.

RACHEL: It''s quite a climb up to our flat, don''t you think?
STRONG: Why, no! It didn''t strike me so. I''m not old enough yet to mind stairs.
RACHEL (nervously): Oh! I didn''t mean that you are old! Anyone can see you are quite young, that is, of course, not too young, but— [Strong laughs quietly.] There! I don''t blame you for laughing. I''m always clumsy just like that.',
  null,
  'As used in the text, what does the word “strike” most nearly mean?',
  'hard', 'OnePrep rates this hard: 43% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 51s.',
  '[
    {"label": "A", "body": "Impress"},
    {"label": "B", "body": "Assail"},
    {"label": "C", "body": "Spurn"},
    {"label": "D", "body": "Propel"}]'::jsonb,
  'A', 'Why A is correct: Rachel asks whether Strong thinks that the stairs are "quite a climb." Strong says no: "It didn''t strike me so." This means that the climb did not seem that way to Strong. To "impress" someone in this sense is to have an effect on their mind, or to give them an impression.

Why the others are wrong
B: "Assail" means attack. It fits "strike" when it means hit, but here the subject is an opinion about some stairs.
C: "Spurn" means reject with scorn. The climb cannot reject Strong, and the conversation is friendly.
D: "Propel" means push forward. Strong is saying how the climb seemed, not what moved them up the stairs.',
  'published', 'words_in_context');

-- Q60 · Cellular glue
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q60', 'craft_and_structure',
  'Cells in the human body can be either closely or loosely bonded to one another: tightly compacted muscle cells exemplify strong bonding, while looser bonding is evident in blood cells. ______ to these differences, scientists from the University of California, San Francisco, have developed a glue-like healing agent that can be adjusted to connect different cell types based on the nature—loose, close, or intermediate—of the initial bond.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 34s on average; the middle half of correct answers take 23s to 53s.',
  '[
    {"label": "A", "body": "Regressing"},
    {"label": "B", "body": "Oblivious"},
    {"label": "C", "body": "Attuned"},
    {"label": "D", "body": "Subservient"}]'::jsonb,
  'C', 'Why C is correct: The healing agent "can be adjusted" to match loose, close or intermediate bonds. The scientists must have paid close attention to "these differences" to design it that way. "Attuned to" means aware of and responsive to.

Why the others are wrong
A: "Regressing" means going back to an earlier or worse state. The scientists have made something new.
B: "Oblivious" means unaware. The agent is designed around the differences, so the scientists clearly knew about them.
D: "Subservient" means obedient, like a servant. The scientists take the differences into account, but they do not take orders from them.',
  'published', 'words_in_context');

-- Q62 · Brook Farm
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q62', 'craft_and_structure',
  'Organized in Massachusetts in the 1840s, Brook Farm was a short-lived experiment in communal living. Nonetheless, the collective had a few notable ______—including New England authors Margaret Fuller and Nathaniel Hawthorne, the latter serving as a director of finance.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 33s on average; the middle half of correct answers take 21s to 53s.',
  '[
    {"label": "A", "body": "historians"},
    {"label": "B", "body": "manipulators"},
    {"label": "C", "body": "proponents"},
    {"label": "D", "body": "detractors"}]'::jsonb,
  'C', 'Why C is correct: "Nonetheless" sets up a contrast: the experiment did not last, but it did have well-known people connected with it. One of them even served as a director, so the blank needs a word for people who supported the community. "Proponents" are supporters.

Why the others are wrong
A: "Historians" study and write about the past. The authors named were involved with Brook Farm while it existed.
B: "Manipulators" control others in a dishonest way. Nothing in the text suggests that the authors did this.
D: "Detractors" are critics, the opposite of what is needed. A critic would be unlikely to serve as a director of the community.',
  'published', 'words_in_context');

-- Q63 · On Recollection
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q63', 'craft_and_structure',
  'This text is adapted from Phillis Wheatley''s 1771 poem "On Recollection."

Now eighteen years their destin''d course have run,
In fast succession round the central sun.
How did the follies of that period pass
Unnotic''d, but behold them writ in brass!',
  null,
  'As used in the text, what does the word “run” most nearly mean?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 21s on average; the middle half of correct answers take 12s to 36s.',
  '[
    {"label": "A", "body": "Fled"},
    {"label": "B", "body": "Completed"},
    {"label": "C", "body": "Processed"},
    {"label": "D", "body": "Attempted"}]'::jsonb,
  'B', 'Why B is correct: What has "run" is a "course," and it belongs to "eighteen years." The next lines look back on "that period" as something finished. When years have run their course, they have gone all the way to the end, so "run" means "completed."

Why the others are wrong
A: "Fled" means escaped. It fits "run" when someone is getting away, but the years are following a "destin''d course," not escaping.
C: "Processed" means dealt with step by step. Years do not process a course.
D: "Attempted" means tried. The eighteen years are already over, so the course was finished, not just tried.',
  'published', 'words_in_context');

-- Q64 · Pragmatist philosophers
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q64', 'craft_and_structure',
  'Largely based in the United States, pragmatist philosophers showed less interest in abstract reasoning than in the values of specific actions. Both academics who valued real-world outcomes and social reformers such as Jane Addams ______ the pragmatist emphasis on measurable goals.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 31s on average; the middle half of correct answers take 19s to 51s.',
  '[
    {"label": "A", "body": "prioritized"},
    {"label": "B", "body": "transferred"},
    {"label": "C", "body": "excused"},
    {"label": "D", "body": "finalized"}]'::jsonb,
  'A', 'Why A is correct: The academics "valued real-world outcomes," and the reformers worked for change in society. Both groups would treat "measurable goals" as important. "Prioritized" means gave special importance to.

Why the others are wrong
B: "Transferred" means moved from one place to another. The text does not say that the emphasis was passed to anyone else.
C: "Excused" means forgave. These people agreed with the emphasis, so there was nothing to forgive.
D: "Finalized" means finished or made official. The text is about what the groups cared about, not about completing something.',
  'published', 'words_in_context');

-- Q65 · A Smiling Demon of Notre Dame
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q65', 'craft_and_structure',
  'The following text is adapted from Sophie Jewett''s 1896 poem "A Smiling Demon of Notre Dame." This poem describes one of the stone figures, or gargoyles, positioned on the outside of Notre Dame cathedral in Paris.

Quiet as are the quiet skies
He watches where the city lies
Floating in vision clear or dim
Through sun or rain beneath his eyes;
Her songs, her laughter, and her cries
Hour after hour drift up to him.
Her days of glory or disgrace
He watches with unchanging face.',
  null,
  'As used in the text, what does the word “vision” most nearly mean?',
  'medium', 'OnePrep rates this medium: 48% of its users answer it correctly, in 36s on average; the middle half of correct answers take 21s to 59s.',
  '[
    {"label": "A", "body": "Foresight"},
    {"label": "B", "body": "Inspiration"},
    {"label": "C", "body": "Perspective"},
    {"label": "D", "body": "Fantasy"}]'::jsonb,
  'C', 'Why C is correct: The figure "watches" the city, which lies "beneath his eyes" and looks "clear or dim" depending on "sun or rain." So "vision" is about what he sees from his high place on the cathedral. Of the choices, only "perspective," or view, has that meaning.

Why the others are wrong
A: "Foresight" means knowing or planning for the future. The figure is watching the city as it is now.
B: "Inspiration" means a sudden creative idea. The lines are about seeing, not about having ideas.
D: "Fantasy" is something imagined. The city is real, and it looks clear or dim because of the weather.',
  'published', 'words_in_context');

-- Q66 · Women-operated farms
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q66', 'craft_and_structure',
  'A few forms of agriculture recently ______ sales by women-operated farms in the US but had a much smaller presence among the farms themselves. Farms specializing in poultry, specialty crops, grains and oilseeds, or dairy made 72 percent of these sales, according to 2007 statistics. Still, they were only 21 percent of the farms operated by women.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 17s on average; the middle half of correct answers take 11s to 29s.',
  '[
    {"label": "A", "body": "dominated"},
    {"label": "B", "body": "exaggerated"},
    {"label": "C", "body": "rejected"},
    {"label": "D", "body": "founded"}]'::jsonb,
  'A', 'Why A is correct: "But" sets up a contrast with "a much smaller presence," so the blank needs a word for a very large role. The figure of "72 percent of these sales" confirms it. "Dominated" means had the largest or most powerful part in.

Why the others are wrong
B: "Exaggerated" means made something seem bigger than it is. The text reports the sales figure as a fact.
C: "Rejected" means refused. These farms made most of the sales, so they did not refuse them.
D: "Founded" means started or established. The text is about the share of sales, not about who began something.',
  'published', 'words_in_context');

-- Q67 · The San Rosario Ranch
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q67', 'craft_and_structure',
  'This text is adapted from Maud Howe''s 1884 novel The San Rosario Ranch.

The week''s visit at the Shallops'' slipped quickly away, each pleasant day passing too hastily into to-morrow, Millicent thought. The ordering of each day had something of a routine, beginning invariably with a gallop on horseback.',
  null,
  'As used in the text, what does the word “ordering” most nearly mean?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 23s on average; the middle half of correct answers take 14s to 36s.',
  '[
    {"label": "A", "body": "Intimidation"},
    {"label": "B", "body": "Dominance"},
    {"label": "C", "body": "Building"},
    {"label": "D", "body": "Structure"}]'::jsonb,
  'D', 'Why D is correct: The "ordering" of the day is like "a routine," and it always begins the same way, "with a gallop on horseback." So the word refers to how the parts of the day are arranged: its "structure."

Why the others are wrong
A: "Intimidation" means frightening someone. The days are "pleasant," and no one is being threatened.
B: "Dominance" means power over others. It is linked to giving orders, but here "ordering" is about the plan of the day.
C: "Building" can be a word for a structure, but it means putting something up. The days are arranged in a pattern, not constructed.',
  'published', 'words_in_context');

-- Q68 · The Gold Brick
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q68', 'craft_and_structure',
  'The following text is from Ann S. Stephens''s 1866 novel The Gold Brick. In this excerpt, the action takes place on a ship recently under the charge of Captain Mason.

Thrasher, who was the commander now, sat in his cabin at breakfast. He held in one hand a cup of coffee which seemed to have excited his disfavor, for setting it on the table and dashing the spoon so angrily into the coffee that it scattered the drops all around, he called out, "Come here, you brat."

Paul, the little boy whom Captain Mason had saved, came reluctantly forward, his black eyes heavy with fear.',
  null,
  'As used in the text, what does the word “scattered” most nearly mean?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 44s.',
  '[
    {"label": "A", "body": "Dispersed"},
    {"label": "B", "body": "Separated"},
    {"label": "C", "body": "Banished"},
    {"label": "D", "body": "Interspersed"}]'::jsonb,
  'A', 'Why A is correct: Thrasher pushes the spoon "so angrily into the coffee" that drops go "all around." The drops fly out in different directions. "Dispersed" means spread out over an area.

Why the others are wrong
B: "Separated" means moved apart or divided. It is close, but it does not show the drops being thrown over a wide area.
C: "Banished" means sent away as a punishment. That happens to people, not to drops of coffee.
D: "Interspersed" means placed here and there among other things. The drops are splashed about by accident, not mixed in with something else.',
  'published', 'words_in_context');

-- Q69 · Typing in Nahuatl
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q69', 'craft_and_structure',
  'Would you like to try typing a paragraph in Nahuatl, the language of the Aztecs? If so, the organization SIL has created software called Keyman that would ______ a project of this sort. The "digital keyboards" available from Keyman enable document creation in 2,500 languages—including Nahuatl.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 20s on average; the middle half of correct answers take 14s to 32s.',
  '[
    {"label": "A", "body": "facilitate"},
    {"label": "B", "body": "imagine"},
    {"label": "C", "body": "enforce"},
    {"label": "D", "body": "mimic"}]'::jsonb,
  'A', 'Why A is correct: The last sentence says that the keyboards "enable document creation" in Nahuatl. So the software would make the typing project possible or easier. "Facilitate" means make easier.

Why the others are wrong
B: "Imagine" means picture in the mind. The software gives practical help; it does not picture a project.
C: "Enforce" means make people obey. The reader is being offered a choice ("Would you like to try"), not forced.
D: "Mimic" means copy or imitate. The keyboards help someone type a real paragraph; they do not imitate one.',
  'published', 'words_in_context');

-- Q70 · Children's Prattle
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q70', 'craft_and_structure',
  'This text is adapted from Hans Christian Andersen''s 1859 short story "Children''s Prattle." Here, the narrator of the story is describing a hardworking and prospering merchant.

Clever as he was, he had also a heart; but there was less said of his heart than of his money. All descriptions of people visited at the merchant''s house, well born, as well as intellectual, and some who possessed neither of these recommendations.',
  null,
  'As used in the text, what does the word “descriptions” most nearly mean?',
  'easy', 'OnePrep rates this easy: 58% of its users answer it correctly, in 25s on average; the middle half of correct answers take 15s to 44s.',
  '[
    {"label": "A", "body": "Portrayals"},
    {"label": "B", "body": "Types"},
    {"label": "C", "body": "Reports"},
    {"label": "D", "body": "Specifications"}]'::jsonb,
  'B', 'Why B is correct: The sentence goes on to list different visitors: people who were "well born," people who were "intellectual," and people who were neither. These are kinds of people, so "all descriptions of people" means all "types" of people.

Why the others are wrong
A: "Portrayals" are pictures of someone in words or art. It is the everyday sense of "descriptions," but portrayals could not visit a house.
C: "Reports" are accounts of something. The visitors were real people, not accounts of people.
D: "Specifications" are exact details or requirements. The sentence lists groups of guests, not details of a plan.',
  'published', 'words_in_context');

-- Q71 · Undersea cables
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q71', 'craft_and_structure',
  'Early communications by telegram and telephone relied on undersea cables that were, in theory, susceptible to various ______. An anchor dropped on a cable could disrupt the flow of information. So could a burst of gas from an undersea vent. In practice, such occurrences were rare.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 94% of its users answer it correctly, in 17s on average; the middle half of correct answers take 11s to 29s.',
  '[
    {"label": "A", "body": "risks"},
    {"label": "B", "body": "benefits"},
    {"label": "C", "body": "victories"},
    {"label": "D", "body": "examinations"}]'::jsonb,
  'A', 'Why A is correct: The next two sentences give examples: a dropped anchor or a burst of gas "could disrupt the flow of information." These are possible dangers, or "risks."

Why the others are wrong
B: "Benefits" are good effects. An anchor landing on a cable would cause harm.
C: "Victories" are wins. Nobody is competing in the text.
D: "Examinations" are tests or inspections. The examples describe accidents, not checks on the cables.',
  'published', 'words_in_context');

-- Q72 · Shirley Graham Du Bois
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q72', 'craft_and_structure',
  'Shirley Graham Du Bois, a versatile African American writer and political activist, achieved a series of ______ "firsts" in the course of her long career, becoming (in 1932) the first Black woman to compose and debut an opera in the United States and later (in 1965) the director of Ghana''s first broadcast television network.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 34s.',
  '[
    {"label": "A", "body": "protracted"},
    {"label": "B", "body": "historic"},
    {"label": "C", "body": "sporadic"},
    {"label": "D", "body": "tenacious"}]'::jsonb,
  'B', 'Why B is correct: The blank describes "firsts," and the examples show how important they were: the first Black woman to compose and debut an opera in the United States, and the director of a country''s first television network. Events that are important in history are "historic."

Why the others are wrong
A: "Protracted" means lasting longer than expected. Her career was long, but the blank describes the "firsts," and nothing says that they dragged on.
C: "Sporadic" means happening at irregular times. The two dates are far apart, but the examples stress how important the "firsts" were, not how often they came.
D: "Tenacious" means refusing to give up. It could describe a person, but not a "first."',
  'published', 'words_in_context');

-- Q73 · Choctaw stickball
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q73', 'craft_and_structure',
  'The game of stickball—which bears some resemblance to lacrosse but is played without protective padding—has been a ______ of Choctaw Native American culture for centuries, serving initially as a means of resolving social disputes and evolving into a much-anticipated sporting event at the annual Choctaw Indian Fair of the present day.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 18s on average; the middle half of correct answers take 12s to 30s.',
  '[
    {"label": "A", "body": "puzzle"},
    {"label": "B", "body": "burden"},
    {"label": "C", "body": "signature"},
    {"label": "D", "body": "document"}]'::jsonb,
  'C', 'Why C is correct: Stickball has been part of Choctaw culture "for centuries," first as a way to settle disputes and now as a "much-anticipated" event. So it is a feature that people strongly connect with the culture. A "signature" can mean a special feature that identifies someone or something.

Why the others are wrong
A: A "puzzle" is something hard to understand. The text explains clearly what the game has been used for.
B: A "burden" is a heavy load or a cause of worry. The game was useful in the past and is "much-anticipated" today.
D: A "document" is a written record. Stickball is a game, not a piece of writing.',
  'published', 'words_in_context');

-- Q74 · Tapestry production
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q74', 'craft_and_structure',
  'Different centers of tapestry production ______ throughout Europe in the early sixteenth century. In Belgium, the city of Brussels became prominent for these woven images. Other cities notable for tapestry creation were spread throughout France and Italy.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 95% of its users answer it correctly, in 18s on average; the middle half of correct answers take 12s to 27s.',
  '[
    {"label": "A", "body": "collapsed"},
    {"label": "B", "body": "reacted"},
    {"label": "C", "body": "arose"},
    {"label": "D", "body": "reversed"}]'::jsonb,
  'C', 'Why C is correct: The next sentences give examples of the centers: Brussels "became prominent," and other notable cities were "spread throughout France and Italy." So centers were appearing in different places. "Arose" means came into being.

Why the others are wrong
A: "Collapsed" means failed suddenly. That is the opposite of a city that "became prominent."
B: "Reacted" means responded to something. The text does not name anything that the centers were responding to.
D: "Reversed" means turned back or changed to the opposite. The text describes growth, not a change of direction.',
  'published', 'words_in_context');

-- Q76 · Fanny Herself
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q76', 'craft_and_structure',
  'The following text is from Edna Ferber''s 1917 novel Fanny Herself.

Molly Brandeis had never lost her trick of chatting with customers, or listening to them, whenever she had a moment''s time. People used to drop in, and perch themselves on one of the stools near the big glowing base burner and talk to Mrs. Brandeis. It was incredible, the secrets they revealed.',
  null,
  'As used in the text, what does the phrase “trick of” most nearly mean?',
  'easy', 'OnePrep rates this easy: 92% of its users answer it correctly, in 19s on average; the middle half of correct answers take 11s to 34s.',
  '[
    {"label": "A", "body": "Disguise for"},
    {"label": "B", "body": "Dishonesty about"},
    {"label": "C", "body": "Talent for"},
    {"label": "D", "body": "Joke about"}]'::jsonb,
  'C', 'Why C is correct: People liked to sit down and talk to Mrs. Brandeis, and they even told her their "secrets." This shows that she was good at chatting and listening. Here a "trick of" doing something is a skill, so "talent for" fits.

Why the others are wrong
A: A "disguise" hides who someone is. Mrs. Brandeis talks openly with her customers.
B: "Dishonesty about" uses the idea of a trick as a lie. People trust her with secrets, and nothing suggests that she deceives them.
D: "Joke about" uses the idea of a trick as a prank. The text describes friendly conversation, not making fun of it.',
  'published', 'words_in_context');

-- Q77 · Tickless Time
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q77', 'craft_and_structure',
  'The following text is from Susan Glaspell''s 1918 play Tickless Time. Ian has recently finished constructing a sundial, much to the delight of Eloise.

ELOISE: Then the sun-dial''s really finished—and working right! After all these weeks! Oh, Ian! [Embraces him]
IAN: It''s good to get it right after all those mistakes. [With vision.] Why, Eloise, getting this right has been a symbol of man''s whole search for truth—the discovery and correction of error—the mind compelled to conform step by step to astronomical fact—to truth.',
  null,
  'As used in the text, what does the word “mistakes” most nearly mean?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 27s on average; the middle half of correct answers take 17s to 45s.',
  '[
    {"label": "A", "body": "Illusions"},
    {"label": "B", "body": "Setbacks"},
    {"label": "C", "body": "Misidentifications"},
    {"label": "D", "body": "Fancies"}]'::jsonb,
  'B', 'Why B is correct: The sundial is "working right" only "after all these weeks," and Ian speaks of "the discovery and correction of error." So the "mistakes" are things that went wrong and slowed the work before he succeeded. "Setbacks" are problems that delay progress.

Why the others are wrong
A: "Illusions" are false ideas or things that only seem real. Ian is talking about real problems in building the sundial.
C: "Misidentifications" are cases of taking one thing or person for another. That is one kind of mistake, but nothing in the text was wrongly identified.
D: "Fancies" are things imagined or wished for. Ian had to correct errors in his work, not give up daydreams.',
  'published', 'words_in_context');

-- Q78 · Hainan gibbon
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q78', 'craft_and_structure',
  'Some, but not all, species of Asian primates proliferate at present. Populations of various macaque monkeys are currently in the hundreds of thousands. In contrast, the Hainan Gibbon (Nomascus hainanus) is now ______: only 45 or so of these primates exist in the wild.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 96% of its users answer it correctly, in 22s on average; the middle half of correct answers take 15s to 39s.',
  '[
    {"label": "A", "body": "unexplainable"},
    {"label": "B", "body": "interesting"},
    {"label": "C", "body": "rare"},
    {"label": "D", "body": "luxurious"}]'::jsonb,
  'C', 'Why C is correct: "In contrast" separates the gibbon from macaques, which number "in the hundreds of thousands." The words after the colon give the reason: "only 45 or so" are left in the wild. An animal with so few left is "rare."

Why the others are wrong
A: "Unexplainable" means impossible to explain. The text gives a population figure; it does not say that anything is a mystery.
B: "Interesting" may be true, but it does not contrast with a large population, and the number 45 does not explain it.
D: "Luxurious" means rich and comfortable. It does not describe how many animals there are.',
  'published', 'words_in_context');

-- Q79 · Redonda
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q79', 'craft_and_structure',
  'Redonda, a small island in the Caribbean, was a ______ for lizards and waterbirds until invasive species, particularly rats inadvertently introduced during guano mining, disrupted its ecosystem. Efforts by the Environmental Awareness Group (EAG) of Antigua were instrumental in removing 6000 rats from the island, restoring Redonda''s native vegetation and thus drawing back the bird species that once frequented the island.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 76% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 32s.',
  '[
    {"label": "A", "body": "facility"},
    {"label": "B", "body": "mediator"},
    {"label": "C", "body": "displacement"},
    {"label": "D", "body": "haven"}]'::jsonb,
  'D', 'Why D is correct: Lizards and waterbirds did well on the island "until" invasive species "disrupted its ecosystem," and the birds came back once the rats were gone. So the island was at first a safe place for them. A "haven" is a safe place.

Why the others are wrong
A: A "facility" is a building or place set up for a purpose. Redonda is a natural island, and nobody built it for the animals.
B: A "mediator" helps two sides reach an agreement. An island cannot do this.
C: "Displacement" means being forced out of a place. That is closer to what happened after the rats came, not before.',
  'published', 'words_in_context');

-- Q80 · The Pound Era
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q80', 'craft_and_structure',
  'In writing The Pound Era, literary critic Hugh Kenner assigned poet and essayist Ezra Pound a central role in the development of early 20th century literature, ______ Pound''s eminent contemporaries Gertrude Stein and T.S. Eliot to positions that, though by no means negligible, were definitely secondary in this account of creative influence.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 50s on average; the middle half of correct answers take 32s to 1:16.',
  '[
    {"label": "A", "body": "promoting"},
    {"label": "B", "body": "relegating"},
    {"label": "C", "body": "equating"},
    {"label": "D", "body": "disseminating"}]'::jsonb,
  'B', 'Why B is correct: Kenner gives Pound "a central role," while Stein and Eliot are put in positions that are "definitely secondary." The blank needs a word for moving someone to a less important place. "Relegating" means exactly this, and it is often followed by "to."

Why the others are wrong
A: "Promoting" means raising to a higher position. Stein and Eliot are placed below Pound.
C: "Equating" means treating as equal. The text says that the positions were not equal: one was "central" and the others "secondary."
D: "Disseminating" means spreading widely, as with information. It does not describe ranking writers.',
  'published', 'words_in_context');

-- Q81 · The Travellers' Tour
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q81', 'craft_and_structure',
  'The boardgame The Travellers'' Tour Through the United States was first sold around 1822. Players would spin a top-like piece called a tetotum to determine some of the moves in the game. Still, the gameplay was not entirely ______: the tetotum worked by chance, yet individual players had to exhibit knowledge of American geography to win.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 27s on average; the middle half of correct answers take 17s to 45s.',
  '[
    {"label": "A", "body": "interesting"},
    {"label": "B", "body": "useful"},
    {"label": "C", "body": "random"},
    {"label": "D", "body": "isolated"}]'::jsonb,
  'C', 'Why C is correct: The words after the colon explain the blank. The tetotum "worked by chance," "yet" players also needed "knowledge of American geography." So the game was partly luck, but not only luck. "Random" means decided by chance.

Why the others are wrong
A: "Interesting" does not match the explanation, which is about chance and knowledge, not about how enjoyable the game was.
B: "Useful" means helpful. The text does not judge whether the game was helpful; it explains how players won.
D: "Isolated" means separate or alone. The explanation says nothing about being cut off from others.',
  'published', 'words_in_context');

-- Q82 · The Secret of Chimneys
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q82', 'craft_and_structure',
  'This text is adapted from Agatha Christie''s 1925 novel The Secret of Chimneys. Here, a detective named Monsieur Lemoine is describing one of his recent investigations.

Presently I became aware that someone was moving about in this room. I could see the flash of a torch now and again. I tried the middle window and found it unlatched. Whether the man had entered that way earlier, or whether he had left it so as a blind in case he was disturbed, I do not know.',
  null,
  'As used in the text, what does the word “tried” most nearly mean?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 19s on average; the middle half of correct answers take 11s to 34s.',
  '[
    {"label": "A", "body": "Practiced"},
    {"label": "B", "body": "Tired out"},
    {"label": "C", "body": "Inspected"},
    {"label": "D", "body": "Accused"}]'::jsonb,
  'C', 'Why C is correct: As a result of what he did, Lemoine "found it unlatched." He tested the window to see whether it was locked. "Inspected," which means checked carefully, is the closest choice.

Why the others are wrong
A: "Practiced" means did something again and again to improve. Lemoine checks the window once.
B: "Tired out" means made very weary. A window cannot become tired.
D: "Accused" is linked to trying a person in court. Here the thing being "tried" is a window.',
  'published', 'words_in_context');

-- Q83 · In the Land of the Free
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q83', 'craft_and_structure',
  'The following text is from Sui Sin Far''s 1909 short story "In the Land of the Free." Lae Choo is preparing a meal for her husband, Hom Hing.

A fragrant dish of chicken and bamboo shoots was awaiting Hom Hing. Not for one moment had Lae Choo paused to rest during the morning hours; her activity had been ceaseless. Every now and again, however, she had raised her eyes to the gilded clock on the curiously carved mantelpiece.',
  null,
  'As used in the text, what does the word “ceaseless” most nearly mean?',
  'easy', 'OnePrep rates this easy: 66% of its users answer it correctly, in 31s on average; the middle half of correct answers take 19s to 48s.',
  '[
    {"label": "A", "body": "Permanent"},
    {"label": "B", "body": "Continuous"},
    {"label": "C", "body": "Eternal"},
    {"label": "D", "body": "Muddled"}]'::jsonb,
  'B', 'Why B is correct: The first half of the sentence explains the word: "Not for one moment" did Lae Choo pause "during the morning hours." Her work went on without a break. "Continuous" means without stopping.

Why the others are wrong
A: "Permanent" means lasting for all time. Her activity went on through one morning, not forever.
C: "Eternal" means without beginning or end. It is far too strong for a morning of housework.
D: "Muddled" means confused. The text says that she was busy, not that she was disorganized.',
  'published', 'words_in_context');

-- Q84 · Unrest in Russia
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q84', 'craft_and_structure',
  'Within the last 150 years of Russian history, problems in foreign affairs have led to ______ within Russia itself. For instance, as Russia headed toward defeat in the 1904–1905 Russo-Japanese War, domestic protests broke out in the Russian metropolis of St. Petersburg.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 21s on average; the middle half of correct answers take 12s to 36s.',
  '[
    {"label": "A", "body": "explanations"},
    {"label": "B", "body": "arrivals"},
    {"label": "C", "body": "unrest"},
    {"label": "D", "body": "regularity"}]'::jsonb,
  'C', 'Why C is correct: "For instance" introduces an example of what the blank names. In the example, trouble in a foreign war is linked to "domestic protests." Public anger and protest inside a country are called "unrest."

Why the others are wrong
A: "Explanations" are statements that make something clear. Protests are not explanations.
B: "Arrivals" are people or things coming to a place. The example is about protests, not about anyone coming to Russia.
D: "Regularity" means order or a steady pattern. Protests that "broke out" are the opposite.',
  'published', 'words_in_context');

-- Q85 · Boron arsenide
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q85', 'craft_and_structure',
  'Engineer Yongjie Hu and colleagues have discovered an exception to the classic physics principle that an increase in pressure will increase the speed at which heat is transmitted through a conductor: under higher pressures, boron arsenide transmits heat at lower speeds. So far, Hu''s research is ______ this one conductor, but other substances could act similarly.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 36s on average; the middle half of correct answers take 23s to 58s.',
  '[
    {"label": "A", "body": "compliant with"},
    {"label": "B", "body": "pressured by"},
    {"label": "C", "body": "latent within"},
    {"label": "D", "body": "particular to"}]'::jsonb,
  'D', 'Why D is correct: "But other substances could act similarly" is a contrast with the first half of the sentence. So far, the finding is about "this one conductor" only. "Particular to" means limited to or specific to.

Why the others are wrong
A: "Compliant with" means obeying a rule or request. Research does not obey a conductor.
B: "Pressured by" means pushed or forced by. It repeats a word from the topic, but a conductor does not put pressure on research.
C: "Latent within" means present but hidden inside. The research is not hidden inside boron arsenide; it is about that substance.',
  'published', 'words_in_context');

-- Q86 · Elena Ferrante
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q86', 'craft_and_structure',
  'Critically acclaimed yet remarkably careful about concealing her identity, the Italian writer known by the pseudonym Elena Ferrante has ______ anonymity and intrigue. This self-effacing strategy is complicated by the fact that Ferrante''s largest project, the four-volume Neapolitan Novels saga, is an intimate psychological study that tempts readers to find parallels between Ferrante and her first-person protagonist.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 33s on average; the middle half of correct answers take 20s to 53s.',
  '[
    {"label": "A", "body": "cultivated"},
    {"label": "B", "body": "renounced"},
    {"label": "C", "body": "evaded"},
    {"label": "D", "body": "survived"}]'::jsonb,
  'A', 'Why A is correct: Ferrante is "remarkably careful about concealing her identity," and the text calls this a "strategy." So she has built up her anonymity on purpose. "Cultivated" means developed with care.

Why the others are wrong
B: "Renounced" means gave up. She has kept her anonymity, not given it up.
C: "Evaded" means avoided. She avoids being identified, but the blank is about "anonymity," which she wants.
D: "Survived" means lived through something difficult. Her anonymity is a chosen "strategy," not a hardship.',
  'published', 'words_in_context');

-- Q87 · Seamus Heaney
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q87', 'craft_and_structure',
  'Breaking from a tendency of Irish authors to be immensely critical of life in Ireland itself, poet Seamus Heaney instead depicted his home culture with ______ in poems such as "Digging" and "Alphabets." These compositions suggest an appreciation for Irish rural life while registering the cosmopolitan Heaney''s sense of unease when returning to his roots.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 45% of its users answer it correctly, in 35s on average; the middle half of correct answers take 23s to 55s.',
  '[
    {"label": "A", "body": "ambivalence"},
    {"label": "B", "body": "recrimination"},
    {"label": "C", "body": "exasperation"},
    {"label": "D", "body": "flattery"}]'::jsonb,
  'A', 'Why A is correct: The last sentence gives two opposite feelings: "an appreciation for Irish rural life" and a "sense of unease" on returning to it. Having mixed feelings about something is "ambivalence."

Why the others are wrong
B: "Recrimination" means blaming or accusing. Heaney is "breaking from" very critical writers, and he shows appreciation.
C: "Exasperation" means strong annoyance. It leaves out the "appreciation" in the poems.
D: "Flattery" is too much praise, often insincere. It leaves out the "unease."',
  'published', 'words_in_context');

-- Q88 · Baseball umpires
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q88', 'craft_and_structure',
  'Replacing baseball umpires with digital tracking systems is now technologically possible and would remove a human element of ______ from baseball games. For American historian Rayvon Fouché, who has written extensively about the role of umpires, the question is whether baseball leagues even want to embrace this precision—whether eliminating the subjectivity of a human official calling balls and strikes would go against baseball''s core traditions.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 27s on average; the middle half of correct answers take 16s to 47s.',
  '[
    {"label": "A", "body": "viability"},
    {"label": "B", "body": "introspection"},
    {"label": "C", "body": "fallibility"},
    {"label": "D", "body": "meticulousness"}]'::jsonb,
  'C', 'Why C is correct: Digital systems would bring "precision" and remove "the subjectivity of a human official." So the blank names something human that is the opposite of precise. "Fallibility" means the possibility of making mistakes.

Why the others are wrong
A: "Viability" means the ability to work or succeed. The new systems are the thing described as "possible," and the text does not say that human umpires bring this quality.
B: "Introspection" means examining your own thoughts and feelings. Umpires judge pitches, not themselves.
D: "Meticulousness" means great care over details. That is close to "precision," which the digital systems would add, not remove.',
  'published', 'words_in_context');

-- Q89 · Patterns
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q89', 'craft_and_structure',
  'The following text is adapted from Amy Lowell''s 1915 poem "Patterns."

I walk down the patterned garden paths
In my stiff, brocaded gown.
With my powdered hair and jewelled fan,
I too am a rare
Pattern. As I wander down
The garden paths.
My dress is richly figured,
And the train
Makes a pink and silver stain
On the gravel.',
  null,
  'As used in the text, what does the word “rare” most nearly mean?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 45s.',
  '[
    {"label": "A", "body": "Exquisite"},
    {"label": "B", "body": "Unlikely"},
    {"label": "C", "body": "Sparse"},
    {"label": "D", "body": "Esoteric"}]'::jsonb,
  'A', 'Why A is correct: The speaker lists fine details: a "brocaded gown," a "jewelled fan," and a dress that is "richly figured." When she calls herself a "rare / Pattern," she means that she looks unusually fine and beautiful. "Exquisite" has this meaning.

Why the others are wrong
B: "Unlikely" means not expected to happen. The speaker is describing how she looks, not how probable something is.
C: "Sparse" means thinly spread or few. Her clothes are rich and full of detail.
D: "Esoteric" means understood by only a few people. Nothing in the lines suggests that her appearance is hard to understand.',
  'published', 'words_in_context');

-- Q90 · Saladin Ahmed
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q90', 'craft_and_structure',
  'Saladin Ahmed, a well-recognized writer of fantasy, has also ______ another, somewhat adjacent genre: comic books. The same skill at building suspenseful narratives that has served him well in the novel Throne of the Crescent Moon has contributed to his career as a respected Marvel Comics storyteller.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 19s on average; the middle half of correct answers take 12s to 33s.',
  '[
    {"label": "A", "body": "varied within"},
    {"label": "B", "body": "digressed about"},
    {"label": "C", "body": "excelled in"},
    {"label": "D", "body": "recoiled from"}]'::jsonb,
  'C', 'Why C is correct: "Also" shows that Ahmed has done well in a second genre, not only in fantasy. The next sentence confirms it by calling him "a respected Marvel Comics storyteller." "Excelled in" means did very well in.

Why the others are wrong
A: "Varied within" means changed inside one thing. The text is about his success in a new genre, not about changes in his style.
B: "Digressed about" means wandered off the topic. Comic books are part of his career, not a side remark.
D: "Recoiled from" means pulled away in fear or disgust. He has built a career in comics.',
  'published', 'words_in_context');

-- Q91 · Social media and brand loyalty
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q91', 'craft_and_structure',
  'With their 2021 analysis of social media users in Albania and Turkey, business scholars Marsela Thanasi-Boçe, Omar Ali, and Ayse Begum Ersoy ______ assessment of the practical outcomes of social media marketing and evaluation of cultural contexts. More social media engagement translates to more intense brand loyalty—but whether a user comes from a "collectivist" culture can temper this correlation.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 55% of its users answer it correctly, in 43s on average; the middle half of correct answers take 26s to 1:07.',
  '[
    {"label": "A", "body": "ameliorated"},
    {"label": "B", "body": "relegated"},
    {"label": "C", "body": "excluded"},
    {"label": "D", "body": "paired"}]'::jsonb,
  'D', 'Why D is correct: The blank is followed by two things joined by "and": "assessment of the practical outcomes" and "evaluation of cultural contexts." The last sentence reports a result about both, brand loyalty and "collectivist" culture. So the scholars put the two together, or "paired" them.

Why the others are wrong
A: "Ameliorated" means made something bad better. The text does not say that earlier assessment was poor and needed fixing.
B: "Relegated" means moved to a less important place. Both parts matter in the results.
C: "Excluded" means left out. The last sentence shows that both parts were included.',
  'published', 'words_in_context');

-- Q92 · At the Aquarium
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q92', 'craft_and_structure',
  'The following text is adapted from Max Eastman''s 1918 poem "At the Aquarium."

Serene the silver fishes glide,
Stern-lipped, and pale, and wonder-eyed;
As through the agéd deeps of ocean,
They glide with wan and wavy motion.
They have no pathway where they go,
They flow like water to and fro.
They watch with never winking eyes,
They watch with staring, cold surprise,
The level people in the air.',
  null,
  'As used in the text, what does the word “flow” most nearly mean?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 41s.',
  '[
    {"label": "A", "body": "Improvise"},
    {"label": "B", "body": "Spread"},
    {"label": "C", "body": "Move"},
    {"label": "D", "body": "Change"}]'::jsonb,
  'C', 'Why C is correct: The fish "glide" with a "wavy motion," and they go "to and fro." All of these words describe how they travel through the water. So "flow" means "move."

Why the others are wrong
A: "Improvise" means make something up without planning. The fish have "no pathway," but the line describes smooth motion, not invention.
B: "Spread" means cover a wider area. Water can do this, but the fish go back and forth.
D: "Change" means become different. The fish stay the same; only their position is different.',
  'published', 'words_in_context');

-- Q93 · The Panther
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q93', 'craft_and_structure',
  'The following text is adapted from Rainer Maria Rilke''s 1903 poem "The Panther."

His weary glance, from passing by the bars,
Has grown into a dazed and vacant stare;
It seems to him there are a thousand bars
And out beyond those bars the empty air.',
  null,
  'As used in the text, what does the word “weary” most nearly mean?',
  'easy', 'OnePrep rates this easy: 80% of its users answer it correctly, in 29s on average; the middle half of correct answers take 15s to 53s.',
  '[
    {"label": "A", "body": "Tired"},
    {"label": "B", "body": "Overused"},
    {"label": "C", "body": "Popularized"},
    {"label": "D", "body": "Sleeping"}]'::jsonb,
  'A', 'Why A is correct: The panther has passed the bars so many times that his glance is now "dazed and vacant." He is worn out by seeing the same thing again and again. "Weary" means "tired."

Why the others are wrong
B: "Overused" describes something used too often, such as a phrase. The word here describes how the panther looks and feels.
C: "Popularized" means made well known or well liked. It has nothing to do with an animal''s glance.
D: "Sleeping" goes too far. The panther is staring, so his eyes are open.',
  'published', 'words_in_context');

-- Q94 · Boethius
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q94', 'craft_and_structure',
  'By most accounts, the philosopher Boethius was born around the time of the fall of the Roman Empire. This remarkable thinker endeavored to ______ classical knowledge, making it possible to pass the achievements of Rome and Greece on to later generations in manuscript form.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 18s on average; the middle half of correct answers take 11s to 31s.',
  '[
    {"label": "A", "body": "quarrel with"},
    {"label": "B", "body": "denounce"},
    {"label": "C", "body": "suspend"},
    {"label": "D", "body": "preserve"}]'::jsonb,
  'D', 'Why D is correct: The words after the blank give the result: the achievements of Rome and Greece could be passed "on to later generations." For that to happen, the knowledge had to be kept safe. "Preserve" means keep something from being lost.

Why the others are wrong
A: "Quarrel with" means argue against. Arguing with classical knowledge would not pass it on.
B: "Denounce" means strongly criticize in public. The text says that he helped to save this knowledge.
C: "Suspend" means stop for a time. Stopping the knowledge would keep it from later generations.',
  'published', 'words_in_context');

-- Q95 · The Red Feathers
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q95', 'craft_and_structure',
  'The following text is adapted from A.A. Milne''s 1917 drama The Red Feathers.

DAUGHTER: I want so much that I shall never have.
MOTHER: Well, so do we all.
DAUGHTER (impatiently): Oh, why does nothing ever happen? We sit here all day, and we sing or do our embroidery, and we go to bed, and the next day we get up and do the same things over again, and so it goes on. Mother, is that all there is in the world?',
  null,
  'As used in the text, what does the phrase “goes on” most nearly mean?',
  'medium', 'OnePrep rates this medium: 88% of its users answer it correctly, in 27s on average; the middle half of correct answers take 18s to 40s.',
  '[
    {"label": "A", "body": "Commences"},
    {"label": "B", "body": "Proceeds"},
    {"label": "C", "body": "Broadens"},
    {"label": "D", "body": "Emerges"}]'::jsonb,
  'B', 'Why B is correct: The daughter lists a routine that repeats: they do "the same things over again" each day. "So it goes on" means that life continues in this same way. "Proceeds" means continues or moves along.

Why the others are wrong
A: "Commences" means begins. The routine began long ago, and her complaint is that it does not stop.
C: "Broadens" means becomes wider. Her life stays the same, and she complains that "nothing ever happen[s]."
D: "Emerges" means comes into view or appears. The routine is old and familiar, not something new.',
  'published', 'words_in_context');

-- Q96 · Friction experiments
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q96', 'craft_and_structure',
  'Standard classroom demonstrations of the physics behind friction tend to ______ direct applications of perpendicular force: surfaces, instead, are configured to merely slip past one another. Not so, however, for new experiments by Liang Peng, Thibault Roch, and colleagues. These researchers are preoccupied with how pressing a sliding surface downward creates points of concentrated tension—dubbed "asperities"—along with overall frictional force.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 41s on average; the middle half of correct answers take 23s to 1:06.',
  '[
    {"label": "A", "body": "enervate"},
    {"label": "B", "body": "ameliorate"},
    {"label": "C", "body": "eschew"},
    {"label": "D", "body": "condone"}]'::jsonb,
  'C', 'Why C is correct: "Instead" and "merely" show that classroom demonstrations leave out perpendicular force: the surfaces only "slip past one another." "Not so" then introduces researchers who do press the surface downward. "Eschew" means deliberately avoid.

Why the others are wrong
A: "Enervate" means weaken or drain of energy. The demonstrations do not weaken a downward force; they do not use one.
B: "Ameliorate" means make something bad better. Nothing suggests that perpendicular force is a problem to be improved.
D: "Condone" means accept or allow something, often something wrong. That is nearly the opposite of what "instead" signals.',
  'published', 'words_in_context');

-- Q97 · Cathleen Ni Houlihan
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q97', 'craft_and_structure',
  'The following text is from W.B. Yeats and Lady Gregory''s 1902 play Cathleen Ni Houlihan. Bridget and Peter are preparing for the wedding of Michael, their son.

BRIDGET: Come over here, Peter, and look at Michael''s wedding-clothes.
PETER [shifts his chair to table]: Those are grand clothes, indeed.
BRIDGET: You hadn''t clothes like that when you married me, and no coat to put on of a Sunday any more than any other day.
PETER: That is true, indeed. We never thought a son of our own would be wearing a suit of that sort for his wedding, or have so good a place to bring a wife to.',
  null,
  'As used in the text, what does the word “thought” most nearly mean?',
  'easy', 'OnePrep rates this easy: 92% of its users answer it correctly, in 24s on average; the middle half of correct answers take 14s to 40s.',
  '[
    {"label": "A", "body": "Evoked"},
    {"label": "B", "body": "Debated"},
    {"label": "C", "body": "Discovered"},
    {"label": "D", "body": "Believed"}]'::jsonb,
  'D', 'Why D is correct: Peter had no fine clothes at his own wedding. He says that he and Bridget "never thought" their son would have such a suit, so they did not expect it to happen. Here "thought" means "believed."

Why the others are wrong
A: "Evoked" means brought a feeling or memory to mind. Peter is talking about what they expected.
B: "Debated" means discussed different sides. Nothing suggests that the couple argued about their son''s clothes.
C: "Discovered" means found out. They have in fact now found out that he has a fine suit, so "never discovered" does not fit.',
  'published', 'words_in_context');

-- Q98 · Fungi and warmer winters
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q98', 'craft_and_structure',
  'Biologists Stephanie Kivlin, Aimee Classen, and Lara A. Souza investigated how arbuscular mycorrhizal fungi systems ______ warmer winters. Generally, these fungi—which benefit the root systems of plants—experience lower growth rates in the spring after winter warming.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 94% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 35s.',
  '[
    {"label": "A", "body": "respond to"},
    {"label": "B", "body": "analyze"},
    {"label": "C", "body": "turn from"},
    {"label": "D", "body": "inspect"}]'::jsonb,
  'A', 'Why A is correct: The second sentence gives the finding: after a warm winter, the fungi grow more slowly in spring. That is a reaction to the warming. "Respond to" means react to.

Why the others are wrong
B: "Analyze" means study in detail. The biologists do this, but the blank describes what the fungi do.
C: "Turn from" means move away from or reject. The fungi cannot avoid the weather, and the text says that it affects them.
D: "Inspect" means look at closely. Fungi do not examine winters.',
  'published', 'words_in_context');

-- Q99 · Space junk
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q99', 'craft_and_structure',
  'Astronomy professor Chris Impey has ______ some of the different items classified, at least loosely, as "space junk." The debris on the moon includes everything from single-use rocket boosters to golf balls, while nearly 23,000 cast-off items that are four inches long or larger can be found orbiting Earth, along with "items discarded by astronauts such as a glove, a wrench and a toothbrush," as Impey notes.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 23s on average; the middle half of correct answers take 13s to 40s.',
  '[
    {"label": "A", "body": "honored"},
    {"label": "B", "body": "rejected"},
    {"label": "C", "body": "varied"},
    {"label": "D", "body": "cataloged"}]'::jsonb,
  'D', 'Why D is correct: The second sentence is a list of space junk that Impey has described, from rocket boosters to a toothbrush. "Cataloged" means listed or recorded items in an organized way.

Why the others are wrong
A: "Honored" means showed great respect for. The items are "junk," and the text only lists them.
B: "Rejected" means refused to accept. Impey notes these items; he does not refuse them.
C: "Varied" means changed or made different. The items are varied, but Impey did not change them.',
  'published', 'words_in_context');

-- Q100 · A Sicilian Romance
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q100', 'craft_and_structure',
  'The following text is from Ann Radcliffe''s 1790 novel A Sicilian Romance. In this portion of the text, a young noblewoman named Julia is attending a festival.

Julia seemed the magic queen of the place. Her heart dilated with pleasure, and diffused over her features an expression of pure and complacent delight. A generous, frank, and exalted sentiment sparkled in her eyes, and animated her manner.',
  null,
  'As used in the text, what does the word “sentiment” most nearly mean?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 25s on average; the middle half of correct answers take 16s to 39s.',
  '[
    {"label": "A", "body": "Ideology"},
    {"label": "B", "body": "Feeling"},
    {"label": "C", "body": "Persuasion"},
    {"label": "D", "body": "Pity"}]'::jsonb,
  'B', 'Why B is correct: The text describes Julia''s emotions: her heart is full of "pleasure," and her face shows "delight." The "sentiment" that "sparkled in her eyes" is part of this happiness. So it means "feeling."

Why the others are wrong
A: "Ideology" is a system of political or social ideas. The passage is about her mood, not her beliefs.
C: "Persuasion" means convincing someone, or a set of beliefs. Julia is not trying to convince anyone.
D: "Pity" is sorrow for someone who suffers. The mood here is joyful.',
  'published', 'words_in_context');

-- Q101 · Anne Carnein
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q101', 'craft_and_structure',
  'German artist Anne Carnein brings forth three-dimensional creations that are ______ of different natural forms. Some of her works resemble mushrooms with legs and claws; others, though more identifiable as flowers, have tendrils that recall either roots or thin tentacles. Combining such aspects of nature is central to her work.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 37s.',
  '[
    {"label": "A", "body": "corrections"},
    {"label": "B", "body": "sanctuaries"},
    {"label": "C", "body": "hybrids"},
    {"label": "D", "body": "mockeries"}]'::jsonb,
  'C', 'Why C is correct: The examples mix different living things: mushrooms with "legs and claws," and flowers with parts like "tentacles." The last sentence says that "combining such aspects of nature" is central. Things made by combining different kinds are "hybrids."

Why the others are wrong
A: "Corrections" are changes that fix mistakes. The text does not say that natural forms are wrong.
B: "Sanctuaries" are safe places. Her works mix natural forms; they do not shelter them.
D: "Mockeries" are insulting imitations. Nothing in the text suggests that she is making fun of nature.',
  'published', 'words_in_context');

-- Q102 · Capybara fur
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q102', 'craft_and_structure',
  'From a distance, a capybara''s fur appears to be soft and downy. However, ______ from nearby reveals that the coat of this large rodent is in fact made up of tough, straw-like bristles.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 94% of its users answer it correctly, in 22s on average; the middle half of correct answers take 12s to 43s.',
  '[
    {"label": "A", "body": "a dialogue"},
    {"label": "B", "body": "an approval"},
    {"label": "C", "body": "a donation"},
    {"label": "D", "body": "an inspection"}]'::jsonb,
  'D', 'Why D is correct: "However" contrasts how the fur looks "from a distance" with what is seen "from nearby." What reveals the bristles is a close look. "An inspection" is a careful look at something.

Why the others are wrong
A: "A dialogue" is a conversation. Talking would not reveal what the fur is like.
B: "An approval" is permission or a good opinion. It does not show anyone what the coat is made of.
C: "A donation" is a gift. Nothing is being given here.',
  'published', 'words_in_context');

-- Q103 · The Singer Chooses the Songs of the Wind
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q103', 'craft_and_structure',
  'The following text is from Helen Gray Cone''s 1919 poem "The Singer Chooses the Songs of the Wind."

Henceforth I will sing no songs
But the songs that are fluent, irregular, swift, unguided:
I will turn no tunes but the tunes of the winds and the waters.
I know that the song of the bird is remembered, it changes not;
And I know that the song of the wind is unremembered;
But it stirs the ground of the heart while the song is a-singing,
And it flows from a vaster source than the song of the bird.',
  null,
  'As used in the text, what does the word “fluent” most nearly mean?',
  'medium', 'OnePrep rates this medium: 46% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 51s.',
  '[
    {"label": "A", "body": "Practiced"},
    {"label": "B", "body": "Wordy"},
    {"label": "C", "body": "Spontaneous"},
    {"label": "D", "body": "Continuous"}]'::jsonb,
  'C', 'Why C is correct: "Fluent" is in a list with "irregular, swift, unguided," and these songs are like "the winds and the waters." They follow no plan and are unlike the bird''s song, which "changes not." So "fluent" means flowing freely and naturally, or "spontaneous."

Why the others are wrong
A: "Practiced" means skilled through repetition. That fits the bird''s unchanging song, not one that is "unguided."
B: "Wordy" means using too many words. The songs are compared to wind and water, which have no words.
D: "Continuous" means without a break. This is tempting because water flows, but "irregular" suggests that the songs are not steady and unbroken.',
  'published', 'words_in_context');

-- Q104 · Heartbreak House
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q104', 'craft_and_structure',
  'The following text is from George Bernard Shaw''s 1919 play Heartbreak House.

MRS HUSHABYE: And so your poor father had to go into business. Hasn''t he succeeded in it?
ELLIE: He always used to say he could succeed if he only had some capital. He fought his way along, to keep a roof over our heads and bring us up well; but it was always a struggle: always the same difficulty of not having capital enough. I don''t know how to describe it to you.
MRS HUSHABYE: Poor Ellie!',
  null,
  'As used in the text, what does the word “keep” most nearly mean?',
  'easy', 'OnePrep rates this easy: 96% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 32s.',
  '[
    {"label": "A", "body": "Lock"},
    {"label": "B", "body": "Maintain"},
    {"label": "C", "body": "Clutch"},
    {"label": "D", "body": "Separate"}]'::jsonb,
  'B', 'Why B is correct: Ellie''s father "fought his way along" so that his family would always have a home. To "keep a roof over our heads" is to go on providing a place to live. Here "keep" means "maintain."

Why the others are wrong
A: "Lock" means fasten or shut. The father is providing a home, not closing one.
C: "Clutch" means hold tightly in the hand. The roof stands for a home, not an object that he holds.
D: "Separate" means move apart. He wanted his family to go on having a home, not to be apart from it.',
  'published', 'words_in_context');

-- Q105 · Odilon Barrot
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q105', 'craft_and_structure',
  'The following text is from Victor Hugo''s 1849 short character sketch "Odilon Barrot," a depiction of a politician who addressed the National Assembly of France.

[Barrot''s] delivery, which is slow at first, gradually becomes animated, as do his thoughts. But in becoming animated his speech becomes hoarse and his thoughts cloudy. Hence a certain hesitation among his hearers, some being unable to catch what he says, the others not understanding.',
  null,
  'As used in the text, what does the word “catch” most nearly mean?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 32s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "Ensnare"},
    {"label": "B", "body": "Procure"},
    {"label": "C", "body": "Discern"},
    {"label": "D", "body": "Fascinate"}]'::jsonb,
  'C', 'Why C is correct: Barrot has two problems, and each affects some listeners. His "speech becomes hoarse," so some cannot make out his words. His thoughts become "cloudy," so others do not understand. To "catch what he says" is to hear it clearly, and "discern" means make out or detect.

Why the others are wrong
A: "Ensnare" means trap. Listeners are trying to hear words, not to trap them.
B: "Procure" means obtain, often with effort. It is used for getting goods or services, not for hearing speech.
D: "Fascinate" means interest strongly. A speaker may fascinate listeners, but listeners do not fascinate "what he says."',
  'published', 'words_in_context');

-- Q106 · Revolutionary War sculptures
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q106', 'craft_and_structure',
  'When commissioning art to commemorate the heroes of the Revolutionary War, the US government enlisted the talents of European sculptors. ______ motivated this approach: in the late eighteenth century, the best-trained artists hailed from Europe. Resorting to talented sculptors from France, for instance, resulted in efficient, high-quality art.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 64% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 53s.',
  '[
    {"label": "A", "body": "Practicality"},
    {"label": "B", "body": "Rebellion"},
    {"label": "C", "body": "Bravery"},
    {"label": "D", "body": "Randomness"}]'::jsonb,
  'A', 'Why A is correct: The words after the colon give the reason for the choice: Europe had "the best-trained artists." The result was "efficient, high-quality art." Choosing what works best is "practicality."

Why the others are wrong
B: "Rebellion" fits the war itself, but it does not explain why the government chose European sculptors.
C: "Bravery" fits the heroes in the art. The blank is about the reason for hiring certain artists.
D: "Randomness" means having no plan or reason. The text gives a clear reason after the colon.',
  'published', 'words_in_context');

-- Q107 · Thermoregulation
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q107', 'craft_and_structure',
  'Many animals engage in thermoregulation (the process of maintaining a stable body temperature) while remaining ______. With little in common, beyond the fact that little or no movement is involved, strategies like wallowing in water and basking in the sun contribute to thermoregulation.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 19s on average; the middle half of correct answers take 12s to 34s.',
  '[
    {"label": "A", "body": "reduced"},
    {"label": "B", "body": "stationary"},
    {"label": "C", "body": "hypothetical"},
    {"label": "D", "body": "satisfied"}]'::jsonb,
  'B', 'Why B is correct: The second sentence says that these strategies share one thing: "little or no movement is involved." So the animals stay still. "Stationary" means not moving.

Why the others are wrong
A: "Reduced" means made smaller. The movement is small, but the animals themselves are not made smaller.
C: "Hypothetical" means imagined or supposed. These are real animals using real strategies.
D: "Satisfied" means pleased or content. The text describes how much the animals move, not how they feel.',
  'published', 'words_in_context');

-- Q108 · Bag bans
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q108', 'craft_and_structure',
  'Governments that have banned single-use plastic bags from grocery stores do not always ______ similar rules to other food-related businesses. States known to restrict paper grocery bag use still allow restaurants to provide paper carry-out bags for customers, for instance.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 75% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 36s.',
  '[
    {"label": "A", "body": "reduce"},
    {"label": "B", "body": "rephrase"},
    {"label": "C", "body": "extend"},
    {"label": "D", "body": "transplant"}]'::jsonb,
  'C', 'Why C is correct: The example shows that grocery stores face a limit on paper bags but restaurants do not. So the rules are not always applied more widely. To "extend" rules to other businesses is to make the rules cover them too.

Why the others are wrong
A: "Reduce" means make smaller. The text is about which businesses the rules cover, and "reduce similar rules to other businesses" makes no sense.
B: "Rephrase" means say in different words. The issue is who must follow the rules, not how they are worded.
D: "Transplant" means move from one place to another. The rules would still apply to grocery stores, so they would not be moved.',
  'published', 'words_in_context');

-- Q109 · Inca Empire
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q109', 'craft_and_structure',
  'At the peak of its power, the Inca Empire ______ a vast territory across western South America—exerting a profound influence on culture and commerce in what would later become parts of Ecuador, Peru, Bolivia, Argentina, and Chile.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 22s on average; the middle half of correct answers take 12s to 39s.',
  '[
    {"label": "A", "body": "partitioned"},
    {"label": "B", "body": "spanned"},
    {"label": "C", "body": "overpowered"},
    {"label": "D", "body": "surveyed"}]'::jsonb,
  'B', 'Why B is correct: The list of five modern countries shows how far the empire reached "across western South America." "Spanned" means stretched across.

Why the others are wrong
A: "Partitioned" means divided into parts. The text describes one large empire, not land being split up.
C: "Overpowered" means defeated by greater strength. This is tempting because of "power," but people or armies are overpowered. The sentence is about how much land the empire covered.
D: "Surveyed" means looked over or measured. The empire had "a profound influence" on this land, so it did more than look at it.',
  'published', 'words_in_context');

-- Q110 · Nok Culture
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q110', 'craft_and_structure',
  'Nok Culture, a civilizational group known to have thrived in Western Africa before 200 CE, appears, on the basis of recent excavations, to have devised smelting technologies so effective that this group ______ an expected progression from stone to bronze to iron tools. From working in stone, Nok artisans moved directly to iron.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 75% of its users answer it correctly, in 32s on average; the middle half of correct answers take 21s to 48s.',
  '[
    {"label": "A", "body": "bypassed"},
    {"label": "B", "body": "countermanded"},
    {"label": "C", "body": "outwitted"},
    {"label": "D", "body": "prefigured"}]'::jsonb,
  'A', 'Why A is correct: The expected order is stone, then bronze, then iron. The last sentence says that Nok artisans went from stone to iron, so they skipped the bronze stage. "Bypassed" means went around or skipped.

Why the others are wrong
B: "Countermanded" means canceled an order or command. The progression is a usual pattern, not a command.
C: "Outwitted" means defeated by being clever. Only a person or an opponent can be outwitted, not a series of stages.
D: "Prefigured" means showed in advance that something would come. The Nok did not follow this pattern, so they were not an early sign of it.',
  'published', 'words_in_context');

-- Q111 · Older farmers and start-up costs
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q111', 'craft_and_structure',
  'Agriculture today is dominated by older, ______ farmers, for reasons inherent in the field itself. For researchers at Mississippi State University, the relatively advanced average age of most farmers (57.5 in the United States) hinges on the significant costs of building a functional farm. Younger people interested in farming often do not have the savings needed to get started in the career.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 23s on average; the middle half of correct answers take 13s to 36s.',
  '[
    {"label": "A", "body": "obstinate"},
    {"label": "B", "body": "versatile"},
    {"label": "C", "body": "established"},
    {"label": "D", "body": "protective"}]'::jsonb,
  'C', 'Why C is correct: The text contrasts two groups: younger people who cannot afford to get started, and the older farmers who dominate the field. If the barrier is the cost of building a farm, the people who dominate must be those who have already built one. "Established" means settled and secure in a position, which is exactly that contrast.

Why the others are wrong
A: "Obstinate" means stubborn. The text explains the farmers'' age by costs, not by a refusal to change or step aside.
B: "Versatile" means able to do many different things. Nothing in the text describes a range of skills.
D: "Protective" means inclined to guard something. The text never says older farmers are guarding the field from newcomers; money keeps younger people out.',
  'published', 'words_in_context');

-- Q112 · When to do background research
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q112', 'craft_and_structure',
  'Some guidelines for performing science experiments ______ performing background research after a research question itself has been formulated. Yet sometimes, the contrary advice is given. Background research, as a first step, can help students to discover intriguing research questions.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 22s on average; the middle half of correct answers take 13s to 44s.',
  '[
    {"label": "A", "body": "recommend"},
    {"label": "B", "body": "renounce"},
    {"label": "C", "body": "exaggerate"},
    {"label": "D", "body": "decorate"}]'::jsonb,
  'A', 'Why A is correct: "The contrary advice" tells us that the first sentence also gives advice. The opposite advice is to do background research first, so these guidelines must advise doing it after the question is formed. "Recommend" means advise.

Why the others are wrong
B: "Renounce" means give up or reject. If the guidelines rejected doing the research after the question, then doing it first would not be "the contrary advice."
C: "Exaggerate" means overstate. Guidelines tell people what to do; the text does not say they overstate anything.
D: "Decorate" means make more attractive, which makes no sense with "performing background research."',
  'published', 'words_in_context');

-- Q113 · Jules Verne and the Moon
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q113', 'craft_and_structure',
  'Science fiction speculations sometimes resemble actual ______. For instance, Jules Verne envisioned human exploration of the Moon in his 1865 book From the Earth to the Moon. The actual feat took place in 1969, when US astronauts triumphantly reached the Moon itself.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 36s.',
  '[
    {"label": "A", "body": "facilities"},
    {"label": "B", "body": "questions"},
    {"label": "C", "body": "breakthroughs"},
    {"label": "D", "body": "implements"}]'::jsonb,
  'C', 'Why C is correct: The example pairs an imagined event with a real one: Verne pictured people exploring the Moon, and astronauts later did it. The text calls the real event a "feat" achieved "triumphantly," so the blank needs a word for a major achievement. "Breakthroughs" fits.

Why the others are wrong
A: "Facilities" are buildings or equipment provided for a purpose. The example is about an achievement, not a place.
B: "Questions" are things asked. The Moon landing was something accomplished, not something asked.
D: "Implements" are tools. The text compares Verne''s idea with an event, not with a tool.',
  'published', 'words_in_context');

-- Q114 · The edge of the heliosphere
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q114', 'craft_and_structure',
  'Scientists have yet to mark the complete ______ of the heliosphere. This region of the universe is defined as the Sun''s area of influence, but Sarah Spitzer of the University of Michigan explains that the heliosphere''s extent is still undefined. Even its shape has not been fully determined.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 31s.',
  '[
    {"label": "A", "body": "disagreements"},
    {"label": "B", "body": "boundaries"},
    {"label": "C", "body": "achievements"},
    {"label": "D", "body": "liberties"}]'::jsonb,
  'B', 'Why B is correct: The next sentences explain what is still unknown: the heliosphere''s "extent" and its "shape." Both depend on where the region ends, so what scientists have not yet marked is its "boundaries," or outer limits.

Why the others are wrong
A: "Disagreements" are differences of opinion. A region of space does not have opinions, and the text is about size and shape.
C: "Achievements" are things accomplished, which does not describe a feature of a region.
D: "Liberties" are freedoms, which have nothing to do with extent or shape.',
  'published', 'words_in_context');

-- Q115 · Zelia Nuttall's first finds
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q115', 'craft_and_structure',
  'The work of 19th-century historian and ethnographer Zelia Nuttall was central to mapping the culture of the ancient Aztecs, including their calendar, language, commercial networks, and religious practices. Ultimately sweeping in extent, Nuttall''s inquiries nonetheless had rather ______ and unexpected beginnings in her discovery of a few terra-cotta figurines at an archaeological dig site.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 26% of its users answer it correctly, in 48s on average; the middle half of correct answers take 30s to 1:13.',
  '[
    {"label": "A", "body": "minute"},
    {"label": "B", "body": "inconsequential"},
    {"label": "C", "body": "chaotic"},
    {"label": "D", "body": "outrageous"}]'::jsonb,
  'A', 'Why A is correct: "Nonetheless" sets up a contrast with "sweeping in extent," so the blank needs a word for something very small. "A few terra-cotta figurines" confirms it. Here "minute" (pronounced my-NOOT) is an adjective meaning tiny.

Why the others are wrong
B: "Inconsequential" means unimportant. The figurines led to a major body of work, so the beginnings were small but did matter.
C: "Chaotic" means disordered. The contrast is between large and small, and nothing suggests confusion.
D: "Outrageous" means shocking. Finding a few figurines is unexpected, but the text gives no sign that it was shocking.',
  'published', 'words_in_context');

-- Q116 · Phosphine on Venus
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q116', 'craft_and_structure',
  'Astronomer Jane Greaves and her team detected phosphine within Venus''s atmosphere in 2020. In some scenarios, phosphine signals the presence of life. Greaves and team, however, ______ reading too much into the discovery: phosphine in no way guarantees life on Venus.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 62% of its users answer it correctly, in 30s on average; the middle half of correct answers take 18s to 50s.',
  '[
    {"label": "A", "body": "neglected"},
    {"label": "B", "body": "warned against"},
    {"label": "C", "body": "wondered about"},
    {"label": "D", "body": "encouraged"}]'::jsonb,
  'B', 'Why B is correct: "However" turns away from the idea that phosphine signals life, and the words after the colon give the team''s reason: phosphine "in no way guarantees" life. The team was therefore cautioning people not to read too much into the find, so "warned against" fits.

Why the others are wrong
A: "Neglected" means failed to do. That would suggest the team should have read too much into the discovery and forgot to.
C: "Wondered about" suggests uncertainty, but the statement after the colon is firm.
D: "Encouraged" is the opposite of what the text needs. A team stressing that life is not guaranteed would not urge people to read too much into the find.',
  'published', 'words_in_context');

-- Q117 · Malamud and the American Dream
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q117', 'craft_and_structure',
  'Bernard Malamud''s novel The Assistant reveals the ______ of the "American Dream" of free enterprise and material comforts—without fully dismissing such troubled dreams as mirages. The novel''s central character, a hapless grocer named Morris Bober, lives not in an era of hardship but in a time of material prosperity—the 1950s—that has enriched Bober''s neighbors.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 26% of its users answer it correctly, in 33s on average; the middle half of correct answers take 18s to 58s.',
  '[
    {"label": "A", "body": "impossibility"},
    {"label": "B", "body": "allure"},
    {"label": "C", "body": "precariousness"},
    {"label": "D", "body": "simplicity"}]'::jsonb,
  'C', 'Why C is correct: The blank has to satisfy two clues. The dream is "troubled," since Bober struggles even in prosperous times, but it is not a "mirage," since his neighbors have done well. "Precariousness" means being uncertain or insecure, which fits a dream that comes true for some people and fails others.

Why the others are wrong
A: "Impossibility" goes too far. The novel does not fully dismiss the dream as a mirage, and Bober''s neighbors have become richer.
B: "Allure" means attractiveness. "Without fully dismissing" shows that the blank must be a criticism of the dream, and "allure" is not one.
D: "Simplicity" does not fit a dream described as "troubled," and nothing in the text says the dream is simple.',
  'published', 'words_in_context');

-- Q118 · Rearranging hafnium oxide
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q118', 'craft_and_structure',
  'Specific compounds could be altered for unexpected uses in electronics. Hafnium oxide is but one example: typically, this material does not carry electric charge. Researcher Samantha Jaszewski has nonetheless ______ hafnium oxide''s atomic arrangement to make this compound behave as a ferroelectric (electrically polarized) material.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 80% of its users answer it correctly, in 21s on average; the middle half of correct answers take 12s to 37s.',
  '[
    {"label": "A", "body": "sensed"},
    {"label": "B", "body": "disproven"},
    {"label": "C", "body": "duplicated"},
    {"label": "D", "body": "manipulated"}]'::jsonb,
  'D', 'Why D is correct: The first sentence says compounds can be "altered" for new uses, and hafnium oxide is the example. Jaszewski acted on its atomic arrangement "to make this compound behave" in a new way, so she changed it on purpose. "Manipulated" means skillfully handled or altered.

Why the others are wrong
A: "Sensed" means detected. Merely detecting an arrangement would not make the compound behave differently.
B: "Disproven" means shown to be false. A claim can be disproven, but an arrangement of atoms cannot.
C: "Duplicated" means copied. A copy of the same arrangement would behave the same way, not in a new one.',
  'published', 'words_in_context');

-- Q119 · Non-Euclidean geometry
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q119', 'craft_and_structure',
  'Geometry as commonly taught hinges on the Greek mathematician Euclid''s Parallel Postulate: for any given line L and a single point P that does not lie on the line, exactly one line parallel to L can be drawn through P. But what if infinite lines parallel to L could be drawn through P? Non-Euclidean geometry, a ______ branch of mathematics, delves into this hypothetical situation.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 33s on average; the middle half of correct answers take 22s to 51s.',
  '[
    {"label": "A", "body": "speculative"},
    {"label": "B", "body": "nonexistent"},
    {"label": "C", "body": "repudiated"},
    {"label": "D", "body": "preliminary"}]'::jsonb,
  'A', 'Why A is correct: The text introduces this geometry with "But what if" and says it explores a "hypothetical situation." The blank needs a word for exploring what might be the case. "Speculative" means based on supposing and imagining possibilities.

Why the others are wrong
B: "Nonexistent" contradicts the text. A branch of mathematics that "delves into" a situation must exist.
C: "Repudiated" means rejected. The text says this geometry departs from the usual rule, not that anyone has rejected it.
D: "Preliminary" means coming before something fuller. The text never presents this geometry as a first step toward something else.',
  'published', 'words_in_context');

-- Q120 · Gulliver and the rope-dancers
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q120', 'craft_and_structure',
  'This text is adapted from Jonathan Swift''s 1726 satirical novel Gulliver''s Travels.

The emperor had a mind one day to entertain me with several of the country shows, wherein they exceed all nations I have known, both for dexterity and magnificence. I was diverted with none so much as that of the rope-dancers, performed upon a slender white thread, extended about two feet, and twelve inches from the ground.',
  null,
  'As used in the text, what does the phrase “diverted with” most nearly mean?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 44s on average; the middle half of correct answers take 29s to 1:05.',
  '[
    {"label": "A", "body": "Regaled by"},
    {"label": "B", "body": "Deceived by"},
    {"label": "C", "body": "Reoriented towards"},
    {"label": "D", "body": "Distracted from"}]'::jsonb,
  'A', 'Why A is correct: The emperor wants "to entertain" the narrator with shows, and the narrator admires their "dexterity and magnificence." Saying he was "diverted with none so much as" the rope-dancers means that their show entertained him most. "Regaled by" means entertained by. This is an older sense of "divert," still heard in "a pleasant diversion."

Why the others are wrong
B: "Deceived by" means tricked by. The narrator praises the skill of the shows and never suggests a trick.
C: "Reoriented towards" uses the sense of "divert" that means to change direction, but nothing here changes direction.
D: "Distracted from" uses the common modern sense of "divert." The narrator is watching the rope-dancers with pleasure, not having his attention pulled away from them.',
  'published', 'words_in_context');

-- Q121 · Christina Warinner and ancient DNA
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q121', 'craft_and_structure',
  'Christina Warinner is an archaeogeneticist—a specialist who uses genetic information to ______ how ancient cultures functioned. Her work with burial sites, for instance, could help her to figure out the roles that women played in Xiongnu society, which dominated parts of Asia around 200 BCE.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 97% of its users answer it correctly, in 18s on average; the middle half of correct answers take 11s to 34s.',
  '[
    {"label": "A", "body": "praise"},
    {"label": "B", "body": "determine"},
    {"label": "C", "body": "limit"},
    {"label": "D", "body": "approve"}]'::jsonb,
  'B', 'Why B is correct: The second sentence gives an example ("for instance") of what the first describes: studying burial sites helps Warinner "figure out" women''s roles. The blank should therefore mean "figure out," and "determine" does.

Why the others are wrong
A: "Praise" means express admiration for. The example is about learning facts, not admiring them.
C: "Limit" means restrict. A researcher today cannot restrict how an ancient culture functioned.
D: "Approve" means accept or authorize. The text describes an investigation, not a judgment.',
  'published', 'words_in_context');

-- Q122 · A comforting inner voice
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q122', 'craft_and_structure',
  'The following text is from John Rollin Ridge''s 1851 poem "The Still Small Voice."

There is a voice more dear to me
Than man or woman''s e''er could be—
A "still small voice" that cheers
The woes of these my darker years.
I hear it in the busy crowd,
Distinct, amid confusion loud;
And in the solemn midnight still,
When mem''ries sad my bosom fill.',
  null,
  'As used in the text, what does the word “cheers” most nearly mean?',
  'easy', 'OnePrep rates this easy: 41% of its users answer it correctly, in 26s on average; the middle half of correct answers take 16s to 42s.',
  '[
    {"label": "A", "body": "Socializes with"},
    {"label": "B", "body": "Applauds"},
    {"label": "C", "body": "Relieves"},
    {"label": "D", "body": "Stirs up"}]'::jsonb,
  'C', 'Why C is correct: The voice "cheers" the speaker''s "woes," meaning sorrows, and the speaker finds it "dear." A beloved voice that acts on sorrows must be easing them, so "cheers" means "relieves." This is close to the sense in "cheer someone up."

Why the others are wrong
A: "Socializes with" suggests friendly company, but the voice is acting on "woes," and a person cannot socialize with sorrows.
B: "Applauds" is a common meaning of "cheers," as at a game, but a comforting voice would not clap for the speaker''s sorrows.
D: "Stirs up" would make the woes worse. The speaker would not hold such a voice "dear."',
  'published', 'words_in_context');

-- Q123 · An oversized ceremonial sword
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q123', 'craft_and_structure',
  'During an excavation at the Tomio Maruyama burial mound in Japan, archaeologists discovered a sword that measures almost eight feet long and that was probably intended for ceremonial, not practical, uses. It seems unlikely that this large, heavy sword was used in battle, since its sheer size would have made it a ______ to carry, let alone swing.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 40s.',
  '[
    {"label": "A", "body": "reminder"},
    {"label": "B", "body": "blessing"},
    {"label": "C", "body": "reality"},
    {"label": "D", "body": "burden"}]'::jsonb,
  'D', 'Why D is correct: The sword was "large" and "heavy," and its size is the reason it was probably not used in battle. "Let alone swing" adds that even carrying it would have been hard. A "burden" is a heavy or difficult load.

Why the others are wrong
A: A "reminder" brings something to mind. The sentence is about physical difficulty, not memory.
B: A "blessing" is something helpful. The sword''s size is given as a disadvantage in battle.
C: "Reality" means the state of being real. "A reality to carry" does not explain why the sword was unsuited to fighting.',
  'published', 'words_in_context');

-- Q124 · Margit at the dance
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q124', 'craft_and_structure',
  'The following text is adapted from Bjørnstjerne Bjørnson''s 1858 novel Arne, in an 1882 translation from the original Norwegian version.

The next time there was a dance in the parish, Margit was present. She cared little for dancing that evening; she kept her seat to listen to the music, and it seemed strange to her that there were not others also who preferred this.',
  null,
  'As used in the text, what does the phrase “cared little for” most nearly mean?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 32s.',
  '[
    {"label": "A", "body": "Did not favor"},
    {"label": "B", "body": "Was unaware of"},
    {"label": "C", "body": "Became unkind towards"},
    {"label": "D", "body": "Disrespected"}]'::jsonb,
  'A', 'Why A is correct: Margit "kept her seat to listen to the music" and wondered why others did not prefer to do the same. She would rather listen than dance, so she "cared little for" dancing in the sense that she did not favor it.

Why the others are wrong
B: "Was unaware of" does not fit. Margit is at a dance and chooses to stay seated, so she knows about the dancing.
C: "Became unkind towards" confuses "care for" in the sense of like with being caring toward someone. Dancing is an activity, not a person to be kind to.
D: "Disrespected" is too strong. Margit prefers something else that evening; she shows no contempt for dancing.',
  'published', 'words_in_context');

-- Q125 · Blood flow in space
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q125', 'craft_and_structure',
  'In the absence of gravity, the human circulatory system undergoes adjustments, with blood flow moving away from lower extremities such as the legs and concentrating on the upper body and the head. Astronauts aboard the International Space Station must ______ these physiological changes in order to formulate exercise regimens that can maintain healthy blood flow patterns.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 84% of its users answer it correctly, in 23s on average; the middle half of correct answers take 15s to 38s.',
  '[
    {"label": "A", "body": "exacerbate"},
    {"label": "B", "body": "conclude"},
    {"label": "C", "body": "monitor"},
    {"label": "D", "body": "downplay"}]'::jsonb,
  'C', 'Why C is correct: "In order to" gives the purpose: planning exercise that keeps blood flowing in a healthy way. To plan well, the astronauts need to know what is happening in their bodies, so they must track the changes. "Monitor" means observe and keep track of.

Why the others are wrong
A: "Exacerbate" means make worse. That would work against the goal of healthy blood flow.
B: "Conclude" means bring to an end or decide. The astronauts plan exercise in response to the changes, so they need information about them first; ending the changes would leave nothing to plan for.
D: "Downplay" means treat as unimportant. Planning exercise around the changes means taking them seriously.',
  'published', 'words_in_context');

-- Q126 · Lubok prints
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q126', 'craft_and_structure',
  'Mass produced to feature simple outlined scenes and meant to then be colored by hand, prints known as lubok proliferated in Russia in the 1700s and 1800s. These simple graphics could be found throughout the countryside. Homes and inns alike were ______ the folkloric episodes that were among the standard lubok images.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 65% of its users answer it correctly, in 29s on average; the middle half of correct answers take 16s to 50s.',
  '[
    {"label": "A", "body": "adorned with"},
    {"label": "B", "body": "excluded from"},
    {"label": "C", "body": "subservient to"},
    {"label": "D", "body": "revitalized by"}]'::jsonb,
  'A', 'Why A is correct: The prints "could be found throughout the countryside," and the last sentence names where: homes and inns. Pictures in a home or inn are there as decoration, and "adorned with" means decorated with.

Why the others are wrong
B: "Excluded from" means kept out of. The text says the prints were widespread, and the sentence gives examples of where they were found.
C: "Subservient to" means obedient to. Buildings cannot obey pictures.
D: "Revitalized by" means given new life by. Nothing suggests that the homes and inns had been in decline.',
  'published', 'words_in_context');

-- Q127 · How well humans smell
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q127', 'craft_and_structure',
  'Humans have a sense of smell that is not as ______ as that of dogs, bears, elephants, or other mammals with incredibly high sensitivity to odors. Actually, though, research from Wen Zhou and colleagues at the Chinese Academy of Sciences proves that humans can tell scents apart with high accuracy.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 18s on average; the middle half of correct answers take 10s to 36s.',
  '[
    {"label": "A", "body": "picturesque"},
    {"label": "B", "body": "sudden"},
    {"label": "C", "body": "keen"},
    {"label": "D", "body": "probable"}]'::jsonb,
  'C', 'Why C is correct: The sentence compares the human sense of smell with that of animals that have "incredibly high sensitivity to odors." The blank must name the quality those animals have more of, which is sensitivity. A "keen" sense is a sharp, sensitive one.

Why the others are wrong
A: "Picturesque" means attractive to look at, which does not describe a sense of smell.
B: "Sudden" means happening quickly and unexpectedly. The comparison is about sensitivity, not speed.
D: "Probable" means likely. A sense of smell cannot be more or less likely than another.',
  'published', 'words_in_context');

-- Q128 · H-Mart's many cuisines
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q128', 'craft_and_structure',
  'Founded in 1982 by businessman Il Yeon Kwon, the H-Mart grocery chain set up its very first store in Queens, New York. Since then, H-Mart''s proliferating stores have come to represent a ______ of different Asian cooking styles: the chain''s origins are in South Korea (with the "H" signifying a Korean phrase meaning "one armful of groceries"), but H-Marts also sell Chinese and Indian ingredients.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 62% of its users answer it correctly, in 29s on average; the middle half of correct answers take 19s to 46s.',
  '[
    {"label": "A", "body": "convergence"},
    {"label": "B", "body": "corroboration"},
    {"label": "C", "body": "subversion"},
    {"label": "D", "body": "equivalence"}]'::jsonb,
  'A', 'Why A is correct: The words after the colon explain the blank: a chain with Korean roots also sells Chinese and Indian ingredients. Several cooking traditions meet in one store, and "convergence" means a coming together from different directions.

Why the others are wrong
B: "Corroboration" means evidence that supports a claim. Cooking styles are not claims being confirmed.
C: "Subversion" means undermining. Selling ingredients from several cuisines supports them.
D: "Equivalence" means being equal or the same. The text calls the styles "different" and only says they are found together.',
  'published', 'words_in_context');

-- Q129 · Genres in Sinners
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q129', 'craft_and_structure',
  'Director Ryan Coogler''s 2025 film Sinners proves hard to categorize, largely because it ______ different genres—comedy, historical realism, and paranormal horror—to form a cohesive whole.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 16s on average; the middle half of correct answers take 10s to 28s.',
  '[
    {"label": "A", "body": "fuses"},
    {"label": "B", "body": "denounces"},
    {"label": "C", "body": "separates"},
    {"label": "D", "body": "forgives"}]'::jsonb,
  'A', 'Why A is correct: The film uses several genres "to form a cohesive whole," so it must join them together. That is also why it is "hard to categorize." "Fuses" means blends into one.

Why the others are wrong
B: "Denounces" means condemns publicly. Condemning genres would not build them into a whole.
C: "Separates" is the opposite of what is needed. Keeping genres apart would not form "a cohesive whole."
D: "Forgives" means stops blaming. A film cannot forgive genres, and the text mentions no wrongdoing.',
  'published', 'words_in_context');

-- Q130 · Graphic novels and medicine
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q130', 'craft_and_structure',
  'Graphic novels use both text and image to ______ the perspectives of different imagined characters—or of a variety of real-life stakeholders in today''s healthcare industry, as one recent project shows. With Graphic Medicine, a traveling exhibition from the National Library of Medicine, graphic novel depictions of patients, physicians, and psychologists have received new attention.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 78% of its users answer it correctly, in 23s on average; the middle half of correct answers take 12s to 42s.',
  '[
    {"label": "A", "body": "revise"},
    {"label": "B", "body": "illuminate"},
    {"label": "C", "body": "conflate"},
    {"label": "D", "body": "solicit"}]'::jsonb,
  'B', 'Why B is correct: The example shows graphic novels depicting patients, physicians, and psychologists, which lets readers see each group''s point of view. "Illuminate" can mean shed light on, or make clearer, and that is what words and pictures together do for these perspectives.

Why the others are wrong
A: "Revise" means change or correct. The text says graphic novels depict perspectives, not that they alter them.
C: "Conflate" means merge into one, often by mistake. The text stresses "different" characters and "a variety" of stakeholders, so their perspectives stay distinct.
D: "Solicit" means ask for. The novels present perspectives to readers; they do not request them.',
  'published', 'words_in_context');

-- Q131 · Doric and Corinthian columns
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q131', 'craft_and_structure',
  'Different architectural columns ______ varying degrees of massiveness, largely by design. Most Doric columns tend to seem particularly heavy by nature of their thick shafts and lack of adornment. In contrast, Corinthian columns appear thinner: they are tapered to seem light and have leafy carvings that further create an impression of delicacy.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 56% of its users answer it correctly, in 22s on average; the middle half of correct answers take 13s to 38s.',
  '[
    {"label": "A", "body": "conclude"},
    {"label": "B", "body": "interpret"},
    {"label": "C", "body": "suggest"},
    {"label": "D", "body": "revise"}]'::jsonb,
  'C', 'Why C is correct: The passage is about the impression each column gives: Doric columns “seem” heavy, while Corinthian ones “appear” thinner and “create an impression of delicacy.” Columns that give off an impression of massiveness suggest it.

Why the others are wrong
A: To conclude is to reason to a judgment or to end; a column does neither.
B: Viewers may interpret columns, but the columns themselves do not interpret anything.
D: Nothing is being changed or corrected; the columns simply look more or less heavy.',
  'published', 'words_in_context');

-- Q132 · The felucca
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q132', 'craft_and_structure',
  'Equipped with a single sail, the felucca is a boat traditionally used for sailing Egypt''s Nile River. However, this craft is not ______ Egypt and the Nile. Other northern African countries, including Tunisia and Morocco, have built feluccas and sailed them on the Mediterranean Sea.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 16s on average; the middle half of correct answers take 10s to 28s.',
  '[
    {"label": "A", "body": "famous in"},
    {"label": "B", "body": "unique to"},
    {"label": "C", "body": "protected by"},
    {"label": "D", "body": "important to"}]'::jsonb,
  'B', 'Why B is correct: “However” turns away from the link with Egypt, and the last sentence explains why: other countries have built and sailed feluccas too. A boat found in several places is not unique to one of them.

Why the others are wrong
A: The boat is traditional on the Nile, and its use elsewhere says nothing against its fame in Egypt.
C: Protection of the boat is never mentioned.
D: Being used in Tunisia and Morocco does not make the boat unimportant to Egypt.',
  'published', 'words_in_context');

-- Q133 · Indiana: “recalled”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q133', 'craft_and_structure',
  'The following text is from George Sand''s 1832 novel Indiana.

Raymon''s heart failed him. So he was once more to enter that house which recalled such awful memories! His arguments, being in accord with his passions, might enable him to overcome the impulses of his heart, but not to stifle them.',
  null,
  'As used in the text, what does the word “recalled” most nearly mean?',
  'hard', 'OnePrep rates this hard: 67% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 32s.',
  '[
    {"label": "A", "body": "Contemplated"},
    {"label": "B", "body": "Revoked"},
    {"label": "C", "body": "Evoked"},
    {"label": "D", "body": "Portrayed"}]'::jsonb,
  'C', 'Why C is correct: The house is what does the recalling, and a house cannot remember. It brings “awful memories” to Raymon’s mind as he is about to go in, so “recalled” means evoked, or called up.

Why the others are wrong
A: Contemplating is something a person does; the house is not thinking about memories.
B: To revoke is to cancel, as with an order or a license; the memories are returning, not being cancelled.
D: To portray is to depict; the house stirs up the memories without representing them.',
  'published', 'words_in_context');

-- Q134 · Manfred: “guidance”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q134', 'craft_and_structure',
  'The following text is adapted from Lord Byron''s 1817 verse drama Manfred. In this scene, Manfred has reached a cottage in the Bernese Alps, and the Hunter has aided Manfred in a time of distress.

HUNTER: When thou art better, I will be thy guide—
But whither?
MANFRED: It imports not; I do know
My route full well and need no further guidance.
HUNTER: Thy garb and gait bespeak thee of high lineage—
One of the many chiefs, whose castled crags
Look o''er the lower valleys—which of these
May call thee lord?',
  null,
  'As used in the text, what does the word “guidance” most nearly mean?',
  'hard', 'OnePrep rates this hard: 80% of its users answer it correctly, in 32s on average; the middle half of correct answers take 19s to 50s.',
  '[
    {"label": "A", "body": "Direction"},
    {"label": "B", "body": "Superiority"},
    {"label": "C", "body": "Education"},
    {"label": "D", "body": "Enlightenment"}]'::jsonb,
  'A', 'Why A is correct: The Hunter offers to be a “guide” and asks where Manfred is going. Manfred replies that he knows his “route full well,” so the guidance he turns down is help finding the way: direction.

Why the others are wrong
B: High rank comes up only in the Hunter’s next speech and is not what Manfred is refusing.
C: The offer is to lead Manfred along a path, not to teach him.
D: Spiritual or intellectual insight is not on offer; the talk is of a route.',
  'published', 'words_in_context');

-- Q135 · Series after Mad Men
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q135', 'craft_and_structure',
  'In the years after its 2007 premiere, Mad Men, the acclaimed television drama created by Matthew Weiner, inspired a host of ______ series. Shows such as Boardwalk Empire, Magic City, Vinyl, and Halt and Catch Fire relied on Weiner''s technique of positioning flawed yet innovative central characters in historical settings, often with varying degrees of success.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 38% of its users answer it correctly, in 34s on average; the middle half of correct answers take 21s to 55s.',
  '[
    {"label": "A", "body": "multifaceted"},
    {"label": "B", "body": "derivative"},
    {"label": "C", "body": "identical"},
    {"label": "D", "body": "needless"}]'::jsonb,
  'B', 'Why B is correct: The later shows were “inspired” by Mad Men and “relied on Weiner’s technique.” Work that borrows its approach from an earlier source is derivative.

Why the others are wrong
A: The passage stresses what the shows took from Mad Men, not how many sides they had.
C: Sharing a technique does not make the shows the same; they had different settings and “varying degrees of success.”
D: Mixed success is not the same as having no reason to exist, and the text never says the shows were unnecessary.',
  'published', 'words_in_context');

-- Q136 · The Jesuits
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q136', 'craft_and_structure',
  'New religious orders such as the Jesuits flourished during the Catholic Reformation—a period when the Catholic Church sought to reassert its dominance in Europe. However, the Jesuits did not celebrate power or luxury. These clerics set out to ______ very different values of scholarship, humility, and service.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 19s on average; the middle half of correct answers take 11s to 32s.',
  '[
    {"label": "A", "body": "promote"},
    {"label": "B", "body": "negate"},
    {"label": "C", "body": "renounce"},
    {"label": "D", "body": "persuade"}]'::jsonb,
  'A', 'Why A is correct: The Jesuits “did not celebrate power or luxury”; scholarship, humility, and service are the “very different values” they favored instead. They set out to promote them.

Why the others are wrong
B: To negate these values would be to cancel the very things the Jesuits stood for.
C: To renounce is to give up; the Jesuits were embracing these values.
D: One persuades people, not values, so the word does not fit its object.',
  'published', 'words_in_context');

-- Q137 · Words for “canoe” in the Pacific
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q137', 'craft_and_structure',
  'Whereas some geographically comparable languages exhibit ______ of terms describing similar or identical objects, languages originating in various Pacific islands manifest the opposite tendency—pronounced linguistic similarity. "Canoe" is "waka" in Māori (spoken in New Zealand), "va''a" in Tahitian and Samoan, and "wa''a" in Hawaiian.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 31% of its users answer it correctly, in 40s on average; the middle half of correct answers take 25s to 1:03.',
  '[
    {"label": "A", "body": "decoupling"},
    {"label": "B", "body": "renderings"},
    {"label": "C", "body": "tangents"},
    {"label": "D", "body": "reversion"}]'::jsonb,
  'A', 'Why A is correct: “Whereas” and “the opposite tendency” make the blank the reverse of “pronounced linguistic similarity.” Terms that have separated from one another, so that they no longer match, show a decoupling.

Why the others are wrong
B: “Renderings” are versions or translations; every language has them, so the word sets up no contrast with similarity.
C: Tangents are digressions from a topic, not differences between words.
D: Reversion is a return to an earlier state, which is not the opposite of similarity.',
  'published', 'words_in_context');

-- Q138 · Indoor cat trees
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q138', 'craft_and_structure',
  'Indoor cat trees—with their multiple levels and scratchable surfaces—provide cats with more than climbing-based exercise. Even an indoor cat needs "vertical space," according to veterinarian Megan Conrad, since vertically-oriented activities such as surveying land and pouncing upon prey are ______ mammals that, like cats, have predatory propensities even when domesticated.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 84% of its users answer it correctly, in 31s on average; the middle half of correct answers take 22s to 47s.',
  '[
    {"label": "A", "body": "inherent to"},
    {"label": "B", "body": "peripheral for"},
    {"label": "C", "body": "inchoate for"},
    {"label": "D", "body": "rationalized by"}]'::jsonb,
  'A', 'Why A is correct: Conrad says that even an indoor cat “needs” vertical space, because cats keep their predatory tendencies “even when domesticated.” Surveying and pouncing are therefore built into such animals: inherent to them.

Why the others are wrong
B: Something peripheral is of minor importance, which would not explain a need.
C: Inchoate means only just begun or not fully formed; these behaviors are lasting ones.
D: Mammals do not justify pouncing with reasons; they do it by nature.',
  'published', 'words_in_context');

-- Q139 · Keynesian economics
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q139', 'craft_and_structure',
  'Proponents of Keynesian Economics, which takes its name from prominent theorist John Maynard Keynes (1883–1946), ______ the idea that government innovation in financial systems is beneficial. For Keynesians, policy changes play a meaningful role in ensuring that economic systems operate effectively.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 23s on average; the middle half of correct answers take 14s to 40s.',
  '[
    {"label": "A", "body": "gravitate to"},
    {"label": "B", "body": "wonder about"},
    {"label": "C", "body": "send for"},
    {"label": "D", "body": "veer from"}]'::jsonb,
  'A', 'Why A is correct: The second sentence says that Keynesians see policy changes as playing “a meaningful role” in making economies work. They are drawn to the idea that government action helps, so they gravitate to it.

Why the others are wrong
B: The text shows a settled view, not uncertainty.
C: To send for something is to request its delivery, which does not apply to an idea.
D: To veer from the idea would be to turn away from it, the reverse of what the second sentence says.',
  'published', 'words_in_context');

-- Q140 · The Beatles in 1964 and 1967
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q140', 'craft_and_structure',
  'When the members of The Beatles appeared on the Ed Sullivan Show in 1964, these four talented musicians ______ the lively pop music of the era. Three years later, the Beatles produced different types of music, creating the complex, occasionally dark song A Day in the Life.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 33s.',
  '[
    {"label": "A", "body": "selected"},
    {"label": "B", "body": "embodied"},
    {"label": "C", "body": "surpassed"},
    {"label": "D", "body": "refuted"}]'::jsonb,
  'B', 'Why B is correct: The second sentence says that the band made “different types of music” three years later. In 1964, then, their music was typical of the era’s lively pop; they embodied it.

Why the others are wrong
A: To select is to choose from a set of options, and no choice is described.
C: If they had already gone beyond the pop of the day in 1964, the later change would lose its point.
D: Music is not a claim that can be proved wrong, and the band was playing this style, not opposing it.',
  'published', 'words_in_context');

-- Q141 · Australian hip-hop
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q141', 'craft_and_structure',
  'Australia''s rising hip-hop musicians infuse their songs with ______ their diverse cultural and ethnic backgrounds. For instance, Kayla Truth emphasizes her Indigenous identity as a member of the Gurang Nation while also citing her Indian and Spanish ancestry in her lyrics.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 18s on average; the middle half of correct answers take 12s to 29s.',
  '[
    {"label": "A", "body": "mysteries about"},
    {"label": "B", "body": "disagreements over"},
    {"label": "C", "body": "acknowledgments of"},
    {"label": "D", "body": "defenses of"}]'::jsonb,
  'C', 'Why C is correct: The example shows a musician who “emphasizes” one part of her identity and is “citing” others in her lyrics. Openly naming one’s background is acknowledging it.

Why the others are wrong
A: The backgrounds are stated plainly, not left as puzzles.
B: No dispute about anyone’s background appears in the text.
D: A defense answers an attack, and no one is attacking these backgrounds.',
  'published', 'words_in_context');

-- Q143 · Directors and their regular actors
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q143', 'craft_and_structure',
  'It is by no means uncommon for American directors and actors to reunite for several projects—the long-running collaboration between director Martin Scorsese and actor Robert De Niro being one famous example. Younger directors such as Wes Anderson have followed this collaborative ______ somewhat differently, seeking out not one or two but dozens of actors who collaborate across multiple films.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 57% of its users answer it correctly, in 32s on average; the middle half of correct answers take 21s to 49s.',
  '[
    {"label": "A", "body": "incentive"},
    {"label": "B", "body": "doctrine"},
    {"label": "C", "body": "mitigation"},
    {"label": "D", "body": "template"}]'::jsonb,
  'D', 'Why D is correct: The first sentence describes a pattern, directors and actors reuniting, with Scorsese and De Niro as the model. Anderson has “followed” that pattern with variations, and a pattern to be followed is a template.

Why the others are wrong
A: An incentive is a reward that motivates people; the text describes a way of working, not a reward.
B: A doctrine is a formal set of beliefs, too strong for a common working habit.
C: Mitigation makes something less severe, and nothing harmful is being reduced.',
  'published', 'words_in_context');

-- Q144 · Trouble in Mind
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q144', 'craft_and_structure',
  'Alice Childress''s 1955 play Trouble in Mind served ______ purpose upon its debut, simultaneously critiquing the dearth of dynamic African-American characters in midcentury American theater and signaling a meaningful alternative by featuring complex roles meant to be played by African Americans.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 29s on average; the middle half of correct answers take 17s to 49s.',
  '[
    {"label": "A", "body": "an impartial"},
    {"label": "B", "body": "a retroactive"},
    {"label": "C", "body": "an external"},
    {"label": "D", "body": "a twofold"}]'::jsonb,
  'D', 'Why D is correct: “Simultaneously” introduces two aims: “critiquing” a lack of dynamic roles “and signaling” an alternative. A purpose with two parts is twofold.

Why the others are wrong
A: A play that criticizes the theater of its day is taking a side, not staying neutral.
B: The play did its work “upon its debut”; it was not applied to the past.
C: Nothing separates an outside purpose from an inside one.',
  'published', 'words_in_context');

-- Q145 · Looking for alien technology
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q145', 'craft_and_structure',
  'Pennsylvania State University scientists Macy Huston and Jason Wright have surveyed the various ways that humans could learn of extraterrestrial life. According to these specialists, ______ advanced technology in distant star systems could take different forms, from radio waves to pollution.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 71% of its users answer it correctly, in 22s on average; the middle half of correct answers take 13s to 38s.',
  '[
    {"label": "A", "body": "quests for"},
    {"label": "B", "body": "signs of"},
    {"label": "C", "body": "interviews with"},
    {"label": "D", "body": "fantasies about"}]'::jsonb,
  'B', 'Why B is correct: The topic is how humans “could learn of” life elsewhere. Radio waves and pollution are things we might detect that would point to technology, so they are signs of it.

Why the others are wrong
A: A quest is a search; radio waves and pollution are what a search might find.
C: Technology cannot be interviewed, and no conversation is described.
D: The scientists are listing detectable evidence, not daydreams.',
  'published', 'words_in_context');

-- Q146 · “Address to a Child”: “takes”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q146', 'craft_and_structure',
  'The following text is adapted from Dorothy Wordsworth''s 1815 poem "Address to A Child During A Boisterous Winter Evening."

What way does the wind come? What way does he go?
He rides over the water, and over the snow,
Through wood, and through vale; and o''er rocky height,
Which the goat cannot climb, takes his sounding flight;
He tosses about in every bare tree,
As, if you look up, you plainly may see.',
  null,
  'As used in the text, what does the word “takes” most nearly mean?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 45s on average; the middle half of correct answers take 30s to 1:08.',
  '[
    {"label": "A", "body": "Senses"},
    {"label": "B", "body": "Envisions"},
    {"label": "C", "body": "Possesses"},
    {"label": "D", "body": "Directs"}]'::jsonb,
  'D', 'Why D is correct: The lines trace where the wind goes: over water and snow, through wood and vale. When he “takes his sounding flight” over the rocky height, he steers his course there, so “takes” means directs.

Why the others are wrong
A: The wind is moving along a path, not perceiving its own flight.
B: To envision is to imagine; the flight is actually happening.
C: The flight is a movement the wind makes, not a thing he owns.',
  'published', 'words_in_context');

-- Q147 · Alice Neel at the Met
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q147', 'craft_and_structure',
  'The idea that portraiture could no longer ______ the public was flatly contradicted by a 2021 showcase of Alice Neel''s figurative paintings. When Alice Neel: People Come First opened at the Metropolitan Museum of Art, hour-long waits greeted visitors eager to see Neel''s idiosyncratic paintings of everyday people.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 26s on average; the middle half of correct answers take 16s to 42s.',
  '[
    {"label": "A", "body": "agitate"},
    {"label": "B", "body": "deceive"},
    {"label": "C", "body": "enthrall"},
    {"label": "D", "body": "satirize"}]'::jsonb,
  'C', 'Why C is correct: The long waits and “eager” visitors “flatly contradicted” the idea, so the idea must have been that portraits no longer fascinate people. To fascinate is to enthrall.

Why the others are wrong
A: The visitors were eager, not upset, so their arrival would not disprove a claim about agitating people.
B: Nothing suggests that portraits trick their viewers.
D: To satirize the public is to mock it; crowds waiting to get in are no evidence about mockery.',
  'published', 'words_in_context');

-- Q148 · Virtual power plants
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q148', 'craft_and_structure',
  'To meet energy needs without relying on a ______ facility, regions of the United States rely on what Daniel Cohan, a professor of environmental engineering, calls "virtual power plants": networks of interrelated factories, generators, transmission lines, and storage units that can be configured as sweeping yet coherent matrices, with specialists known as "grid managers" overseeing energy supply and demand.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 29s on average; the middle half of correct answers take 17s to 49s.',
  '[
    {"label": "A", "body": "heterogeneous"},
    {"label": "B", "body": "versatile"},
    {"label": "C", "body": "regulated"},
    {"label": "D", "body": "centralized"}]'::jsonb,
  'D', 'Why D is correct: Virtual power plants are “networks” of many linked parts spread out in “sweeping” matrices. What they let a region do without is the reverse: one facility where everything is concentrated, a centralized one.

Why the others are wrong
A: Heterogeneous means made up of varied parts, which describes the network itself.
B: The network can be configured in many ways, so versatility is not what it avoids.
C: Grid managers oversee the network, so it is not an escape from regulation.',
  'published', 'words_in_context');

-- Q149 · Long and short online reviews
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q149', 'craft_and_structure',
  'In assessing the persuasiveness of online reviews, social scientists must account for how divergences in review medium, word choice, and review length can sway an audience. Comparing how readers respond to a 500-word online review to how similar readers react to a ______ shorter but otherwise comparable review, perhaps one that runs for 50 to 75 words, can be useful.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 35s.',
  '[
    {"label": "A", "body": "marginally"},
    {"label": "B", "body": "significantly"},
    {"label": "C", "body": "temporarily"},
    {"label": "D", "body": "accidentally"}]'::jsonb,
  'B', 'Why B is correct: The numbers settle it: 50 to 75 words is a small fraction of 500. The second review is significantly shorter.

Why the others are wrong
A: “Marginally” means only slightly, which does not fit a drop from 500 words to 75 or fewer.
C: A review’s length does not change for a while and then change back.
D: The researchers choose the shorter review on purpose for the comparison.',
  'published', 'words_in_context');

-- Q150 · Comet Shoemaker-Levy 9
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q150', 'craft_and_structure',
  'In 1992, Comet Shoemaker-Levy 9 broke into more than 20 fragments. Then, in 1994, pieces of the comet struck the planet Jupiter. For months afterward, signs of these impacts remained ______ as distinct patches in Jupiter''s atmosphere.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 32s.',
  '[
    {"label": "A", "body": "visible"},
    {"label": "B", "body": "inessential"},
    {"label": "C", "body": "speculative"},
    {"label": "D", "body": "fragile"}]'::jsonb,
  'A', 'Why A is correct: The signs of the impacts remained “as distinct patches.” Something distinct can be clearly seen, so the signs were visible.

Why the others are wrong
B: Whether the marks were needed for anything is not discussed.
C: The impacts happened and left distinct marks, so the signs were not guesswork.
D: The marks lasted for months, and nothing is said about how easily they could be damaged.',
  'published', 'words_in_context');

-- Q151 · The Marrow Thieves
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q151', 'craft_and_structure',
  'Popular book series that envision dark alternate futures, such as Suzanne Collins''s The Hunger Games saga, sometimes allude in passing to real environmental crises. Cherie Dimaline''s dystopian saga The Marrow Thieves takes a different approach, making actual ecological problems more ______ by presenting a futuristic and bleak world ravaged by global warming.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 58% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 50s.',
  '[
    {"label": "A", "body": "prominent"},
    {"label": "B", "body": "radical"},
    {"label": "C", "body": "elusive"},
    {"label": "D", "body": "impressive"}]'::jsonb,
  'A', 'Why A is correct: Other series mention environmental crises only “in passing.” Dimaline’s “different approach” builds the whole setting around global warming, which brings those problems to the front: it makes them more prominent.

Why the others are wrong
B: The contrast is between a brief mention and a central place, not between mild and extreme problems.
C: Elusive means hard to pin down, the opposite of putting the problems in plain view.
D: “Impressive” suggests admiration, which does not suit a “bleak” and “ravaged” world.',
  'published', 'words_in_context');

-- Q152 · The Exodusters
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q152', 'craft_and_structure',
  '______ the prospect of creating prosperous, independent farms, African Americans known as the "exodusters" relocated to the Great Plains around 1879. This spacious region offered these homesteaders appealing opportunities for self-determination.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 36s.',
  '[
    {"label": "A", "body": "Drawn to"},
    {"label": "B", "body": "Relieved by"},
    {"label": "C", "body": "Sent away from"},
    {"label": "D", "body": "Equated to"}]'::jsonb,
  'A', 'Why A is correct: The blank gives the reason for the move. The region offered “appealing opportunities,” so the prospect of independent farms attracted the exodusters: they were drawn to it.

Why the others are wrong
B: Relief comes after a worry has ended; here the prospect lay ahead and prompted the move.
C: They moved toward this prospect, not away from it.
D: People are not being treated as equal to a prospect; the phrase makes no sense here.',
  'published', 'words_in_context');

-- Q153 · Exotic hadrons
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q153', 'craft_and_structure',
  'New subatomic particle discoveries do not always add new ______ to the study of these minuscule elements of the universe. Instead, projects from 2022 led to the detection of "exotic" particles—pentaquarks and tetraquarks—classified as hadrons, which constitute a well-known grouping.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 39% of its users answer it correctly, in 25s on average; the middle half of correct answers take 16s to 42s.',
  '[
    {"label": "A", "body": "information"},
    {"label": "B", "body": "subtleties"},
    {"label": "C", "body": "particulars"},
    {"label": "D", "body": "categories"}]'::jsonb,
  'D', 'Why D is correct: “Instead” sets up a contrast with particles that were “classified” in “a well-known grouping.” The discoveries fell into an existing group, so they did not add new categories.

Why the others are wrong
A: Detecting new particles does add information, so this would contradict the example.
B: The example is about which group the particles belong to, not about fine distinctions.
C: Particulars are details, and newly detected particles do bring new details.',
  'published', 'words_in_context');

-- Q154 · Martian air samples
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q154', 'craft_and_structure',
  'NASA''s Perseverance Mars Rover does not capture Martian atmosphere samples as part of its primary mission, which instead involves drilling mineral samples from the planet''s surface. Yet through an interesting ______ effect of this activity, the Perseverance mission has in fact yielded Martian air samples, since the sealed tubes holding the rock samples often contain small gas pockets.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 67% of its users answer it correctly, in 33s on average; the middle half of correct answers take 22s to 52s.',
  '[
    {"label": "A", "body": "collateral"},
    {"label": "B", "body": "submissive"},
    {"label": "C", "body": "cryptic"},
    {"label": "D", "body": "stipulated"}]'::jsonb,
  'A', 'Why A is correct: The rover’s main job is drilling rock, and the air came along with it. An effect that accompanies the main activity without being its aim is collateral.

Why the others are wrong
B: Submissive means yielding to authority, which cannot describe an effect of drilling.
C: The effect is not mysterious; the text explains exactly how the air was caught.
D: A stipulated effect would have been required in advance, but air was not part of the “primary mission.”',
  'published', 'words_in_context');

-- Q155 · “Twilight Calm”: “bits”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q155', 'craft_and_structure',
  'The following text is adapted from Christina Rossetti''s 1862 poem "Twilight Calm."

One by one the flowers close,
Lily and dewy rose
Shutting their tender petals from the moon:
The grasshoppers are still; but not so soon
Are still the noisy crows.
The dormouse squats and eats
Choice little dainty bits
Beneath the spreading roots of a broad lime;
Nibbling his fill he stops from time to time
And listens where he sits.',
  null,
  'As used in the text, what does the word “bits” most nearly mean?',
  'medium', 'OnePrep rates this medium: 52% of its users answer it correctly, in 34s on average; the middle half of correct answers take 20s to 56s.',
  '[
    {"label": "A", "body": "Examples"},
    {"label": "B", "body": "Morsels"},
    {"label": "C", "body": "Moments"},
    {"label": "D", "body": "Extracts"}]'::jsonb,
  'B', 'Why B is correct: The dormouse “eats” these bits and is “nibbling his fill.” Small, dainty pieces of food are morsels.

Why the others are wrong
A: The dormouse is eating the bits, not using them to illustrate something.
C: “Bit” can mean a short time, but a moment cannot be eaten.
D: Extracts are passages taken from a text or concentrated substances, not nibbles of food.',
  'published', 'words_in_context');

-- Q156 · The Weary Blues
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q156', 'craft_and_structure',
  'Langston Hughes''s poems in The Weary Blues (1926) tend to be ______. Most of the works in this collection are short and impactful, and the longest entries rarely exceed a few hundred words.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 29s.',
  '[
    {"label": "A", "body": "controversial"},
    {"label": "B", "body": "overdone"},
    {"label": "C", "body": "mismatched"},
    {"label": "D", "body": "concise"}]'::jsonb,
  'D', 'Why D is correct: The poems are “short and impactful,” and even the longest seldom pass a few hundred words. Writing that says much in few words is concise.

Why the others are wrong
A: The text describes the poems’ length and force, not any dispute about them.
B: Overdone work is excessive, which does not fit short poems.
C: Nothing suggests that the poems clash with one another.',
  'published', 'words_in_context');

-- Q157 · Plants and microbes in dry soil
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q157', 'craft_and_structure',
  'Desert-like conditions require both plants and soil microbes to adapt to water shortages, fostering an apparently ______ relationship—in times of severe scarcity, plants release chemical signals that attract microbes laden with moisture and nutrients. Research by Kevin Ricks and colleagues interrogates this connection. Did microbes in high-aridity areas evolve symbiotically, or did microbes become hardy on their own and come to assist plants incidentally?',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 18s on average; the middle half of correct answers take 10s to 34s.',
  '[
    {"label": "A", "body": "interdependent"},
    {"label": "B", "body": "unreliable"},
    {"label": "C", "body": "creative"},
    {"label": "D", "body": "problematic"}]'::jsonb,
  'A', 'Why A is correct: After the dash, plants call to microbes and the microbes bring what the plants need. The final question, whether the two evolved “symbiotically,” tests that same appearance: that each relies on the other, or is interdependent.

Why the others are wrong
B: The microbes come when the plants signal, so the relationship looks dependable.
C: Imagination or invention has no part in chemical signals.
D: The relationship helps plants through scarcity; it is not presented as a source of trouble.',
  'published', 'words_in_context');

-- Q158 · Emmeline: “excited”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q158', 'craft_and_structure',
  'This text is adapted from Charlotte Turner Smith''s 1788 novel Emmeline: The Orphan of the Castle. Mrs. Stafford and Emmeline are traveling through an unfamiliar part of England near Bath, a town popular among vacationers.

Mrs. Stafford and Emmeline, after long and frequent reflections and consultations on the subject, concluded that no situation would be so proper as Bath. In a place resorted to by all sorts of people, less inquiry is excited than in a provincial town, where strangers are objects of curiosity to its idle inhabitants.',
  null,
  'As used in the text, what does the word “excited” most nearly mean?',
  'easy', 'OnePrep rates this easy: 44% of its users answer it correctly, in 30s on average; the middle half of correct answers take 18s to 51s.',
  '[
    {"label": "A", "body": "Entertained"},
    {"label": "B", "body": "Generated"},
    {"label": "C", "body": "Destabilized"},
    {"label": "D", "body": "Delighted"}]'::jsonb,
  'B', 'Why B is correct: What is “excited” here is “inquiry,” meaning questions about newcomers. A busy resort gives rise to fewer such questions than a small town does, so “excited” means generated.

Why the others are wrong
A: To entertain an inquiry is to consider it; the point is how much inquiry arises at all.
C: Inquiry is not being shaken or made unsteady.
D: Delight is a feeling that people have, not something that happens to inquiry.',
  'published', 'words_in_context');

-- Q159 · Early synthetic plastics
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q159', 'craft_and_structure',
  'Early synthetic plastics proved to be brittle. Rather than ______ breakage, plastic accessories had an unfortunate habit of cracking easily.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 35s.',
  '[
    {"label": "A", "body": "proving"},
    {"label": "B", "body": "suggesting"},
    {"label": "C", "body": "resisting"},
    {"label": "D", "body": "producing"}]'::jsonb,
  'C', 'Why C is correct: “Rather than” makes the blank the opposite of “cracking easily.” A material that does not crack easily resists breakage.

Why the others are wrong
A: To prove breakage would be to show that it happened, which is no contrast with cracking.
B: Suggesting breakage is close to cracking, not its opposite.
D: Brittle plastics did produce breakage, so “rather than” rules this out.',
  'published', 'words_in_context');

-- Q160 · Genevieve Vaughan
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q160', 'craft_and_structure',
  'Social theorist Genevieve Vaughan can be rightly understood as a ______ in formulating the idea of a "maternal gift economy." Recently, younger economists and theorists have built upon Vaughan''s groundbreaking conceptual work.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 22s on average; the middle half of correct answers take 13s to 37s.',
  '[
    {"label": "A", "body": "negotiator"},
    {"label": "B", "body": "successor"},
    {"label": "C", "body": "pioneer"},
    {"label": "D", "body": "bystander"}]'::jsonb,
  'C', 'Why C is correct: Vaughan’s work was “groundbreaking,” and younger thinkers “have built upon” it. Someone who opens up a field for others is a pioneer.

Why the others are wrong
A: No bargaining between sides is described.
B: A successor comes after; here it is the younger theorists who came after Vaughan.
D: A bystander takes no part, but Vaughan formulated the idea.',
  'published', 'words_in_context');

-- Q161 · The Way to Rainy Mountain
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q161', 'craft_and_structure',
  'In his sociocultural and autobiographical text The Way to Rainy Mountain, N. Scott Momaday expresses empathy for his ancestors, members of the Kiowa people of the Great Plains. Such intensely-felt ______ has surprising aspects. Momaday frequently presents one ancestor, Mammedaty, almost as a companion, when Mammedaty had in fact died before Momaday''s birth.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 64% of its users answer it correctly, in 26s on average; the middle half of correct answers take 16s to 45s.',
  '[
    {"label": "A", "body": "yearning"},
    {"label": "B", "body": "favoritism"},
    {"label": "C", "body": "kinship"},
    {"label": "D", "body": "aversion"}]'::jsonb,
  'C', 'Why C is correct: “Such” points back to Momaday’s empathy for his ancestors, and the example shows a forebear treated “almost as a companion.” A close bond with family is kinship.

Why the others are wrong
A: Yearning is longing for what is missing; the text describes closeness that is already felt.
B: Mammedaty is one example of the bond, not a relative preferred unfairly over others.
D: Aversion is strong dislike, the reverse of empathy.',
  'published', 'words_in_context');

-- Q162 · Narayana Menon on Indian music
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q162', 'craft_and_structure',
  'In a 1953 essay, musicologist and occasional radio broadcaster Narayana Menon published his reflections on the qualities that impart moments of ______ to classical Indian music. According to Menon''s text, which characterizes the structural rules of traditional melodies as relatively rigid, a talent for improvising and experimenting within such strictures is a sign of mastery among India''s musical artists.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 55% of its users answer it correctly, in 27s on average; the middle half of correct answers take 15s to 48s.',
  '[
    {"label": "A", "body": "denial"},
    {"label": "B", "body": "generality"},
    {"label": "C", "body": "slowness"},
    {"label": "D", "body": "genius"}]'::jsonb,
  'D', 'Why D is correct: The second sentence names what Menon admires: “a talent for improvising” that is “a sign of mastery.” Moments of exceptional talent are moments of genius.

Why the others are wrong
A: Nothing is being refused or contradicted; Menon is praising skilled playing.
B: Mastery here lies in inventive individual playing, not in anything general.
C: The speed of the music is never mentioned.',
  'published', 'words_in_context');

-- Q163 · “Made In China”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q163', 'craft_and_structure',
  'Though the accumulation of material wealth is one of the signature themes of rap and hip-hop, Chinese musicians in these genres often prioritize ______, rather than individual, affluence when approaching these topics—a trend evident in "Made In China" by the Higher Brothers, a song that celebrates China''s prowess in manufacturing consumer goods.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 27s on average; the middle half of correct answers take 18s to 43s.',
  '[
    {"label": "A", "body": "peripheral"},
    {"label": "B", "body": "eventual"},
    {"label": "C", "body": "personal"},
    {"label": "D", "body": "national"}]'::jsonb,
  'D', 'Why D is correct: The blank contrasts with “individual,” and the example is a song about “China’s prowess” in manufacturing. The wealth being celebrated belongs to the whole country: it is national.

Why the others are wrong
A: Peripheral means on the edge or minor, which is not the opposite of individual.
B: The contrast is about whose wealth it is, not when it will arrive.
C: Personal means the same as individual here, so there would be no contrast.',
  'published', 'words_in_context');

-- Q164 · Sweetbitter
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q164', 'craft_and_structure',
  'Stephanie Danler''s coming-of-age novel Sweetbitter excels in evoking the tastes and textures of foods. At one point, the novel''s protagonist leads readers through a vivid ______ experience by calling forth the nuanced yet alluring flavors of naturally-grown tomatoes.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 36s.',
  '[
    {"label": "A", "body": "sensory"},
    {"label": "B", "body": "theatrical"},
    {"label": "C", "body": "social"},
    {"label": "D", "body": "cinematic"}]'::jsonb,
  'A', 'Why A is correct: The novel evokes “tastes and textures,” and this passage calls up “flavors.” An experience of taste and touch is a sensory one.

Why the others are wrong
B: Nothing in the description involves a stage or exaggerated display.
C: The focus is on the flavor of tomatoes, not on dealings between people.
D: Film works through sight and sound; the clue here is flavor.',
  'published', 'words_in_context');

-- Q165 · Household e-waste
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q165', 'craft_and_structure',
  'Electronic waste or "e-waste" products such as unused cables, broken appliances, and obsolete computer components are part of an environmental problem that might be ______ as individual households perform routine cleaning. Many homes have individual drawers where e-waste items collect; once discarded, these items often end up in landfills rather than in the e-waste recycling centers best suited to making e-waste less of an environmental liability.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 52% of its users answer it correctly, in 37s on average; the middle half of correct answers take 23s to 59s.',
  '[
    {"label": "A", "body": "exacerbated"},
    {"label": "B", "body": "disassociated"},
    {"label": "C", "body": "supplanted"},
    {"label": "D", "body": "ameliorated"}]'::jsonb,
  'A', 'Why A is correct: When households clear out their drawers, the items “often end up in landfills” and not in the recycling centers that would reduce the harm. Cleaning therefore makes the problem worse, or exacerbates it.

Why the others are wrong
B: Cleaning adds to the problem, so the two are linked, not separated.
C: To supplant is to replace, and no other problem takes this one’s place.
D: Ameliorated means improved. Cleaning may sound helpful, but sending e-waste to landfills does the opposite.',
  'published', 'words_in_context');

-- Q166 · Javanese roofs
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q166', 'craft_and_structure',
  'Javanese architecture has employed a time-honored "vocabulary" of structural and schematic choices to ______ social status, particularly in the construction of single-story homes. For instance, there are three well-known roof configurations—omah kampung, omah limasan, and omah joglo—that signify increasing levels of wealth, with omah joglo often assigned to the central structure in a prosperous household.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 63% of its users answer it correctly, in 34s on average; the middle half of correct answers take 20s to 56s.',
  '[
    {"label": "A", "body": "obfuscate"},
    {"label": "B", "body": "denote"},
    {"label": "C", "body": "question"},
    {"label": "D", "body": "predict"}]'::jsonb,
  'B', 'Why B is correct: The example shows roof types that “signify increasing levels of wealth.” Design choices that work as signs of status denote it.

Why the others are wrong
A: To obfuscate is to make unclear, but the roofs make a household’s standing plain.
C: The roofs display social rank; they do not challenge it.
D: The roofs show the status a household has, not one it will have later.',
  'published', 'words_in_context');

-- Q167 · Zaha Hadid
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q167', 'craft_and_structure',
  'Iraqi-British architect Zaha Hadid drew upon ______ artistic vocabularies in her buildings and her works of visual art: while the swooping contours of Hadid''s structures recall the precise curves of American architect Frank Lloyd Wright, the shard-like shapes of her paintings are indebted to the disorienting geometries of Russian painters like Kazimir Malevich.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 66% of its users answer it correctly, in 30s on average; the middle half of correct answers take 19s to 47s.',
  '[
    {"label": "A", "body": "divergent"},
    {"label": "B", "body": "identical"},
    {"label": "C", "body": "obscure"},
    {"label": "D", "body": "counterintuitive"}]'::jsonb,
  'A', 'Why A is correct: After the colon, “while” contrasts two sources: Wright’s “precise curves” for the buildings and Malevich’s “disorienting geometries” for the paintings. Styles that differ this much are divergent.

Why the others are wrong
B: Curves and shards are set against each other, so the sources are not the same.
C: The text says nothing about these artists being little known or hard to understand.
D: “Disorienting” describes only Malevich’s shapes; the sentence as a whole is about difference, not about defying common sense.',
  'published', 'words_in_context');

-- Q168 · Hard Times: “mistake”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q168', 'craft_and_structure',
  'The following text is from Charles Dickens''s 1854 novel Hard Times. In this portion of the text, the reader meets Stephen Blackpool, a factory worker.

It is said that every life has its roses and thorns; there seemed, however, to have been a misadventure or mistake in Stephen''s case, whereby somebody else had become possessed of his roses, and he had become possessed of the same somebody else''s thorns in addition to his own. He had known, to use his words, a peck of trouble.',
  null,
  'As used in the text, what does the word “mistake” most nearly mean?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 41s on average; the middle half of correct answers take 25s to 1:03.',
  '[
    {"label": "A", "body": "Detriment"},
    {"label": "B", "body": "Inaccuracy"},
    {"label": "C", "body": "Folly"},
    {"label": "D", "body": "Inattentiveness"}]'::jsonb,
  'B', 'Why B is correct: Dickens jokes that life’s roses and thorns were handed out wrongly: Stephen’s roses went to someone else, and he got that person’s thorns. The “mistake” is an error in who received what, an inaccuracy.

Why the others are wrong
A: Stephen was harmed, but that is the result; the word names the mix-up that caused it.
C: Folly would blame someone’s foolishness, and Stephen did nothing foolish.
D: Nobody is said to have been careless; the text describes only the wrong outcome.',
  'published', 'words_in_context');

-- Q169 · Sor Juana Inés de la Cruz
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q169', 'craft_and_structure',
  'The versatile 17th-century Mexican poet and dramatist Sor Juana Inés de la Cruz drew upon her wide-ranging background in literature and language in crafting her writings. During her lifetime, she studied Latin, Greek, and the Aztec-derived Nahuatl, taking guidance from each language; her writings accordingly represent a ______ of European and American cultures.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 81% of its users answer it correctly, in 25s on average; the middle half of correct answers take 15s to 40s.',
  '[
    {"label": "A", "body": "disclosure"},
    {"label": "B", "body": "muddling"},
    {"label": "C", "body": "convergence"},
    {"label": "D", "body": "tumult"}]'::jsonb,
  'C', 'Why C is correct: “Accordingly” ties the blank to what comes before: she took guidance from European languages and from Nahuatl alike. Her writing is where the two cultures meet, a convergence.

Why the others are wrong
A: Disclosure is the revealing of something hidden, and neither culture was a secret.
B: Muddling suggests confusion, while the text praises a “versatile” writer who used each source.
D: Tumult is noisy disorder, which nothing in the passage supports.',
  'published', 'words_in_context');

-- Q170 · El Anatsui
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q170', 'craft_and_structure',
  'El Anatsui specializes in ______ an impression of fluidity while working with materials that are anything but fluid. Major works by this resourceful sculptor resemble vast expanses of billowing fabric—indicating Anatsui''s resistance to artworks "being things that are fixed"—yet are in fact composed of fixed materials such as aluminum and copper wire.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 25s on average; the middle half of correct answers take 15s to 44s.',
  '[
    {"label": "A", "body": "withholding"},
    {"label": "B", "body": "generating"},
    {"label": "C", "body": "destabilizing"},
    {"label": "D", "body": "recalling"}]'::jsonb,
  'B', 'Why B is correct: The finished works “resemble vast expanses of billowing fabric” even though they are made of metal. The sculptor creates that look of fluidity, so generating is the word needed.

Why the others are wrong
A: The works plainly give this impression; it is not held back.
C: To destabilize the impression would be to undermine the effect the works achieve.
D: The impression is made by the works themselves, not remembered from the past.',
  'published', 'words_in_context');

-- Q171 · The uncanny valley
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q171', 'craft_and_structure',
  'The "uncanny valley" is the name for a phenomenon that is prominent in science fiction films and that is often ______ for spectators: the surreal appearance of partially but not completely human-like figures, such as zombies and humanoid extraterrestrials, causes viewers to react with emotions ranging from nervous laughter to outright revulsion.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 69% of its users answer it correctly, in 20s on average; the middle half of correct answers take 11s to 38s.',
  '[
    {"label": "A", "body": "unsettling"},
    {"label": "B", "body": "confusing"},
    {"label": "C", "body": "liberating"},
    {"label": "D", "body": "enjoyable"}]'::jsonb,
  'A', 'Why A is correct: The colon introduces how viewers respond: from “nervous laughter to outright revulsion.” Something that causes unease and disgust is unsettling.

Why the others are wrong
B: Viewers are uneasy, but nothing says that they fail to understand what they see.
C: Nervousness and revulsion are not feelings of freedom.
D: The laughter is nervous, and revulsion is strong disgust, so pleasure does not fit.',
  'published', 'words_in_context');

-- Q172 · Early English dictionaries
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q172', 'craft_and_structure',
  'Early English dictionaries, which attained prominence during the Renaissance, incorporated common words, more obscure words based on Latin and Greek roots, and numerous profession-specific terms from law, science, and astronomy, thus forming expansive and fundamentally ______ collections of knowledge.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 45% of its users answer it correctly, in 36s on average; the middle half of correct answers take 24s to 54s.',
  '[
    {"label": "A", "body": "inevitable"},
    {"label": "B", "body": "facile"},
    {"label": "C", "body": "miscellaneous"},
    {"label": "D", "body": "exculpatory"}]'::jsonb,
  'C', 'Why C is correct: “Thus” sums up the list: common words, obscure words, and terms from several professions. A collection of many different kinds of things is miscellaneous.

Why the others are wrong
A: A varied list of contents does not show that the dictionaries were bound to appear.
B: Facile means too simple or superficial, which clashes with “expansive” and with obscure and technical words.
D: Exculpatory means clearing someone of blame, and no one is accused of anything.',
  'published', 'words_in_context');

-- Q173 · Uncle Vanya: “fit”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q173', 'craft_and_structure',
  'The following text is from Anton Chekhov''s 1897 play Uncle Vanya.

ASTROFF: I have come to see your husband. You wrote me that he had rheumatism and I know not what else, and that he was very ill, but he appears to be as lively as a cricket.
HELENA: He had a fit of the blues yesterday evening and complained of pains in his legs, but he seems all right again to-day.
ASTROFF: And I galloped over here twenty miles at break-neck speed! No matter, though, it is not the first time.',
  null,
  'As used in the text, what does the word “fit” most nearly mean?',
  'easy', 'OnePrep rates this easy: 74% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 34s.',
  '[
    {"label": "A", "body": "Structure"},
    {"label": "B", "body": "Suitability"},
    {"label": "C", "body": "Case"},
    {"label": "D", "body": "Position"}]'::jsonb,
  'C', 'Why C is correct: Helena is reporting a passing illness: her husband was low “yesterday evening” but “seems all right again to-day.” A fit of the blues is a short bout, or case, of them.

Why the others are wrong
A: Low spirits are not something built or arranged.
B: “Fit” can mean how well something suits, but nothing is being matched here.
D: Neither a place nor a posture is described, only a brief spell of gloom.',
  'published', 'words_in_context');

-- Q174 · Sigmar Polke
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q174', 'craft_and_structure',
  'It has been observed that German artist Sigmar Polke did not ______ any one style or material for long. Shifting his focus constantly, Polke dabbled in photography, printmaking, and painting while frequently changing his favored colors and motifs.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 80% of its users answer it correctly, in 16s on average; the middle half of correct answers take 10s to 28s.',
  '[
    {"label": "A", "body": "linger over"},
    {"label": "B", "body": "dispute"},
    {"label": "C", "body": "magnify"},
    {"label": "D", "body": "flee from"}]'::jsonb,
  'A', 'Why A is correct: The second sentence shows Polke “shifting his focus constantly” among art forms, colors, and motifs. An artist who keeps moving on does not stay with one style for long, so he did not linger over any of them.

Why the others are wrong
B: To dispute is to argue against; the text is about how long Polke kept to a style, not whether he objected to it.
C: To magnify is to enlarge or exaggerate, which has nothing to do with changing focus.
D: Polke did keep leaving styles behind, so saying that he did not flee from them would work against the second sentence.',
  'published', 'words_in_context');

-- Q175 · The School for Scandal: “awkward”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q175', 'craft_and_structure',
  'The following text is from Richard Brinsley Sheridan''s 1777 play The School for Scandal. In this scene, Charles is displaying a group of family portraits to his visitor, Sir Oliver, who is posing as a moneylender named Mr. Premium.

CHARLES: The merit of these [paintings] is the inveterate likeness—all stiff and awkward as the originals, and like nothing in human nature besides.
SIR OLIVER: Ah! we shall never see such figures of men again.
CHARLES: I hope not. Well, you see, Master Premium, what a domestic character I am; here I sit of an evening surrounded by my family.',
  null,
  'As used in the text, what does the word “awkward” most nearly mean?',
  'medium', 'OnePrep rates this medium: 70% of its users answer it correctly, in 33s on average; the middle half of correct answers take 19s to 54s.',
  '[
    {"label": "A", "body": "Unlucky"},
    {"label": "B", "body": "Inelegant"},
    {"label": "C", "body": "Inappropriate"},
    {"label": "D", "body": "Unmanageable"}]'::jsonb,
  'B', 'Why B is correct: Charles is mocking how his relatives look, both on canvas and in life. Paired with “stiff” and followed by “like nothing in human nature,” “awkward” means lacking grace: inelegant.

Why the others are wrong
A: The joke is about the figures’ appearance, not their fortunes.
C: “Awkward” can describe an unsuitable remark or moment, but here it describes how people look and hold themselves.
D: An awkward object can be hard to handle, but Charles is not talking about moving the paintings or controlling his relatives.',
  'published', 'words_in_context');

-- Q176 · Electrons and “teleporting”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q176', 'craft_and_structure',
  'Charged particles such as electrons may be capable of "teleporting" not by instantaneously changing position but by channeling information to one another without physical contact, and these long-distance, high-speed ______ could help engineers to develop quantum computers.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 23s on average; the middle half of correct answers take 15s to 38s.',
  '[
    {"label": "A", "body": "exceptions"},
    {"label": "B", "body": "reversals"},
    {"label": "C", "body": "dynamics"},
    {"label": "D", "body": "origins"}]'::jsonb,
  'C', 'Why C is correct: “These” points back to what the electrons do: “channeling information to one another without physical contact.” Patterns of interaction like this, which can be “long-distance” and “high-speed,” are dynamics.

Why the others are wrong
A: No rule is stated for the electrons to break, so nothing here is an exception.
B: The particles pass information along; nothing is said to turn back or change direction.
D: The text describes how the particles behave, not where they came from.',
  'published', 'words_in_context');

-- Q177 · An Ideal Husband: “stood apart from”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q177', 'craft_and_structure',
  'The following text is from Oscar Wilde''s 1895 play An Ideal Husband.

LADY GERTRUDE CHILTERN: Robert, tell me why you are going to do this dishonorable thing!
SIR ROBERT CHILTERN: Gertrude, you have no right to use that word. I told you it was a question of rational compromise. It is no more than that.
LADY GERTRUDE CHILTERN: Robert, that is all very well for other men, for men who treat life simply as a sordid speculation; but not for you, Robert, not for you. You are different. All your life you have stood apart from others. You have never let the world soil you.',
  null,
  'As used in the text, what does the phrase “stood apart from” most nearly mean?',
  'hard', 'OnePrep rates this hard: 66% of its users answer it correctly, in 39s on average; the middle half of correct answers take 26s to 59s.',
  '[
    {"label": "A", "body": "Refused to acknowledge"},
    {"label": "B", "body": "Proven superior to"},
    {"label": "C", "body": "Been ostracized by"},
    {"label": "D", "body": "Yielded to"}]'::jsonb,
  'B', 'Why B is correct: Lady Chiltern contrasts Robert with “other men” who treat life as “a sordid speculation” and adds that he has “never let the world soil you.” In her eyes he has been morally better than they are, so the phrase means proven superior to.

Why the others are wrong
A: She is praising how he has lived, not saying that he ignored other people.
C: To be ostracized is to be shut out by others, but she describes a difference in character that she admires.
D: Yielding to others is what she fears he is about to do, the opposite of what he has done “all your life.”',
  'published', 'words_in_context');

-- Q178 · “The Silver Leaves”: “seat”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q178', 'craft_and_structure',
  'The following text is from Sui Sin Far''s 1912 short story "The Silver Leaves."

At sundown, the guests with their presents began streaming into the house of Man You. Amongst them was a little old woman. She was not as well off as the other guests, but because she was the oldest of all the company, she was given the seat of honor.',
  null,
  'As used in the text, what does the word “seat” most nearly mean?',
  'medium', 'OnePrep rates this medium: 90% of its users answer it correctly, in 22s on average; the middle half of correct answers take 15s to 33s.',
  '[
    {"label": "A", "body": "Foundation"},
    {"label": "B", "body": "Place"},
    {"label": "C", "body": "Premise"},
    {"label": "D", "body": "Source"}]'::jsonb,
  'B', 'Why B is correct: The old woman is a guest at a gathering, and her age earns her a special position among “all the company.” The “seat of honor” is the place set aside for the most respected guest.

Why the others are wrong
A: A foundation is what something is built on; the woman is being seated, not supporting anything.
C: A premise is a statement on which an argument rests, and no argument is being made.
D: “Seat” can mean a center or origin, as in “seat of power,” but the guests are giving her a position, not a point of origin.',
  'published', 'words_in_context');

-- Q179 · “Bey Huslo”: “held up”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q179', 'craft_and_structure',
  'This text is adapted from the folktale "Bey Huslo," which appears in Alice Elizabeth Dracott''s 1906 collection Simla Village Tales.

Bey Huslo was a very extravagant woman, who was always being found fault with by her husband, who held up as her examples other women who were thrifty in their habits, and who saved money, and helped to make and build up their husbands'' homes.',
  null,
  'As used in the text, what does the phrase “held up” most nearly mean?',
  'easy', 'OnePrep rates this easy: 66% of its users answer it correctly, in 25s on average; the middle half of correct answers take 14s to 47s.',
  '[
    {"label": "A", "body": "Suspended"},
    {"label": "B", "body": "Hampered"},
    {"label": "C", "body": "Secured"},
    {"label": "D", "body": "Highlighted"}]'::jsonb,
  'D', 'Why D is correct: The husband finds fault with Bey Huslo and presents thrifty women as “examples” for her to follow. To hold people up as examples is to draw attention to them, so “held up” means highlighted.

Why the others are wrong
A: “Held up” can mean kept hanging, but the women are being talked about, not lifted.
B: “Held up” can mean delayed, but the husband is praising these women, not getting in their way.
C: The husband points to these women as models; he does not obtain them or make them safe.',
  'published', 'words_in_context');

-- Q180 · Homage to the Square
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q180', 'craft_and_structure',
  'Adhering throughout to a single schema of overlaid shapes, Josef Albers''s abstract painting series Homage to the Square manages to suggest a ______ possibilities in terms of color scheme. Vivid pink, red, and orange hues as well as more somber browns, grays, and blacks are but a few of the colors used by Albers in seemingly infinite configurations.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 29s on average; the middle half of correct answers take 19s to 47s.',
  '[
    {"label": "A", "body": "digression from"},
    {"label": "B", "body": "hypothesis about"},
    {"label": "C", "body": "scarcity of"},
    {"label": "D", "body": "plethora of"}]'::jsonb,
  'D', 'Why D is correct: The colors listed are “but a few” of those used, and the arrangements are “seemingly infinite.” Albers keeps to one layout yet suggests a very large number of color possibilities: a plethora of them.

Why the others are wrong
A: A digression wanders away from a subject, but color possibilities are exactly what the series explores.
B: A hypothesis is a claim to be tested; the paintings display color combinations without proposing a theory.
C: Scarcity means a shortage, the opposite of “seemingly infinite.”',
  'published', 'words_in_context');

-- Q181 · Christine de Pizan
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q181', 'craft_and_structure',
  'Scholars of early modern literature frequently and correctly cite Christine de Pizan as an outspoken feminist writer, one whose critique hinged on ______ other Renaissance writers. Her 1402 narrative The Tale of the Rose responded directly to Jean de Meun''s Romance of the Rose, pointedly referencing the earlier text to criticize its demeaning portrayal of women.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 44% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 52s.',
  '[
    {"label": "A", "body": "denial of"},
    {"label": "B", "body": "engagement with"},
    {"label": "C", "body": "obedience to"},
    {"label": "D", "body": "fervor for"}]'::jsonb,
  'B', 'Why B is correct: The example shows how her critique worked: she “responded directly” to another writer’s text and “pointedly” referred to it. Taking up another writer’s work in this way is engagement with it.

Why the others are wrong
A: She attacked what de Meun’s text said about women; she did not deny that he or his work existed.
C: Criticizing a “demeaning portrayal” is the reverse of obeying its author.
D: Fervor for these writers would be enthusiasm, but her response was critical.',
  'published', 'words_in_context');

-- Q182 · Rayon
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q182', 'craft_and_structure',
  'Rayon, a semi-synthetic fiber used in textiles, proves to be ______ purely synthetic and purely natural fibers by some measures. Wool (naturally sourced) and polyester (synthetically produced) are both more flexible than rayon is.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 63% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 35s.',
  '[
    {"label": "A", "body": "inferior to"},
    {"label": "B", "body": "supportive of"},
    {"label": "C", "body": "stronger than"},
    {"label": "D", "body": "redeemed by"}]'::jsonb,
  'A', 'Why A is correct: The second sentence gives one of the “measures”: a natural fiber and a synthetic one are “both more flexible than rayon.” On that measure rayon does worse than both, so it is inferior to them.

Why the others are wrong
B: The fibers are being compared; rayon is not said to help or hold up the others.
C: The only comparison given puts rayon behind the others, and it concerns flexibility, not strength.
D: Nothing suggests that the other fibers make up for rayon’s weakness.',
  'published', 'words_in_context');

-- Q183 · Inca agriculture
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q183', 'craft_and_structure',
  '______ the geography of the Andes Mountains, Inca agriculture was organized by altitude. At sea level, Incas farmed cotton and cocoa. At middle altitudes, Incas grew quinoa and potatoes. Finally, at the highest levels of the mountains, Incas set aside pastures where llamas grazed.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 28s.',
  '[
    {"label": "A", "body": "Prevented by"},
    {"label": "B", "body": "Dependent on"},
    {"label": "C", "body": "Celebrated by"},
    {"label": "D", "body": "Secondary to"}]'::jsonb,
  'B', 'Why B is correct: Each height had its own use: cotton at sea level, potatoes in the middle, llama pastures at the top. Farming “organized by altitude” was shaped by the mountains, so it was dependent on their geography.

Why the others are wrong
A: The Incas farmed at every level, so the mountains did not prevent agriculture.
C: Geography cannot celebrate anything, and praise is not the topic.
D: “Secondary to” would rank farming below geography in importance, but the text shows one shaping the other.',
  'published', 'words_in_context');

-- Q184 · Wassily Kandinsky
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q184', 'craft_and_structure',
  'Though perhaps best known for the abstract paintings that he produced from 1920 onwards, Russian-born artist Wassily Kandinsky is remarkably difficult for art critics to ______ a narrow style or ideology. After all, he composed visionary scenic paintings from roughly 1900 to 1910; later, he combined mystical musings with pragmatic principles of color and shape when his art became fully abstract.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 47% of its users answer it correctly, in 36s on average; the middle half of correct answers take 22s to 1:01.',
  '[
    {"label": "A", "body": "liberate from"},
    {"label": "B", "body": "situate within"},
    {"label": "C", "body": "inspect under"},
    {"label": "D", "body": "place alongside"}]'::jsonb,
  'B', 'Why B is correct: “After all” introduces the reason: Kandinsky moved from scenic paintings to abstraction and mixed the mystical with the pragmatic. An artist this varied is hard to fit inside one “narrow style,” or to situate within it.

Why the others are wrong
A: If he were hard to free from a narrow style, he would be stuck in one, but the text shows him working in several.
C: One inspects something under a light or a lens, not under a style.
D: To place him alongside a style would only set the two next to each other; the point is that no narrow category contains him.',
  'published', 'words_in_context');

-- Q185 · The Pilot: “conceal”
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q185', 'craft_and_structure',
  'The following text is from James Fenimore Cooper''s 1824 novel The Pilot.

The cliffs threw their dark shadows wide on the waters, and the gloom of the evening had so far advanced as to conceal the discontent that brooded over the ordinarily open brow of Barnstable as he sprang from the rocks into the boat, and took his seat by the side of the silent pilot. "Shove off," cried the lieutenant, in tones that his men knew must be obeyed.',
  null,
  'As used in the text, what does the word “conceal” most nearly mean?',
  'medium', 'OnePrep rates this medium: 50% of its users answer it correctly, in 29s on average; the middle half of correct answers take 17s to 50s.',
  '[
    {"label": "A", "body": "Obscure"},
    {"label": "B", "body": "Secure"},
    {"label": "C", "body": "Reposition"},
    {"label": "D", "body": "Bury"}]'::jsonb,
  'A', 'Why A is correct: Evening “gloom” and “dark shadows” are what do the concealing: they make the unhappy look on Barnstable’s face hard to see. To make something hard to see is to obscure it.

Why the others are wrong
B: The darkness does not lock up or protect his discontent.
C: His expression stays where it is; only the light has changed.
D: “Bury” suggests covering something with earth or pushing a feeling down, but here fading light simply hides his face from view.',
  'published', 'words_in_context');

-- Q186 · Pope's Essay on Criticism
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q186', 'craft_and_structure',
  'The following text is adapted from Alexander Pope''s 1711 poem "An Essay on Criticism."

Nature to all things fixed the limits fit,
And wisely curbed proud man''s pretending wit.
As on the land while here the ocean gains,
In other parts it leaves wide sandy plains;
Thus in the soul while memory prevails,
The solid power of understanding fails.',
  null,
  'As used in the text, what does the word “gains” most nearly mean?',
  'hard', 'OnePrep rates this hard: 68% of its users answer it correctly, in 33s on average; the middle half of correct answers take 19s to 56s.',
  '[
    {"label": "A", "body": "Improves"},
    {"label": "B", "body": "Encroaches"},
    {"label": "C", "body": "Multiplies"},
    {"label": "D", "body": "Profits"}]'::jsonb,
  'B', 'Why B is correct: The lines set two shores side by side: in one place the ocean "gains" on the land, while in others it pulls back and "leaves wide sandy plains." The opposite of drawing back from the land is moving in on it, so "gains" means encroaches, or advances onto territory that was not its own.

Why the others are wrong
A: Nothing in the lines says the ocean gets better; the contrast is between covering land and uncovering it.
C: The ocean does not increase in number. It takes ground in one spot and gives it up in another.
D: Profiting is a familiar sense of "gain," but the ocean is not earning a benefit here. It is spreading over the land.',
  'published', 'words_in_context');

-- Q187 · Shackleton's ship the Quest
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q187', 'craft_and_structure',
  'The Quest, a ship once commanded by the heroic Arctic and Antarctic explorer Ernest Shackleton, remained in use well after Shackleton''s ______ voyage. Shackleton died in 1922; the vessel of choice for Shackleton''s last adventure, the Quest sank in 1962, during a voyage just off the coast of Labrador, Canada.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 33s.',
  '[
    {"label": "A", "body": "strangest"},
    {"label": "B", "body": "final"},
    {"label": "C", "body": "finest"},
    {"label": "D", "body": "perfect"}]'::jsonb,
  'B', 'Why B is correct: The second sentence calls the trip on the Quest "Shackleton''s last adventure" and notes that Shackleton died in 1922, forty years before the ship sank. The missing word should match "last," and "final" does.

Why the others are wrong
A: The text never describes the voyage as odd; it only places it at the end of Shackleton''s life.
C: No judgment is made about how good this voyage was compared with others.
D: Nothing suggests the voyage went flawlessly. The clue is about when it happened, not how well it went.',
  'published', 'words_in_context');

-- Q188 · World-building in Faulkner
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q188', 'craft_and_structure',
  'World-building—which often involves the construction of imaginary communities and cultures by novelists—is especially prominent in relatively recent fantasy and science fiction, though by no means unique to these genres. The realistic novels of William Faulkner, for instance, ______ world-building ambitions generations before world-building became a staple of fantasy writing.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 28s on average; the middle half of correct answers take 18s to 47s.',
  '[
    {"label": "A", "body": "revisited"},
    {"label": "B", "body": "exhibited"},
    {"label": "C", "body": "renounced"},
    {"label": "D", "body": "overcame"}]'::jsonb,
  'B', 'Why B is correct: Faulkner is offered as an example ("for instance") of the claim that world-building is "by no means unique" to fantasy and science fiction. For the example to work, the realistic novels must have shown world-building ambitions, so "exhibited" fits.

Why the others are wrong
A: To revisit something is to return to it, but the text stresses that Faulkner''s novels came generations earlier, not that they went back to an older practice.
C: Novels that renounced, or gave up, world-building would be evidence against the claim they are meant to support.
D: Overcoming ambitions would treat them as an obstacle, and nothing in the text presents world-building as a problem.',
  'published', 'words_in_context');

-- Q189 · Niharika Rajput's paper birds
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q189', 'craft_and_structure',
  'New Delhi-based artist Niharika Rajput specializes in acutely realistic bird sculptures, each one the outcome of a ______ construction process that involves Rajput shaping a bird''s body with wire and covering it with thousands of paper feathers. According to a 2020 interview, her "ultimate aim is to cover all species of birds in the world," a goal that attests to Rajput''s devotion but that even she sees as exorbitantly ambitious.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 86% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 39s.',
  '[
    {"label": "A", "body": "proprietary"},
    {"label": "B", "body": "frivolous"},
    {"label": "C", "body": "satisfactory"},
    {"label": "D", "body": "meticulous"}]'::jsonb,
  'D', 'Why D is correct: The process produces "acutely realistic" birds and involves covering a wire body with "thousands of paper feathers." Work that detailed calls for extreme care, which is what "meticulous" means.

Why the others are wrong
A: A proprietary process is one that is privately owned or protected. The text describes how painstaking the work is, not who holds the rights to it.
B: Frivolous means lacking seriousness, which clashes with the "devotion" the text credits to Rajput.
C: Satisfactory means merely good enough, too weak for a process that yields such realistic results from thousands of pieces.',
  'published', 'words_in_context');

-- Q190 · George Marshall's reputation
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q190', 'craft_and_structure',
  'Diplomat and military commander George Marshall''s ______ rests upon the Marshall Plan. A massive humanitarian and economic effort to rebuild Europe after World War II, this initiative ensured a powerful legacy for Marshall himself.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 31s.',
  '[
    {"label": "A", "body": "reputation"},
    {"label": "B", "body": "forecast"},
    {"label": "C", "body": "question"},
    {"label": "D", "body": "multitude"}]'::jsonb,
  'A', 'Why A is correct: The second sentence explains the first: the plan "ensured a powerful legacy for Marshall himself." What rests on the plan is therefore how Marshall is remembered and regarded, which is a "reputation."

Why the others are wrong
B: A forecast is a prediction, but the text looks back at what Marshall accomplished.
C: The text raises no question that Marshall asked; it describes the lasting regard the plan earned.
D: A multitude is a large number of people or things, which makes no sense as something of Marshall''s that rests on a plan.',
  'published', 'words_in_context');

-- Q191 · Urumin and flu treatments
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q191', 'craft_and_structure',
  'Naturally found on the skin of the Hydrophylax bahuvistara frog, urumin peptide molecules are ______ quite useful in the development of flu treatments, but researchers would need to create synthetic versions of these peptides to make them medically effective for humans.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 25s on average; the middle half of correct answers take 15s to 44s.',
  '[
    {"label": "A", "body": "deliberately"},
    {"label": "B", "body": "simply"},
    {"label": "C", "body": "unfortunately"},
    {"label": "D", "body": "potentially"}]'::jsonb,
  'D', 'Why D is correct: After "but," the text says researchers "would need to" make synthetic versions before the peptides could work for people. Their usefulness is a possibility that depends on further work, so "potentially" is the right qualifier.

Why the others are wrong
A: Molecules cannot be useful on purpose; "deliberately" describes choices made by someone.
B: "Simply" would make the usefulness plain and settled, yet the rest of the sentence adds a condition that has not been met.
C: Being useful for flu treatments is good news, so there is nothing unfortunate about it.',
  'published', 'words_in_context');

-- Q192 · Takaki's A Different Mirror
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q192', 'craft_and_structure',
  'In explaining the title A Different Mirror for his own historical account of multiculturalism and immigration, Ronald Takaki has acknowledged that metaphorical "mirrors" have been ______ by earlier historians such as Carlos Fuentes (author of The Buried Mirror) and Barbara W. Tuchman (author of A Distant Mirror). Takaki''s analysis, however, is "different" in its expanded scope and intensified self-consciousness.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 28s on average; the middle half of correct answers take 16s to 47s.',
  '[
    {"label": "A", "body": "gathered"},
    {"label": "B", "body": "celebrated"},
    {"label": "C", "body": "utilized"},
    {"label": "D", "body": "eschewed"}]'::jsonb,
  'C', 'Why C is correct: The two titles in parentheses both contain the word "Mirror," showing that these earlier writers had already put the metaphor to use. "Utilized" says exactly that, and it sets up the "however" that follows: Takaki uses the same image in a different way.

Why the others are wrong
A: Gathering suggests collecting many mirrors, but each author simply used the image in a title.
B: The titles show that the metaphor was used, not that the authors praised or honored it.
D: To eschew something is to avoid it on purpose, and the titles prove that these authors did the opposite.',
  'published', 'words_in_context');

-- Q193 · Adeyemi and Koolhaas in Lagos
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q193', 'craft_and_structure',
  'Architects Kunlé Adeyemi and Rem Koolhaas have collaborated since 1997 on a variety of projects to revitalize the Nigerian city of Lagos, often balancing ______ concerns (improving disorderly infrastructure, for instance) with idealistic images (pristine new shopping complexes, idyllic floating houses) of a reinvented urban landscape.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 25s on average; the middle half of correct answers take 16s to 42s.',
  '[
    {"label": "A", "body": "practical"},
    {"label": "B", "body": "vivid"},
    {"label": "C", "body": "scholarly"},
    {"label": "D", "body": "obscure"}]'::jsonb,
  'A', 'Why A is correct: The concerns are being balanced against "idealistic images," so the blank needs a word that contrasts with "idealistic." The example in parentheses, fixing "disorderly infrastructure," is a down-to-earth need, which makes the concerns "practical."

Why the others are wrong
B: "Vivid" would suit the images of floating houses better than the concerns, and it does not contrast with "idealistic."
C: Repairing infrastructure is a real-world task rather than an academic one.
D: Problems with a city''s infrastructure are plain to see, not little known or hard to understand.',
  'published', 'words_in_context');

-- Q194 · Edgeworth's The Bracelets
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q194', 'craft_and_structure',
  'The following text is from Maria Edgeworth''s 1804 short narrative The Bracelets; Or, Amiability and Industry Rewarded. Mrs. Villars works as a schoolteacher in the English countryside.

Mrs. Villars was impartially just. Her praise [the students] felt to be the reward of merit, and her blame they knew to be the necessary consequence of ill conduct; to the one, therefore, they patiently submitted, and in the other consciously rejoiced. They rose with fresh cheerfulness in the morning, eager to pursue their various occupations.',
  null,
  'As used in the text, what does the word “necessary” most nearly mean?',
  'medium', 'OnePrep rates this medium: 81% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 50s.',
  '[
    {"label": "A", "body": "Urgent"},
    {"label": "B", "body": "Appropriate"},
    {"label": "C", "body": "Formative"},
    {"label": "D", "body": "Productive"}]'::jsonb,
  'B', 'Why B is correct: Mrs. Villars is "impartially just": praise is "the reward of merit," and blame follows "ill conduct" in the same fair way. The students accept it patiently because they see it as deserved, so "necessary" here means appropriate, the fitting result of behaving badly.

Why the others are wrong
A: Nothing suggests that the blame has to come quickly; the point is that it is fair.
C: The text does not say that being blamed shaped the students'' characters, only that they recognized it as deserved.
D: The students'' eagerness for their work comes later. The word itself describes how blame relates to bad conduct, not what it produces.',
  'published', 'words_in_context');

-- Q195 · Italian menu items from elsewhere
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q195', 'craft_and_structure',
  'Casual patrons of Italian restaurants in the United States may be surprised to find that some "classic" menu items do not hail directly from Italy: the caesar salad, for one, was first concocted in the Mexican city of Tijuana, and garlic bread is a ______ American restaurateurs and lacks a traditional Italian equivalent.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 39s.',
  '[
    {"label": "A", "body": "departure for"},
    {"label": "B", "body": "creation of"},
    {"label": "C", "body": "memento from"},
    {"label": "D", "body": "performance by"}]'::jsonb,
  'B', 'Why B is correct: The sentence lists dishes that "do not hail directly from Italy." Just as the caesar salad was "first concocted" in Tijuana, garlic bread must have been first made by American restaurateurs, so it is a "creation of" theirs.

Why the others are wrong
A: A departure for the restaurateurs would mean it broke with their usual practice, but the sentence is about where the dish came from.
C: A memento is a keepsake, and garlic bread is presented as a menu item, not a souvenir.
D: A dish is made, not performed.',
  'published', 'words_in_context');

-- Q196 · Zipkin and data-poor species
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q196', 'craft_and_structure',
  'One obstacle to developing effective conservation tactics is the dearth of information about some at-risk species. Fortunately, it is possible to ______ the behavior of less studied animals using data collected on those that have been studied in depth, and Elise Zipkin of Michigan State University has been leading efforts of just this sort, evaluating the risks to "data-poor" animal populations by analyzing their "data-rich" counterparts.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 66% of its users answer it correctly, in 33s on average; the middle half of correct answers take 21s to 53s.',
  '[
    {"label": "A", "body": "extrapolate"},
    {"label": "B", "body": "ameliorate"},
    {"label": "C", "body": "bolster"},
    {"label": "D", "body": "nullify"}]'::jsonb,
  'A', 'Why A is correct: The blank names what researchers can do about little-studied animals "using data collected on those that have been studied in depth." Zipkin''s work, judging "data-poor" populations by analyzing "data-rich" ones, is an example. Extending known information to reach conclusions about something less known is what "extrapolate" means.

Why the others are wrong
B: To ameliorate is to make something bad better, but the goal here is to learn about the animals'' behavior, not to improve it.
C: Bolstering means strengthening or supporting. Data on other species can help predict behavior, but it cannot strengthen it.
D: To nullify is to cancel out, and nothing in the text suggests that researchers want to undo what the animals do.',
  'published', 'words_in_context');

-- Q197 · Graupel and snowflakes
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q197', 'craft_and_structure',
  'While drifting from the atmosphere to the ground, frozen precipitation takes a few different forms. One is graupel—bulky, bulbous, haphazardly shaped ice very different from the ______ snowflakes associated with wintry weather.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 35s.',
  '[
    {"label": "A", "body": "unavoidable"},
    {"label": "B", "body": "delicate"},
    {"label": "C", "body": "reserved"},
    {"label": "D", "body": "enduring"}]'::jsonb,
  'B', 'Why B is correct: Graupel is "bulky, bulbous, haphazardly shaped" and "very different from" the snowflakes, so the blank needs a word that contrasts with that description. "Delicate," meaning fine and finely formed, does.

Why the others are wrong
A: Whether snowflakes can be avoided has nothing to do with the contrast in shape and bulk.
C: "Reserved" describes a restrained person or something set aside, not the form of a snowflake.
D: The text compares how the two look, not how long they last.',
  'published', 'words_in_context');

-- Q198 · Dawoud Bey's Harlem portraits
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q198', 'craft_and_structure',
  'In the 1970s, Dawoud Bey rose to prominence with a series of black-and-white portraits of everyday residents of Harlem. Praised as candid and insightful, these images of African Americans by an African-American photographer can be understood as ______ to the 1969 exhibition Harlem on My Mind—which, despite its title, featured curiously few Black artists and was sketchy in its depiction of day-to-day Harlem life.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 32% of its users answer it correctly, in 38s on average; the middle half of correct answers take 23s to 1:02.',
  '[
    {"label": "A", "body": "a hindrance"},
    {"label": "B", "body": "a corrective"},
    {"label": "C", "body": "an exception"},
    {"label": "D", "body": "a buttress"}]'::jsonb,
  'B', 'Why B is correct: The exhibition had two weaknesses: "curiously few Black artists" and a "sketchy" picture of everyday Harlem. Bey''s portraits supply both missing pieces, being insightful images of ordinary residents made by a Black photographer. Something that makes up for another thing''s faults is "a corrective" to it.

Why the others are wrong
A: A hindrance gets in the way. The portraits came after the 1969 exhibition and could not have obstructed it.
C: An exception is a case that does not follow a general rule, but the exhibition is a single earlier event, not a rule. The portraits answer its failings.
D: A buttress supports or reinforces, while the portraits differ from the exhibition on exactly the points where it fell short.',
  'published', 'words_in_context');

-- Q200 · Venturi and Scott Brown
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q200', 'craft_and_structure',
  'The architecture of Robert Venturi and Denise Scott Brown, who worked jointly for over 50 years, is often celebrated as playful and forward-thinking. Nonetheless, Venturi and Scott Brown were motivated by ______ the architectural past, as attested by their painstaking 1991 restoration of a historic library at the University of Pennsylvania.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 50% of its users answer it correctly, in 30s on average; the middle half of correct answers take 18s to 49s.',
  '[
    {"label": "A", "body": "obliviousness to"},
    {"label": "B", "body": "parody of"},
    {"label": "C", "body": "eccentricities from"},
    {"label": "D", "body": "reverence for"}]'::jsonb,
  'D', 'Why D is correct: "Nonetheless" signals a contrast with "forward-thinking," and the evidence is a "painstaking" restoration of a historic library. Taking such care over an old building shows deep respect for the past, or "reverence for" it.

Why the others are wrong
A: Architects who were oblivious to the past would not carefully restore a historic building.
B: "Parody" may seem to go with "playful," but "nonetheless" turns away from that idea, and a painstaking restoration is not a joke at the past''s expense.
C: Eccentricities are odd habits or features. The library project shows respect for older architecture, not an interest in its quirks.',
  'published', 'words_in_context');

-- Q201 · Manoominikewin, the wild rice harvest
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q201', 'craft_and_structure',
  'Annually observed by Ojibwe communities in Minnesota, the Manoominikewin, or wild rice harvest, ______ its name from the crop in question. "Manoomin" is the Ojibwe word for wild rice and can also be translated as "good berry."',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 17s on average; the middle half of correct answers take 10s to 31s.',
  '[
    {"label": "A", "body": "gathers"},
    {"label": "B", "body": "returns"},
    {"label": "C", "body": "derives"},
    {"label": "D", "body": "remembers"}]'::jsonb,
  'C', 'Why C is correct: The second sentence shows the link: "Manoomin," the word for wild rice, appears inside "Manoominikewin." The harvest therefore gets its name from the crop, and "derives" means obtains from a source.

Why the others are wrong
A: Gathering suits the rice itself, but a harvest does not gather a name.
B: To return a name from something makes no sense; the text explains where the name comes from.
D: A harvest cannot remember, and the sentence is about the origin of the name, not about recalling it.',
  'published', 'words_in_context');

-- Q202 · Min Jin Lee's research
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q202', 'craft_and_structure',
  'Korean American author Min Jin Lee ______ in the world of finance while writing Free Food for Millionaires, her 2007 debut novel. In order to better depict the education of one of her central characters, the ambitious Ted Kim, she visited Harvard to audit the sort of business seminars that a real-life Ted would have absorbed.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 76% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 41s.',
  '[
    {"label": "A", "body": "critiqued her past"},
    {"label": "B", "body": "immersed herself"},
    {"label": "C", "body": "resumed her activities"},
    {"label": "D", "body": "depicted key figures"}]'::jsonb,
  'B', 'Why B is correct: The second sentence gives an example of what Lee did: she sat in on Harvard business seminars to portray a character''s education accurately. Going that far to learn about a field is immersing oneself in it.

Why the others are wrong
A: The text mentions no past of Lee''s in finance, let alone criticism of it. She is learning about the field for her book.
C: "Resumed" implies that Lee had been active in finance before and was going back, which the text does not say.
D: Ted Kim is a fictional character, and the second sentence describes Lee''s research rather than portraits of important people in finance.',
  'published', 'words_in_context');

-- Q204 · Jean Toomer's "Avey"
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q204', 'craft_and_structure',
  'The following text is from Jean Toomer''s 1923 short story "Avey." Here, a narrator retrospectively describes his infatuation with Avey, a young woman from his neighborhood.

Nothing I did seemed able to change Avey''s indifference to me. I played basket-ball, and when I''d make a long clean shot she''d clap with the others, louder than they, I thought. I''d meet her on the street, and there''d be no difference in the way she said hello.',
  null,
  'As used in the text, what does the word “change” most nearly mean?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 27s on average; the middle half of correct answers take 15s to 45s.',
  '[
    {"label": "A", "body": "Return"},
    {"label": "B", "body": "Revise"},
    {"label": "C", "body": "Alter"},
    {"label": "D", "body": "Adapt"}]'::jsonb,
  'C', 'Why C is correct: The narrator tries to impress Avey, yet there is "no difference in the way she said hello." None of the narrator''s efforts made Avey''s indifference any different, so "change" means alter.

Why the others are wrong
A: Returning suggests giving something back. The narrator wants Avey''s indifference to go away, not to give it back.
B: To revise is to rework something such as a piece of writing or a plan, which does not suit another person''s feelings.
D: To adapt is to adjust something to fit a new use or situation. The narrator wants the indifference to be different, not suited to a purpose.',
  'published', 'words_in_context');

-- Q205 · Groundwater and Earth's axis
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q205', 'craft_and_structure',
  'Pumping and redistributing groundwater can have a cumulative effect on how Earth as a whole rotates, as new findings from geophysicists at Seoul National University indicate. According to Ki-Weon Seo, the professor who led the study, groundwater ______ of this sort has shifted a cumulative 2,150 gigatons of water and has shifted Earth''s axis of rotation by more than 30 inches.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 75% of its users answer it correctly, in 27s on average; the middle half of correct answers take 16s to 46s.',
  '[
    {"label": "A", "body": "evaporation"},
    {"label": "B", "body": "purification"},
    {"label": "C", "body": "displacement"},
    {"label": "D", "body": "misuse"}]'::jsonb,
  'C', 'Why C is correct: "Of this sort" points back to "pumping and redistributing groundwater," and the sentence adds that the process "has shifted" an enormous quantity of water. Moving something from its original place is "displacement."

Why the others are wrong
A: Evaporation is water turning into vapor, but the text describes people pumping water and moving it elsewhere.
B: Purification would clean the water, and the text says nothing about its quality.
D: "Misuse" passes judgment on how the water is used. The text reports only that it was moved and what followed.',
  'published', 'words_in_context');

-- Q206 · Early special effects
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q206', 'craft_and_structure',
  'Early film directors deployed special effects that, though inventive, strike viewers as ______ when compared to the digital manipulations now available to filmmakers. For instance, magician-turned-director Georges Méliès relied on oversized cardboard cutouts in the 1902 silent film A Trip to the Moon.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 56% of its users answer it correctly, in 27s on average; the middle half of correct answers take 17s to 46s.',
  '[
    {"label": "A", "body": "brilliant"},
    {"label": "B", "body": "minimalistic"},
    {"label": "C", "body": "rudimentary"},
    {"label": "D", "body": "astonishing"}]'::jsonb,
  'C', 'Why C is correct: "Though inventive" sets up a contrast, so the blank must point to a limit of the early effects. The comparison with modern "digital manipulations" and the example of "cardboard cutouts" show what it is: the old techniques look basic. "Rudimentary" means basic or undeveloped.

Why the others are wrong
A: "Brilliant" is praise, so it would agree with "inventive" where the sentence needs a contrast.
B: "Minimalistic" describes a deliberately simple, pared-down style. Oversized cutouts are not pared down, and the text is about limited technology, not a chosen style.
D: "Astonishing" is also positive. Cardboard cutouts would not astonish viewers who are used to digital effects.',
  'published', 'words_in_context');

-- Q207 · Shortened assessments
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q207', 'craft_and_structure',
  'Although it is possible that ______ an academic assessment will have a beneficial impact on participants in an experiment, the ultimate effects of such shortening might not be especially straightforward. Faced with an abridged questionnaire, for instance, participants might devote more time to answering each item earnestly—or they might regard a quick survey as lacking in seriousness and thus provide cursory answers.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 33s on average; the middle half of correct answers take 19s to 55s.',
  '[
    {"label": "A", "body": "disseminating"},
    {"label": "B", "body": "truncating"},
    {"label": "C", "body": "recanting"},
    {"label": "D", "body": "deducing"}]'::jsonb,
  'B', 'Why B is correct: "Such shortening" refers back to the action in the blank, and the example is an "abridged questionnaire." The missing word must therefore mean making shorter, which is what "truncating" means.

Why the others are wrong
A: Disseminating an assessment would mean spreading it widely, which does not change its length.
C: To recant is to take back a statement or belief. An assessment is not a claim to be withdrawn, and nothing is being taken back.
D: To deduce is to work something out by reasoning. That is not something done to a questionnaire, and it has nothing to do with "shortening."',
  'published', 'words_in_context');

-- Q208 · Ottoman surgical innovations
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q208', 'craft_and_structure',
  'Several of the Ottoman Empire''s innovations in medicine, particularly in the field of surgery, have achieved a ______ of a remarkable sort. While the Empire itself collapsed in 1922, Ottoman surgeons from centuries earlier had been using scalpels, lancets, and other devices that remain commonplace in current practice.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 25s on average; the middle half of correct answers take 17s to 39s.',
  '[
    {"label": "A", "body": "longevity"},
    {"label": "B", "body": "meticulousness"},
    {"label": "C", "body": "notoriety"},
    {"label": "D", "body": "validation"}]'::jsonb,
  'A', 'Why A is correct: The second sentence contrasts an empire that "collapsed in 1922" with surgical devices, already in use centuries earlier, that "remain commonplace" today. What is remarkable is how long they have lasted, and "longevity" means long life or duration.

Why the others are wrong
B: Meticulousness is great care over details. It could describe a surgeon, but the text is about how long the devices have stayed in use.
C: Notoriety is fame for something bad, and the text presents these innovations as useful.
D: Validation is confirmation that something is sound. Continued use might hint at that, but the contrast between the fallen empire and the surviving tools is about lasting through time.',
  'published', 'words_in_context');

-- Q209 · Isotopes and Kik the mammoth
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q209', 'craft_and_structure',
  'Matthew Wooller specializes in the properties of isotopes, atoms of a single element that differ in atomic mass. For Wooller and for other interdisciplinary scientists, isotopes serve as "fingerprints," clues that in one memorable ______ aided Wooller in tracing the wanderings of a 17,000-year-old mammoth nicknamed Kik. And the key to such reconstruction? The isotopes that Wooller traced in one of Kik''s fossilized tusks.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 52% of its users answer it correctly, in 42s on average; the middle half of correct answers take 27s to 1:05.',
  '[
    {"label": "A", "body": "presentation"},
    {"label": "B", "body": "anomaly"},
    {"label": "C", "body": "inquiry"},
    {"label": "D", "body": "eccentricity"}]'::jsonb,
  'C', 'Why C is correct: The blank names the occasion on which isotope "clues" helped Wooller trace a mammoth''s movements. Using clues to reconstruct what happened is an investigation, and "inquiry" means just that.

Why the others are wrong
A: A presentation shares results with an audience. The text describes the work of finding those results.
B: An anomaly is something that departs from what is expected. The tracing of Kik''s travels is described as a successful use of Wooller''s usual methods, not an oddity.
D: An eccentricity is an odd habit or quirk, and serious scientific detective work is not presented as one.',
  'published', 'words_in_context');

-- Q210 · Webb telescope and Jupiter's equator
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q210', 'craft_and_structure',
  'Perhaps best known for capturing images of vast nebulae and scintillating star clusters, NASA''s James Webb Space Telescope can also focus on the ______ of an individual planet—for instance, in one recent investigation, the 3000-mile swath of rapidly-moving gas located at Jupiter''s equator. Here, the telescope''s data on this turbulent region may help astrophysicists to learn more about the planet''s famously turbulent atmosphere.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 31s on average; the middle half of correct answers take 20s to 48s.',
  '[
    {"label": "A", "body": "proximity"},
    {"label": "B", "body": "topography"},
    {"label": "C", "body": "validity"},
    {"label": "D", "body": "ambiguity"}]'::jsonb,
  'B', 'Why B is correct: "For instance" introduces an example of what the telescope can focus on: a wide band of moving gas at a particular place on Jupiter. The blank therefore needs a word for the features of a planet and where they lie. "Topography" refers to the arrangement of a place''s physical features.

Why the others are wrong
A: Proximity is nearness. The example describes a feature of Jupiter, not how close the planet is to anything.
C: Validity is the quality of being sound or well founded. It applies to arguments and data, not to planets.
D: Ambiguity is uncertainty of meaning. The telescope observes a definite region, and a planet does not have a meaning to be unclear about.',
  'published', 'words_in_context');

-- Q211 · Australia's fashion laureate
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q211', 'craft_and_structure',
  'Much as some countries cite poetic achievements by designating an acclaimed writer as "poet laureate," Australia regularly names a "fashion laureate" from among its most ______ and influential contemporary designers; one innovator who held this honorific post, Australian-Japanese designer Akira Isogawa, was even featured on an Australian postage stamp.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 46% of its users answer it correctly, in 33s on average; the middle half of correct answers take 21s to 53s.',
  '[
    {"label": "A", "body": "verifiable"},
    {"label": "B", "body": "presumptuous"},
    {"label": "C", "body": "erudite"},
    {"label": "D", "body": "exalted"}]'::jsonb,
  'D', 'Why D is correct: "Much as" compares the fashion laureate with a poet laureate, who is "an acclaimed writer." The designers must be similarly admired, and the word also has to pair with "influential." "Exalted" means held in very high regard.

Why the others are wrong
A: "Verifiable" means able to be checked or proved. It describes facts, not the standing of a designer.
B: "Presumptuous" means overly bold or arrogant. It is a criticism, and the title is an honor.
C: "Erudite" means learned or scholarly. That is a compliment, but the text praises the designers'' achievements and influence in fashion, not their book learning.',
  'published', 'words_in_context');

-- Q212 · The Japanese tea ceremony
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q212', 'craft_and_structure',
  'With origins in the Kamakura period of 1192 to 1333 A.D., the Japanese tea ceremony serves as a ______ the bustle of daily life; the traditional space of the ceremony, a detached wooden house known as a chashitsu, facilitates calm appreciation for the refreshments and serving wares central to Japanese practice.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 25s on average; the middle half of correct answers take 15s to 40s.',
  '[
    {"label": "A", "body": "symbol of"},
    {"label": "B", "body": "compromise with"},
    {"label": "C", "body": "retreat from"},
    {"label": "D", "body": "surrender to"}]'::jsonb,
  'C', 'Why C is correct: After the semicolon, the text describes a "detached" house that encourages "calm appreciation." Calm and separation are the opposite of "bustle," so the ceremony offers an escape from everyday busyness, or a "retreat from" it.

Why the others are wrong
A: A symbol of bustle would stand for busyness, but the ceremony is calm.
B: A compromise would mix the ceremony with the bustle. The detached house keeps the two apart.
D: Surrendering to the bustle would mean being overcome by it, the reverse of what the calm setting achieves.',
  'published', 'words_in_context');

-- Q213 · Claudia Rankine's Citizen
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q213', 'craft_and_structure',
  'Award-winning poet Claudia Rankine''s 2014 book Citizen: An American Lyric is a difficult work to ______. With its combination of visionary prose poetry, essay-like commentaries, short vignettes, and reproductions of visual art, this text is not open to easy categorization—but delivers insightful commentary on the historical inequalities faced by African Americans.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 18s on average; the middle half of correct answers take 11s to 33s.',
  '[
    {"label": "A", "body": "enjoy"},
    {"label": "B", "body": "classify"},
    {"label": "C", "body": "popularize"},
    {"label": "D", "body": "select"}]'::jsonb,
  'B', 'Why B is correct: The second sentence explains the difficulty: the book mixes so many forms that it "is not open to easy categorization." To "classify" something is to put it in a category.

Why the others are wrong
A: The text calls the book "insightful" and never suggests that readers have trouble enjoying it.
C: To popularize is to make widely liked or known. The book''s popularity is not discussed.
D: To select is to choose. The problem described is deciding what kind of book it is, not choosing it.',
  'published', 'words_in_context');

-- Q214 · How black holes feed
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q214', 'craft_and_structure',
  'Traditional models of black hole behavior posit that black holes consume light and matter in a relatively slow and orderly manner, feeding first on an "inner disc" and pulling the contents of an "outer disc" gradually inward—a model that researchers from Northwestern University have challenged with simulations of more ______ and more rapidly-feeding black holes.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 29s on average; the middle half of correct answers take 17s to 48s.',
  '[
    {"label": "A", "body": "turbulent"},
    {"label": "B", "body": "ambitious"},
    {"label": "C", "body": "incoherent"},
    {"label": "D", "body": "placid"}]'::jsonb,
  'A', 'Why A is correct: The simulations "challenged" the idea that black holes feed in a "slow and orderly manner." "More rapidly-feeding" answers "slow," so the blank should answer "orderly." "Turbulent," meaning violently unsettled, is that opposite.

Why the others are wrong
B: "Ambitious" describes someone with a strong desire to succeed. Black holes have no such aims, and the word does not contrast with "orderly."
C: "Incoherent" usually describes speech or ideas that do not make sense. It suggests confusion, not the violent physical motion that contrasts with orderly feeding.
D: "Placid" means calm, which would fit the traditional model that the researchers are challenging.',
  'published', 'words_in_context');

-- Q215 · Geometric shapes in modernist painting
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q215', 'craft_and_structure',
  'Geometric shapes appear in modernist paintings for a variety of reasons. Some modernists used squares, triangles, and circles to conjure a sense of orderliness. Russia''s Kazimir Malevich preferred to give the opposite ______: his geometric shapes are mystical and suggest vast, disorienting spaces.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 21s on average; the middle half of correct answers take 14s to 34s.',
  '[
    {"label": "A", "body": "refusal"},
    {"label": "B", "body": "performance"},
    {"label": "C", "body": "falsity"},
    {"label": "D", "body": "impression"}]'::jsonb,
  'D', 'Why D is correct: Some painters used shapes "to conjure a sense of orderliness," while Malevich''s "suggest vast, disorienting spaces." Both phrases concern the feeling that a painting gives its viewer, and the word for that is "impression."

Why the others are wrong
A: A refusal is a rejection of a request or offer. The text says what Malevich''s shapes suggest, not what the artist turned down.
B: A performance is given by an actor or musician. The text is about the effect of painted shapes.
C: Falsity is untruth. The text contrasts order with disorientation, not truth with lies.',
  'published', 'words_in_context');

-- Q216 · Job worries in large offices
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q216', 'craft_and_structure',
  'Workers in large offices sometimes worry about being ______ newer employees who will accept lower salaries. Yet, there are other reasons—like the implementation of new policies that increase efficiencies and make particular roles unnecessary—that certain workers could be dismissed.',
  null,
  'Which choice completes the text with the most logical and precise word or phrase?',
  'easy', 'OnePrep rates this easy: 90% of its users answer it correctly, in 14s on average; the middle half of correct answers take 9s to 24s.',
  '[
    {"label": "A", "body": "mentored by"},
    {"label": "B", "body": "grouped with"},
    {"label": "C", "body": "replaced by"},
    {"label": "D", "body": "mistaken for"}]'::jsonb,
  'C', 'Why C is correct: The second sentence gives "other reasons" that workers "could be dismissed," so the first sentence must describe one reason for dismissal too. Losing a job to someone who costs less is being "replaced by" that person.

Why the others are wrong
A: Being mentored is receiving guidance. It is not a reason for being dismissed.
B: Being grouped with new colleagues would not cost anyone a job.
D: Being mistaken for a newer employee is a mix-up over identity, which has nothing to do with lower salaries or dismissal.',
  'published', 'words_in_context');

-- Q217 · Scott, The Bride of Lammermoor
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q217', 'craft_and_structure',
  'The following text is from Walter Scott''s 1819 novel The Bride of Lammermoor.

Lord Ravenswood, the heir of this ruined family, was far from bending his mind to his new condition of life. In the civil war of 1689 he had espoused the sinking side, and although he had escaped without the forfeiture of life or land, his blood had been attainted, and his title abolished. He was now called Lord Ravenswood only in courtesy.',
  null,
  'As used in the text, what does the word “escaped” most nearly mean?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 34s on average; the middle half of correct answers take 22s to 53s.',
  '[
    {"label": "A", "body": "Emanated"},
    {"label": "B", "body": "Disappeared"},
    {"label": "C", "body": "Prevailed"},
    {"label": "D", "body": "Survived"}]'::jsonb,
  'D', 'Why D is correct: Ravenswood backed the losing side in a war but came through it "without the forfeiture of life or land." Someone who comes out of a dangerous event still alive has "survived" it.

Why the others are wrong
A: To emanate is to flow out from a source, as light or heat does. Ravenswood is a person coming through a war.
B: Ravenswood did not vanish. The text goes on to describe the loss of the title and what people called Ravenswood afterward.
C: To prevail is to win. Ravenswood had chosen "the sinking side" and was punished for it.',
  'published', 'words_in_context');

-- Q218 · Gogol, The Government Inspector
perform seed_bank_item(
  'ENG-PRACTICE-WIC-Q218', 'craft_and_structure',
  'The following text is from Nikolai Gogol''s 1836 play The Government Inspector. Khlestakov has just arrived at Anna''s hometown in the Russian countryside and is recounting his travels.

ANNA: You do me much honor. I don''t deserve it.
KHLESTAKOV: Why don''t you deserve it? You do deserve it, madam.
ANNA: I live in a village.
KHLESTAKOV: Well, after all, a village too has something. It has its hills and brooks. Of course it''s not to be compared with St. Petersburg. Ah, St. Petersburg! What a life, to be sure! Maybe you think I am only a copying clerk. No, I am on a friendly footing with the chief of our department.',
  null,
  'As used in the text, what does the word “compared” most nearly mean?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 26s on average; the middle half of correct answers take 15s to 42s.',
  '[
    {"label": "A", "body": "Generalized"},
    {"label": "B", "body": "Studied"},
    {"label": "C", "body": "Equated"},
    {"label": "D", "body": "Measured"}]'::jsonb,
  'C', 'Why C is correct: Khlestakov grants that a village "has something" but then exclaims, "Ah, St. Petersburg! What a life, to be sure!" The point is that the village is not on the same level as the city. "Not to be compared with" here means not to be treated as equal to, or "equated" with.

Why the others are wrong
A: To generalize is to draw a broad conclusion from particular cases. Khlestakov is ranking two places, not drawing a general rule.
B: To study is to examine closely. Khlestakov is not talking about investigating the village.
D: "Measured" suggests finding an amount or size. Khlestakov is saying that the village cannot match the city, not that something cannot be measured.',
  'published', 'words_in_context');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-WIC-Q%';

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
    'ENG-PRACTICE-WIC-Q1',
    'ENG-PRACTICE-WIC-Q2',
    'ENG-PRACTICE-WIC-Q3',
    'ENG-PRACTICE-WIC-Q4',
    'ENG-PRACTICE-WIC-Q5',
    'ENG-PRACTICE-WIC-Q6',
    'ENG-PRACTICE-WIC-Q7',
    'ENG-PRACTICE-WIC-Q8',
    'ENG-PRACTICE-WIC-Q9',
    'ENG-PRACTICE-WIC-Q10',
    'ENG-PRACTICE-WIC-Q12',
    'ENG-PRACTICE-WIC-Q13',
    'ENG-PRACTICE-WIC-Q14',
    'ENG-PRACTICE-WIC-Q15',
    'ENG-PRACTICE-WIC-Q16',
    'ENG-PRACTICE-WIC-Q17',
    'ENG-PRACTICE-WIC-Q18',
    'ENG-PRACTICE-WIC-Q19',
    'ENG-PRACTICE-WIC-Q20',
    'ENG-PRACTICE-WIC-Q22',
    'ENG-PRACTICE-WIC-Q23',
    'ENG-PRACTICE-WIC-Q24',
    'ENG-PRACTICE-WIC-Q25',
    'ENG-PRACTICE-WIC-Q26',
    'ENG-PRACTICE-WIC-Q27',
    'ENG-PRACTICE-WIC-Q28',
    'ENG-PRACTICE-WIC-Q29',
    'ENG-PRACTICE-WIC-Q30',
    'ENG-PRACTICE-WIC-Q32',
    'ENG-PRACTICE-WIC-Q33',
    'ENG-PRACTICE-WIC-Q34',
    'ENG-PRACTICE-WIC-Q35',
    'ENG-PRACTICE-WIC-Q36',
    'ENG-PRACTICE-WIC-Q37',
    'ENG-PRACTICE-WIC-Q38',
    'ENG-PRACTICE-WIC-Q39',
    'ENG-PRACTICE-WIC-Q40',
    'ENG-PRACTICE-WIC-Q43',
    'ENG-PRACTICE-WIC-Q44',
    'ENG-PRACTICE-WIC-Q45',
    'ENG-PRACTICE-WIC-Q46',
    'ENG-PRACTICE-WIC-Q47',
    'ENG-PRACTICE-WIC-Q48',
    'ENG-PRACTICE-WIC-Q49',
    'ENG-PRACTICE-WIC-Q50',
    'ENG-PRACTICE-WIC-Q52',
    'ENG-PRACTICE-WIC-Q53',
    'ENG-PRACTICE-WIC-Q54',
    'ENG-PRACTICE-WIC-Q55',
    'ENG-PRACTICE-WIC-Q56',
    'ENG-PRACTICE-WIC-Q57',
    'ENG-PRACTICE-WIC-Q58',
    'ENG-PRACTICE-WIC-Q59',
    'ENG-PRACTICE-WIC-Q60',
    'ENG-PRACTICE-WIC-Q62',
    'ENG-PRACTICE-WIC-Q63',
    'ENG-PRACTICE-WIC-Q64',
    'ENG-PRACTICE-WIC-Q65',
    'ENG-PRACTICE-WIC-Q66',
    'ENG-PRACTICE-WIC-Q67',
    'ENG-PRACTICE-WIC-Q68',
    'ENG-PRACTICE-WIC-Q69',
    'ENG-PRACTICE-WIC-Q70',
    'ENG-PRACTICE-WIC-Q71',
    'ENG-PRACTICE-WIC-Q72',
    'ENG-PRACTICE-WIC-Q73',
    'ENG-PRACTICE-WIC-Q74',
    'ENG-PRACTICE-WIC-Q76',
    'ENG-PRACTICE-WIC-Q77',
    'ENG-PRACTICE-WIC-Q78',
    'ENG-PRACTICE-WIC-Q79',
    'ENG-PRACTICE-WIC-Q80',
    'ENG-PRACTICE-WIC-Q81',
    'ENG-PRACTICE-WIC-Q82',
    'ENG-PRACTICE-WIC-Q83',
    'ENG-PRACTICE-WIC-Q84',
    'ENG-PRACTICE-WIC-Q85',
    'ENG-PRACTICE-WIC-Q86',
    'ENG-PRACTICE-WIC-Q87',
    'ENG-PRACTICE-WIC-Q88',
    'ENG-PRACTICE-WIC-Q89',
    'ENG-PRACTICE-WIC-Q90',
    'ENG-PRACTICE-WIC-Q91',
    'ENG-PRACTICE-WIC-Q92',
    'ENG-PRACTICE-WIC-Q93',
    'ENG-PRACTICE-WIC-Q94',
    'ENG-PRACTICE-WIC-Q95',
    'ENG-PRACTICE-WIC-Q96',
    'ENG-PRACTICE-WIC-Q97',
    'ENG-PRACTICE-WIC-Q98',
    'ENG-PRACTICE-WIC-Q99',
    'ENG-PRACTICE-WIC-Q100',
    'ENG-PRACTICE-WIC-Q101',
    'ENG-PRACTICE-WIC-Q102',
    'ENG-PRACTICE-WIC-Q103',
    'ENG-PRACTICE-WIC-Q104',
    'ENG-PRACTICE-WIC-Q105',
    'ENG-PRACTICE-WIC-Q106',
    'ENG-PRACTICE-WIC-Q107',
    'ENG-PRACTICE-WIC-Q108',
    'ENG-PRACTICE-WIC-Q109',
    'ENG-PRACTICE-WIC-Q110',
    'ENG-PRACTICE-WIC-Q111',
    'ENG-PRACTICE-WIC-Q112',
    'ENG-PRACTICE-WIC-Q113',
    'ENG-PRACTICE-WIC-Q114',
    'ENG-PRACTICE-WIC-Q115',
    'ENG-PRACTICE-WIC-Q116',
    'ENG-PRACTICE-WIC-Q117',
    'ENG-PRACTICE-WIC-Q118',
    'ENG-PRACTICE-WIC-Q119',
    'ENG-PRACTICE-WIC-Q120',
    'ENG-PRACTICE-WIC-Q121',
    'ENG-PRACTICE-WIC-Q122',
    'ENG-PRACTICE-WIC-Q123',
    'ENG-PRACTICE-WIC-Q124',
    'ENG-PRACTICE-WIC-Q125',
    'ENG-PRACTICE-WIC-Q126',
    'ENG-PRACTICE-WIC-Q127',
    'ENG-PRACTICE-WIC-Q128',
    'ENG-PRACTICE-WIC-Q129',
    'ENG-PRACTICE-WIC-Q130',
    'ENG-PRACTICE-WIC-Q131',
    'ENG-PRACTICE-WIC-Q132',
    'ENG-PRACTICE-WIC-Q133',
    'ENG-PRACTICE-WIC-Q134',
    'ENG-PRACTICE-WIC-Q135',
    'ENG-PRACTICE-WIC-Q136',
    'ENG-PRACTICE-WIC-Q137',
    'ENG-PRACTICE-WIC-Q138',
    'ENG-PRACTICE-WIC-Q139',
    'ENG-PRACTICE-WIC-Q140',
    'ENG-PRACTICE-WIC-Q141',
    'ENG-PRACTICE-WIC-Q143',
    'ENG-PRACTICE-WIC-Q144',
    'ENG-PRACTICE-WIC-Q145',
    'ENG-PRACTICE-WIC-Q146',
    'ENG-PRACTICE-WIC-Q147',
    'ENG-PRACTICE-WIC-Q148',
    'ENG-PRACTICE-WIC-Q149',
    'ENG-PRACTICE-WIC-Q150',
    'ENG-PRACTICE-WIC-Q151',
    'ENG-PRACTICE-WIC-Q152',
    'ENG-PRACTICE-WIC-Q153',
    'ENG-PRACTICE-WIC-Q154',
    'ENG-PRACTICE-WIC-Q155',
    'ENG-PRACTICE-WIC-Q156',
    'ENG-PRACTICE-WIC-Q157',
    'ENG-PRACTICE-WIC-Q158',
    'ENG-PRACTICE-WIC-Q159',
    'ENG-PRACTICE-WIC-Q160',
    'ENG-PRACTICE-WIC-Q161',
    'ENG-PRACTICE-WIC-Q162',
    'ENG-PRACTICE-WIC-Q163',
    'ENG-PRACTICE-WIC-Q164',
    'ENG-PRACTICE-WIC-Q165',
    'ENG-PRACTICE-WIC-Q166',
    'ENG-PRACTICE-WIC-Q167',
    'ENG-PRACTICE-WIC-Q168',
    'ENG-PRACTICE-WIC-Q169',
    'ENG-PRACTICE-WIC-Q170',
    'ENG-PRACTICE-WIC-Q171',
    'ENG-PRACTICE-WIC-Q172',
    'ENG-PRACTICE-WIC-Q173',
    'ENG-PRACTICE-WIC-Q174',
    'ENG-PRACTICE-WIC-Q175',
    'ENG-PRACTICE-WIC-Q176',
    'ENG-PRACTICE-WIC-Q177',
    'ENG-PRACTICE-WIC-Q178',
    'ENG-PRACTICE-WIC-Q179',
    'ENG-PRACTICE-WIC-Q180',
    'ENG-PRACTICE-WIC-Q181',
    'ENG-PRACTICE-WIC-Q182',
    'ENG-PRACTICE-WIC-Q183',
    'ENG-PRACTICE-WIC-Q184',
    'ENG-PRACTICE-WIC-Q185',
    'ENG-PRACTICE-WIC-Q186',
    'ENG-PRACTICE-WIC-Q187',
    'ENG-PRACTICE-WIC-Q188',
    'ENG-PRACTICE-WIC-Q189',
    'ENG-PRACTICE-WIC-Q190',
    'ENG-PRACTICE-WIC-Q191',
    'ENG-PRACTICE-WIC-Q192',
    'ENG-PRACTICE-WIC-Q193',
    'ENG-PRACTICE-WIC-Q194',
    'ENG-PRACTICE-WIC-Q195',
    'ENG-PRACTICE-WIC-Q196',
    'ENG-PRACTICE-WIC-Q197',
    'ENG-PRACTICE-WIC-Q198',
    'ENG-PRACTICE-WIC-Q200',
    'ENG-PRACTICE-WIC-Q201',
    'ENG-PRACTICE-WIC-Q202',
    'ENG-PRACTICE-WIC-Q204',
    'ENG-PRACTICE-WIC-Q205',
    'ENG-PRACTICE-WIC-Q206',
    'ENG-PRACTICE-WIC-Q207',
    'ENG-PRACTICE-WIC-Q208',
    'ENG-PRACTICE-WIC-Q209',
    'ENG-PRACTICE-WIC-Q210',
    'ENG-PRACTICE-WIC-Q211',
    'ENG-PRACTICE-WIC-Q212',
    'ENG-PRACTICE-WIC-Q213',
    'ENG-PRACTICE-WIC-Q214',
    'ENG-PRACTICE-WIC-Q215',
    'ENG-PRACTICE-WIC-Q216',
    'ENG-PRACTICE-WIC-Q217',
    'ENG-PRACTICE-WIC-Q218'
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

-- All 207 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-WIC-Q1',
    'ENG-PRACTICE-WIC-Q2',
    'ENG-PRACTICE-WIC-Q3',
    'ENG-PRACTICE-WIC-Q4',
    'ENG-PRACTICE-WIC-Q5',
    'ENG-PRACTICE-WIC-Q6',
    'ENG-PRACTICE-WIC-Q7',
    'ENG-PRACTICE-WIC-Q8',
    'ENG-PRACTICE-WIC-Q9',
    'ENG-PRACTICE-WIC-Q10',
    'ENG-PRACTICE-WIC-Q12',
    'ENG-PRACTICE-WIC-Q13',
    'ENG-PRACTICE-WIC-Q14',
    'ENG-PRACTICE-WIC-Q15',
    'ENG-PRACTICE-WIC-Q16',
    'ENG-PRACTICE-WIC-Q17',
    'ENG-PRACTICE-WIC-Q18',
    'ENG-PRACTICE-WIC-Q19',
    'ENG-PRACTICE-WIC-Q20',
    'ENG-PRACTICE-WIC-Q22',
    'ENG-PRACTICE-WIC-Q23',
    'ENG-PRACTICE-WIC-Q24',
    'ENG-PRACTICE-WIC-Q25',
    'ENG-PRACTICE-WIC-Q26',
    'ENG-PRACTICE-WIC-Q27',
    'ENG-PRACTICE-WIC-Q28',
    'ENG-PRACTICE-WIC-Q29',
    'ENG-PRACTICE-WIC-Q30',
    'ENG-PRACTICE-WIC-Q32',
    'ENG-PRACTICE-WIC-Q33',
    'ENG-PRACTICE-WIC-Q34',
    'ENG-PRACTICE-WIC-Q35',
    'ENG-PRACTICE-WIC-Q36',
    'ENG-PRACTICE-WIC-Q37',
    'ENG-PRACTICE-WIC-Q38',
    'ENG-PRACTICE-WIC-Q39',
    'ENG-PRACTICE-WIC-Q40',
    'ENG-PRACTICE-WIC-Q43',
    'ENG-PRACTICE-WIC-Q44',
    'ENG-PRACTICE-WIC-Q45',
    'ENG-PRACTICE-WIC-Q46',
    'ENG-PRACTICE-WIC-Q47',
    'ENG-PRACTICE-WIC-Q48',
    'ENG-PRACTICE-WIC-Q49',
    'ENG-PRACTICE-WIC-Q50',
    'ENG-PRACTICE-WIC-Q52',
    'ENG-PRACTICE-WIC-Q53',
    'ENG-PRACTICE-WIC-Q54',
    'ENG-PRACTICE-WIC-Q55',
    'ENG-PRACTICE-WIC-Q56',
    'ENG-PRACTICE-WIC-Q57',
    'ENG-PRACTICE-WIC-Q58',
    'ENG-PRACTICE-WIC-Q59',
    'ENG-PRACTICE-WIC-Q60',
    'ENG-PRACTICE-WIC-Q62',
    'ENG-PRACTICE-WIC-Q63',
    'ENG-PRACTICE-WIC-Q64',
    'ENG-PRACTICE-WIC-Q65',
    'ENG-PRACTICE-WIC-Q66',
    'ENG-PRACTICE-WIC-Q67',
    'ENG-PRACTICE-WIC-Q68',
    'ENG-PRACTICE-WIC-Q69',
    'ENG-PRACTICE-WIC-Q70',
    'ENG-PRACTICE-WIC-Q71',
    'ENG-PRACTICE-WIC-Q72',
    'ENG-PRACTICE-WIC-Q73',
    'ENG-PRACTICE-WIC-Q74',
    'ENG-PRACTICE-WIC-Q76',
    'ENG-PRACTICE-WIC-Q77',
    'ENG-PRACTICE-WIC-Q78',
    'ENG-PRACTICE-WIC-Q79',
    'ENG-PRACTICE-WIC-Q80',
    'ENG-PRACTICE-WIC-Q81',
    'ENG-PRACTICE-WIC-Q82',
    'ENG-PRACTICE-WIC-Q83',
    'ENG-PRACTICE-WIC-Q84',
    'ENG-PRACTICE-WIC-Q85',
    'ENG-PRACTICE-WIC-Q86',
    'ENG-PRACTICE-WIC-Q87',
    'ENG-PRACTICE-WIC-Q88',
    'ENG-PRACTICE-WIC-Q89',
    'ENG-PRACTICE-WIC-Q90',
    'ENG-PRACTICE-WIC-Q91',
    'ENG-PRACTICE-WIC-Q92',
    'ENG-PRACTICE-WIC-Q93',
    'ENG-PRACTICE-WIC-Q94',
    'ENG-PRACTICE-WIC-Q95',
    'ENG-PRACTICE-WIC-Q96',
    'ENG-PRACTICE-WIC-Q97',
    'ENG-PRACTICE-WIC-Q98',
    'ENG-PRACTICE-WIC-Q99',
    'ENG-PRACTICE-WIC-Q100',
    'ENG-PRACTICE-WIC-Q101',
    'ENG-PRACTICE-WIC-Q102',
    'ENG-PRACTICE-WIC-Q103',
    'ENG-PRACTICE-WIC-Q104',
    'ENG-PRACTICE-WIC-Q105',
    'ENG-PRACTICE-WIC-Q106',
    'ENG-PRACTICE-WIC-Q107',
    'ENG-PRACTICE-WIC-Q108',
    'ENG-PRACTICE-WIC-Q109',
    'ENG-PRACTICE-WIC-Q110',
    'ENG-PRACTICE-WIC-Q111',
    'ENG-PRACTICE-WIC-Q112',
    'ENG-PRACTICE-WIC-Q113',
    'ENG-PRACTICE-WIC-Q114',
    'ENG-PRACTICE-WIC-Q115',
    'ENG-PRACTICE-WIC-Q116',
    'ENG-PRACTICE-WIC-Q117',
    'ENG-PRACTICE-WIC-Q118',
    'ENG-PRACTICE-WIC-Q119',
    'ENG-PRACTICE-WIC-Q120',
    'ENG-PRACTICE-WIC-Q121',
    'ENG-PRACTICE-WIC-Q122',
    'ENG-PRACTICE-WIC-Q123',
    'ENG-PRACTICE-WIC-Q124',
    'ENG-PRACTICE-WIC-Q125',
    'ENG-PRACTICE-WIC-Q126',
    'ENG-PRACTICE-WIC-Q127',
    'ENG-PRACTICE-WIC-Q128',
    'ENG-PRACTICE-WIC-Q129',
    'ENG-PRACTICE-WIC-Q130',
    'ENG-PRACTICE-WIC-Q131',
    'ENG-PRACTICE-WIC-Q132',
    'ENG-PRACTICE-WIC-Q133',
    'ENG-PRACTICE-WIC-Q134',
    'ENG-PRACTICE-WIC-Q135',
    'ENG-PRACTICE-WIC-Q136',
    'ENG-PRACTICE-WIC-Q137',
    'ENG-PRACTICE-WIC-Q138',
    'ENG-PRACTICE-WIC-Q139',
    'ENG-PRACTICE-WIC-Q140',
    'ENG-PRACTICE-WIC-Q141',
    'ENG-PRACTICE-WIC-Q143',
    'ENG-PRACTICE-WIC-Q144',
    'ENG-PRACTICE-WIC-Q145',
    'ENG-PRACTICE-WIC-Q146',
    'ENG-PRACTICE-WIC-Q147',
    'ENG-PRACTICE-WIC-Q148',
    'ENG-PRACTICE-WIC-Q149',
    'ENG-PRACTICE-WIC-Q150',
    'ENG-PRACTICE-WIC-Q151',
    'ENG-PRACTICE-WIC-Q152',
    'ENG-PRACTICE-WIC-Q153',
    'ENG-PRACTICE-WIC-Q154',
    'ENG-PRACTICE-WIC-Q155',
    'ENG-PRACTICE-WIC-Q156',
    'ENG-PRACTICE-WIC-Q157',
    'ENG-PRACTICE-WIC-Q158',
    'ENG-PRACTICE-WIC-Q159',
    'ENG-PRACTICE-WIC-Q160',
    'ENG-PRACTICE-WIC-Q161',
    'ENG-PRACTICE-WIC-Q162',
    'ENG-PRACTICE-WIC-Q163',
    'ENG-PRACTICE-WIC-Q164',
    'ENG-PRACTICE-WIC-Q165',
    'ENG-PRACTICE-WIC-Q166',
    'ENG-PRACTICE-WIC-Q167',
    'ENG-PRACTICE-WIC-Q168',
    'ENG-PRACTICE-WIC-Q169',
    'ENG-PRACTICE-WIC-Q170',
    'ENG-PRACTICE-WIC-Q171',
    'ENG-PRACTICE-WIC-Q172',
    'ENG-PRACTICE-WIC-Q173',
    'ENG-PRACTICE-WIC-Q174',
    'ENG-PRACTICE-WIC-Q175',
    'ENG-PRACTICE-WIC-Q176',
    'ENG-PRACTICE-WIC-Q177',
    'ENG-PRACTICE-WIC-Q178',
    'ENG-PRACTICE-WIC-Q179',
    'ENG-PRACTICE-WIC-Q180',
    'ENG-PRACTICE-WIC-Q181',
    'ENG-PRACTICE-WIC-Q182',
    'ENG-PRACTICE-WIC-Q183',
    'ENG-PRACTICE-WIC-Q184',
    'ENG-PRACTICE-WIC-Q185',
    'ENG-PRACTICE-WIC-Q186',
    'ENG-PRACTICE-WIC-Q187',
    'ENG-PRACTICE-WIC-Q188',
    'ENG-PRACTICE-WIC-Q189',
    'ENG-PRACTICE-WIC-Q190',
    'ENG-PRACTICE-WIC-Q191',
    'ENG-PRACTICE-WIC-Q192',
    'ENG-PRACTICE-WIC-Q193',
    'ENG-PRACTICE-WIC-Q194',
    'ENG-PRACTICE-WIC-Q195',
    'ENG-PRACTICE-WIC-Q196',
    'ENG-PRACTICE-WIC-Q197',
    'ENG-PRACTICE-WIC-Q198',
    'ENG-PRACTICE-WIC-Q200',
    'ENG-PRACTICE-WIC-Q201',
    'ENG-PRACTICE-WIC-Q202',
    'ENG-PRACTICE-WIC-Q204',
    'ENG-PRACTICE-WIC-Q205',
    'ENG-PRACTICE-WIC-Q206',
    'ENG-PRACTICE-WIC-Q207',
    'ENG-PRACTICE-WIC-Q208',
    'ENG-PRACTICE-WIC-Q209',
    'ENG-PRACTICE-WIC-Q210',
    'ENG-PRACTICE-WIC-Q211',
    'ENG-PRACTICE-WIC-Q212',
    'ENG-PRACTICE-WIC-Q213',
    'ENG-PRACTICE-WIC-Q214',
    'ENG-PRACTICE-WIC-Q215',
    'ENG-PRACTICE-WIC-Q216',
    'ENG-PRACTICE-WIC-Q217',
    'ENG-PRACTICE-WIC-Q218'
     ])
     and q.skill = 'words_in_context'
     and q.status = 'published';
  if n <> 207 then
    raise exception 'Words in Context practice questions: % of 207 in the English pool', n;
  end if;
end $check$;
