-- ============================================================================
--  0113 — 115 Text Structure and Purpose questions for the practice pool
--
--  The second OnePrep set, after the Cross-Text Connections questions in
--  0065. These 115 go into the English practice pool — 26 easy,
--  53 medium, 36 hard — so a targeted set on the skill fills at every
--  level.
--
--  WHERE THEY COME FROM. Screen recordings, screenshots and the Info panel
--  text of OnePrep's question bank, Reading & Writing → Craft and Structure →
--  Text Structure and Purpose, 118 questions, sent in December 2026. They are
--  numbered as OnePrep numbers them, gaps and all: Q11, Q21 and Q31 are locked
--  challenge questions whose content OnePrep does not show.
--
--  WHAT GOES WHERE.
--    * passage      the intro line OnePrep prints in italics (literary texts
--                   carry one; most informational texts do not), a blank
--                   line, then the text. Poems keep their line breaks.
--    * underline    the questions that ask about an underlined part carry it,
--                   matched against the passage it sits in.
--    * difficulty   OnePrep's own label.
--    * rationale    OnePrep's figures for the question: how many of its users
--                   answer it correctly and how long they take. Staff-only.
--    * explanation  written for this bank: why the key is right, then why
--                   each other choice is wrong. OnePrep shows only the first
--                   step of most of its explanations, so these are our own;
--                   Q1–Q20, where OnePrep's full explanation was available,
--                   follow its reasoning.
--    * target_seconds  the house pace for the level (0011).
--
--  CORRECTIONS. OnePrep's text has mistakes. These are fixed here, and the
--  answer to every question is unchanged:
--    * stray page numbers left at the end of seventeen passages, removed;
--    * wrong dates and facts in intros and passages (Q40, Q41, Q50, Q52,
--      Q59, Q74, Q84, Q88, Q92, Q99, Q108, Q111, Q113);
--    * misspelled names and words (Q33, Q69, Q70, Q84, Q86, Q90, Q93, Q100,
--      Q102, Q117) and missing hyphens, dashes and stops;
--    * six stems that said "underlined sentence" where OnePrep underlines
--      only part of a sentence now say "underlined portion" (Q13, Q85, Q99,
--      Q104, Q113, Q114);
--    * choice B of Q53 was missing a word.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q1 · Moore poetry
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q01', 'craft_and_structure',
  'This text is adapted from Marianne Moore''s 1919 poem "Poetry."

I too, dislike [poetry]: there are things that are important beyond all this fiddle.
Reading it, however, with a perfect contempt for it, one discovers that there is in
it after all, a place for the genuine.
Hands that can grasp, eyes
that can dilate, hair that can rise
if it must, these things are important not because a

high-sounding interpretation can be put upon them but because they are
useful.',
  null,
  'Which choice best describes the overall structure of the text?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:34.',
  '[
    {"label": "A", "body": "The speaker opens with a humorous comment but then grows increasingly serious."},
    {"label": "B", "body": "The speaker begins with a strong assertion but moves towards a moderate stance."},
    {"label": "C", "body": "The speaker criticizes poetry generally but then praises a new poetic style."},
    {"label": "D", "body": "The speaker surveys ideas about the uselessness of poetry but then defends poetry despite its impracticality."}]'::jsonb,
  'B', 'Why B is correct: The poem opens with a blunt statement: "I too, dislike [poetry]." Then "however" signals a qualification: even reading with "a perfect contempt for it," one finds "a place for the genuine," and the closing lines say these things matter "because they are useful." The speaker moves from a strong rejection to a more balanced view that allows poetry some value.

Why the others are wrong
A: The opening is a direct statement of dislike, not a joke, and the tone stays plain and analytical throughout. The shift is in the speaker''s stance on poetry, not from humor to seriousness.
C: The speaker never praises a new style or contrasts older and newer poetry. The positive turn is about poetry in general containing "the genuine."
D: The speaker defends poetry because it is "useful," so it is not defended "despite its impracticality." The choice reverses the poem''s point.',
  'published', 'text_structure_and_purpose');

-- Q2 · Shadow puppets
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q02', 'craft_and_structure',
  'Traditionally, Chinese shadow puppets were crafted from cut paper or leather surfaces. A lamp would then illuminate a few puppets at a time as these figures acted out simple scenes, with the figures'' black shadows projected against a white sheet for background. Rudimentary though this setup seems, the creators of China''s shadow puppets brought a remarkable range of expression to the performances. The craftsmanship behind the puppets, which often had exaggerated facial features and dramatically contoured bodies, was partially responsible, as were some of the "special effects"—wisps of smoke, bursts of music, well-placed swatches of colorful translucent fabric—that China''s puppeteers deployed.',
  'A lamp would then illuminate a few puppets at a time as these figures acted out simple scenes, with the figures'' black shadows projected against a white sheet for background.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 58s on average; the middle half of correct answers take 34s to 1:32.',
  '[
    {"label": "A", "body": "It provides a visual description of a spectacle that the author further analyzes in terms of emotional effect."},
    {"label": "B", "body": "It indicates how an artistic innovation rendered a range of emotion compatible with a seemingly simple setup."},
    {"label": "C", "body": "It specifies the physical traits that account for the versatility and popularity of a specific type of entertainment."},
    {"label": "D", "body": "It clarifies a few of the reasons that a traditional method remained resistant to change."}]'::jsonb,
  'A', 'Why A is correct: The underlined sentence shows what a performance looked like: a lamp, a few puppets acting simple scenes, black shadows on a white sheet. The next sentence says that, "rudimentary though this setup seems," the puppets carried "a remarkable range of expression," and the rest of the text explains why. So the sentence pictures the spectacle that the author then discusses in terms of its emotional effect.

Why the others are wrong
B: The underlined sentence describes the basic setup, not an innovation. The things that create the range of expression (the craftsmanship and the "special effects") come later in the text.
C: The physical traits of the puppets (exaggerated faces, contoured bodies) appear later, and the text never discusses the popularity of shadow puppetry.
D: Nothing in the text says the method stayed the same or resisted change.',
  'published', 'text_structure_and_purpose');

-- Q3 · Silk stockings
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q03', 'craft_and_structure',
  'The following text is from Kate Chopin''s 1897 short story "A Pair of Silk Stockings." Mrs. Sommers, the central character, has recently discovered a sum of money that could be useful to her and her children.

The neighbors sometimes talked of certain "better days" that little Mrs. Sommers had known before she had ever thought of being Mrs. Sommers. She herself indulged in no such morbid retrospection. She had no time—no second of time to devote to the past. The needs of the present absorbed her every faculty. A vision of the future like some dim, gaunt monster sometimes appalled her, but luckily to-morrow never comes.',
  'The needs of the present absorbed her every faculty.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'easy', 'OnePrep rates this easy: 72% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 37s to 1:40.',
  '[
    {"label": "A", "body": "It continues the narrator''s earlier depiction of the \"better days\" in Mrs. Sommers''s life."},
    {"label": "B", "body": "It criticizes the mindset that is presented more sympathetically in the following sentence."},
    {"label": "C", "body": "It shows how a second character has led Mrs. Sommers to make regrettable choices."},
    {"label": "D", "body": "It suggests the reasoning behind the mentality presented in the previous sentence."}]'::jsonb,
  'D', 'Why D is correct: The sentence before says Mrs. Sommers "had no time—no second of time to devote to the past." The underlined sentence explains why: "The needs of the present absorbed her every faculty." It gives the reason behind the mindset that the previous sentence describes.

Why the others are wrong
A: The "better days" belong to the past and are what the neighbors talk about. The underlined sentence turns to her present, which leaves her no time for the past.
B: The underlined sentence does not criticize her outlook; it explains it. The next sentence is about her fear of the future, not a kinder version of the same mindset.
C: No second character affects her choices here, and the text mentions no regrettable decisions.',
  'published', 'text_structure_and_purpose');

-- Q4 · Peru poem
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q04', 'craft_and_structure',
  'The following text is from Helen Maria Williams''s 1786 narrative poem Peru.

Now o''er the west in melting softness streams
A lustre, milder than the morning beams;
A purer dawn dispell''d the fearful night,
And nature glow''d in all the blooms of light;
The birds awake the note that hails the day,
And spread their pinions in the purple ray;
A zone of gold the wave''s still bosom bound,
And beauty shed a placid smile around.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 53s on average; the middle half of correct answers take 35s to 1:18.',
  '[
    {"label": "A", "body": "To describe the ways that daytime stimulates a small community"},
    {"label": "B", "body": "To argue that night is both more fearsome and more invigorating than day"},
    {"label": "C", "body": "To evoke the pleasing sensations accompanying a change from night to day"},
    {"label": "D", "body": "To argue that sunlight benefits various types of animals"}]'::jsonb,
  'C', 'Why C is correct: The poem follows the change from night to dawn: a soft light "dispell''d the fearful night," nature "glow''d," birds wake and sing, and "beauty shed a placid smile around." Its words ("melting softness," "milder," "purer," "placid") make the change pleasant, so its purpose is to evoke the pleasing feelings that come with daybreak.

Why the others are wrong
A: There is no community of people in the poem; it describes light, nature and birds.
B: Night is called "fearful" and is driven away by the dawn. The poem never says night is invigorating, let alone more so than day.
D: Birds are the only animals mentioned, and the poem does not argue that sunlight benefits them. It describes the scene rather than making an argument.',
  'published', 'text_structure_and_purpose');

-- Q5 · Carlyle spencer
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q05', 'craft_and_structure',
  'Among the central historical debates of the nineteenth century was the contention between the "great man" theory of Thomas Carlyle and the vision of the "social organism" promoted by Herbert Spencer. For Carlyle, the actions of a few remarkable individuals could be understood as motivating massive changes in culture, politics, and statecraft. Spencer''s position formed a stark contrast with Carlyle''s. Within a "social organism" model, one person could fulfill another''s role with ease (much as one organism could replace another within a functioning ecosystem), making the prime positions accorded to Carlyle''s "great men" ultimately questionable.',
  'Among the central historical debates of the nineteenth century was the contention between the "great man" theory of Thomas Carlyle and the vision of the "social organism" promoted by Herbert Spencer.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 37s to 1:34.',
  '[
    {"label": "A", "body": "It introduces two theories that construe historical change as dependent on a few exceptional individuals."},
    {"label": "B", "body": "It surveys the historical occurrences that led to the formulation of the \"great man\" theory and the \"social organism\" theory."},
    {"label": "C", "body": "It establishes the extent to which the idea of interchangeable roles is central to Spencer''s theory but not to Carlyle''s"},
    {"label": "D", "body": "It sets forward contrasting viewpoints that are explained in greater detail in the analysis that follows."}]'::jsonb,
  'D', 'Why D is correct: The underlined sentence names a debate between two opposing ideas, Carlyle''s "great man" theory and Spencer''s "social organism." The following sentences explain each in turn: Carlyle''s few remarkable individuals, then Spencer''s view that one person could easily replace another. So it sets out contrasting viewpoints that the rest of the text explains.

Why the others are wrong
A: Only Carlyle''s theory makes history depend on a few exceptional individuals. Spencer''s theory argues the opposite, that people are interchangeable.
B: The text never describes historical events that led to either theory being formed.
C: The idea of interchangeable roles comes later in the text. The underlined sentence only names the two theories.',
  'published', 'text_structure_and_purpose');

-- Q6 · Kaminska deaf artists
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q06', 'craft_and_structure',
  'Art historian Barbara A. Kaminska has documented how Northern Renaissance artists who were deaf—a group about which considerable information has been passed down—were regarded by their artistic peers, their patrons, and their communities at large. Some lapses in available testimony do exist, particularly a dearth of autobiographical accounts by artists such as Jan Jansz. de Stomme (1615–1658), a portrait painter based in the Netherlands. In contrast, Kaminska''s material about the apprenticeships and commissions of deaf artists such as de Stomme has proven sufficient to illustrate the complexity of attitudes towards deafness in the Dutch Golden Age, including the idea that the absence of sound (both lived and as a necessary condition of a painter''s work) guided these creators.',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 38% of its users answer it correctly, in 1:43 on average; the middle half of correct answers take 1:08 to 2:30.',
  '[
    {"label": "A", "body": "To suggest the extent to which Kaminska''s work construes de Stomme as representative of deaf artists in the Northern Renaissance"},
    {"label": "B", "body": "To illustrate Kaminska''s idea that the experience of being deaf guided much of de Stomme''s artistic activity"},
    {"label": "C", "body": "To consider the reasons that some sources of material about deaf artists such as de Stomme are more conclusive than other sources"},
    {"label": "D", "body": "To juxtapose definitive findings about deaf Northern Renaissance artists with lapses in information about some of the same painters"}]'::jsonb,
  'D', 'Why D is correct: The text says considerable information about deaf Northern Renaissance artists has been passed down, then admits "some lapses in available testimony," such as the lack of autobiographical accounts by de Stomme. "In contrast," it says Kaminska''s material about their apprenticeships and commissions is still sufficient to show attitudes toward deafness. The text sets what is firmly known beside what is missing.

Why the others are wrong
A: The text never says Kaminska treats de Stomme as representative of all deaf artists of the period; he is one example.
B: The idea that the absence of sound guided these creators is one finding about deaf artists in general, mentioned at the end. It is not the main purpose, and it is not limited to de Stomme.
C: The text does not compare sources or explain why some are more conclusive than others. It contrasts what is available with what is missing.',
  'published', 'text_structure_and_purpose');

-- Q7 · Before a painting
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q07', 'craft_and_structure',
  'This text is adapted from James Weldon Johnson''s 1917 poem "Before a Painting."

I knew not who had wrought with skill so fine
What I beheld; nor by what laws of art
He had created life and love and heart
On canvas, from mere color, curve and line.
Silent I stood and made no move or sign;
Not with the crowd, but reverently apart',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 42s to 1:30.',
  '[
    {"label": "A", "body": "To show how the speaker''s reactions to a painting changed from indifference to admiration"},
    {"label": "B", "body": "To explain the scene and narrative captured in a specific painting"},
    {"label": "C", "body": "To justify the speaker''s admiration for a painting that the crowd largely neglects"},
    {"label": "D", "body": "To record the stunning impression that a single painting makes on the speaker"}]'::jsonb,
  'D', 'Why D is correct: The speaker marvels at the unknown artist who, "from mere color, curve and line," created "life and love and heart" on canvas. The speaker then stands silent, "reverently apart." The poem records how powerfully a single painting affects the speaker.

Why the others are wrong
A: The speaker admires the painting from the first line; there is no earlier indifference.
B: The poem never describes what the painting shows or what story it tells. It focuses on the speaker''s reaction.
C: The speaker stands apart from the crowd, but the poem never says the crowd neglects the painting, and the speaker does not argue for or justify the admiration.',
  'published', 'text_structure_and_purpose');

-- Q8 · The teacher
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q08', 'craft_and_structure',
  'This text is adapted from Leslie Pickney Hill''s 1911 poem "The Teacher."

Who am I to teach the way
To little children day by day,
So prone myself to go astray?
I teach them KNOWLEDGE, but I know
How faint they flicker and how low
The candles of my knowledge glow.
I teach them POWER to will and do,
But only now to learn anew
My own great weakness through and through.',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 64% of its users answer it correctly, in 53s on average; the middle half of correct answers take 36s to 1:20.',
  '[
    {"label": "A", "body": "To criticize a character as deficient in self-awareness"},
    {"label": "B", "body": "To indicate the futility of a character''s pursuit of knowledge"},
    {"label": "C", "body": "To show how a character''s education shaped that character''s goals"},
    {"label": "D", "body": "To depict a character who is capable of self-criticism"}]'::jsonb,
  'D', 'Why D is correct: The speaker asks, "Who am I to teach the way," admits being "so prone myself to go astray," says the candles of the speaker''s own knowledge "glow" faintly, and confesses "my own great weakness." The poem shows a teacher who can look honestly at personal faults.

Why the others are wrong
A: The speaker is highly self-aware; the whole poem is self-examination.
B: The speaker doubts the depth of personal knowledge but does not say the pursuit of knowledge is pointless. The speaker goes on teaching and learning.
C: The poem says nothing about the speaker''s own education or how it shaped any goals.',
  'published', 'text_structure_and_purpose');

-- Q9 · Outpost of progress
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q09', 'craft_and_structure',
  'This text is adapted from Joseph Conrad''s 1897 short story "An Outpost of Progress." At this point in the narrative, two men have just arrived at the remote trading post that they will be supervising.

The first day they were very active, pottering about with hammers and nails and red calico, to put up curtains, make their house habitable and pretty; resolved to settle down comfortably to their new life. For them an impossible task. To grapple effectually with even purely material problems requires more serenity of mind and more lofty courage than people generally imagine. No two beings could have been more unfitted for such a struggle. Society, not from any tenderness, but because of its strange needs, had taken care of those two men, forbidding them all independent thought.',
  'Society, not from any tenderness, but because of its strange needs, had taken care of those two men, forbidding them all independent thought.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium. Its accuracy and timing figures had not loaded when the question was recorded.',
  '[
    {"label": "A", "body": "It forms a contrast with the earlier descriptions of how the two men embraced hardship."},
    {"label": "B", "body": "It portrays the two men as representative of a broader trend within their new community."},
    {"label": "C", "body": "It sets forth the most plausible reason that the two men have abandoned society."},
    {"label": "D", "body": "It outlines a situation that is likely to lead to difficulties for the two men."}]'::jsonb,
  'D', 'Why D is correct: The text has already said that the material problems of the trading post demand "serenity of mind" and "lofty courage," and that "no two beings could have been more unfitted for such a struggle." The underlined sentence explains why they are unfit: society has always taken care of them and forbidden them "all independent thought." This sets up a situation that is likely to cause the two men difficulties.

Why the others are wrong
A: The men did not embrace hardship. The text says they are unfitted for it, and the underlined sentence supports that.
B: The sentence is about the society the men came from, not a trend in their new community.
C: The men have not abandoned society. The sentence explains why they are unprepared, not why they left.',
  'published', 'text_structure_and_purpose');

-- Q10 · Rawls veil
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q10', 'craft_and_structure',
  'Philosopher John Rawls''s concept of the "veil of ignorance" proceeds from an intense thought experiment: imagine that you have no knowledge of your own place in society. Would you, under such a radical lack of information, actually make more just choices when confronted with moral or ethical questions? Rawls maintained that a personal "veil of ignorance" could yield decisions more conducive to the good of entire societies. Granted, Rawls''s approach was somewhat theoretical. In research published in 2019, however, Karen Huang and colleagues recruited more than 6,000 participants, conducted seven experiments, and, on the whole, demonstrated the empirical validity of Rawls''s "veil of ignorance" ideas.',
  'Rawls maintained that a personal "veil of ignorance" could yield decisions more conducive to the good of entire societies.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 49% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 45s to 1:48.',
  '[
    {"label": "A", "body": "It sets forth a position largely substantiated by the research of Huang and colleagues."},
    {"label": "B", "body": "It calls into question the accuracy of Rawls''s beliefs about social justice."},
    {"label": "C", "body": "It introduces the \"veil of ignorance\" by defining this concept."},
    {"label": "D", "body": "It establishes how Rawls developed the \"veil of ignorance\" framework."}]'::jsonb,
  'A', 'Why A is correct: The underlined sentence states Rawls''s claim that a "veil of ignorance" could lead to decisions better for whole societies. The text then notes that the idea was "somewhat theoretical," but that Huang and colleagues'' 2019 experiments "demonstrated the empirical validity" of it. So the sentence sets out a position that the later research largely supports.

Why the others are wrong
B: The text does not question Rawls''s ideas; the research it cites supports them.
C: The concept is introduced in the first sentence, as a thought experiment. The underlined sentence states what Rawls claimed it could achieve.
D: The text never explains how Rawls came to develop the idea.',
  'published', 'text_structure_and_purpose');

-- Q12 · People time forgot
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q12', 'craft_and_structure',
  'The following text is from Edgar Rice Burroughs''s 1918 novel The People That Time Forgot.

Bowen and I roomed together at college, and I learned a lot from him outside my regular course. He was a pretty good scholar despite his love of fun, and his particular hobby was paleontology. He used to tell me about the various forms of animal and vegetable life which had covered the globe during former eras, and so I was pretty well acquainted with the fishes, amphibians, reptiles, and mammals of paleolithic times.',
  'He was a pretty good scholar despite his love of fun, and his particular hobby was paleontology.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 1:21.',
  '[
    {"label": "A", "body": "It pinpoints a few of Bowen''s traits that the subsequent sentence further explains."},
    {"label": "B", "body": "It returns to the previous sentence''s description of a conflict between Bowen and the narrator."},
    {"label": "C", "body": "It hints at the source of tension between Bowen and the narrator that is mentioned in the subsequent sentence."},
    {"label": "D", "body": "It offers further details about the college curriculum described in the previous sentence."}]'::jsonb,
  'A', 'Why A is correct: The underlined sentence names two things about Bowen: he was a good scholar who loved fun, and his hobby was paleontology. The next sentence expands on the hobby: he told the narrator about animal and plant life "during former eras." So it identifies traits that the following sentence develops.

Why the others are wrong
B: The previous sentence describes the two rooming together and the narrator learning from Bowen. There is no conflict.
C: The text suggests no tension between the two men; the narrator speaks of Bowen with respect.
D: Paleontology was Bowen''s hobby, learned "outside my regular course," so the sentence is not about the college curriculum.',
  'published', 'text_structure_and_purpose');

-- Q13 · Woolf a society
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q13', 'craft_and_structure',
  'The following text is from Virginia Woolf''s short story "A Society," published in the 1921 collection Monday or Tuesday.

Then we had Fanny''s account of her visit to the Law Courts. At her first visit she had come to the conclusion that the Judges were either made of wood or were impersonated by large animals resembling man who had been trained to move with extreme dignity, mumble and nod their heads. To test her theory she had liberated a handkerchief of bluebottles at the critical moment of a trial, but was unable to judge whether the creatures gave signs of humanity for the buzzing of the flies induced so sound a sleep that she only woke in time to see the prisoners led into the cells below.',
  'At her first visit she had come to the conclusion that the Judges were either made of wood or were impersonated by large animals resembling man',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 78% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 44s to 1:37.',
  '[
    {"label": "A", "body": "To remark upon an exception to the previous sentence''s criticisms"},
    {"label": "B", "body": "To introduce a premise for the test outlined in the subsequent sentence"},
    {"label": "C", "body": "To balance the satire in the subsequent sentence with a more objective depiction"},
    {"label": "D", "body": "To suggest a solution to the problem noted in the previous sentence"}]'::jsonb,
  'B', 'Why B is correct: The underlined portion gives Fanny''s conclusion that the Judges were either made of wood or were large animals trained to look dignified. The next sentence begins "To test her theory," and describes releasing bluebottles in court. So the underlined portion states the idea that her test is meant to check.

Why the others are wrong
A: The previous sentence only says Fanny gave an account of her visit; it makes no criticism, so there is no exception to it.
C: The underlined portion is itself satirical (judges made of wood), so it is not a more objective description.
D: The previous sentence raises no problem for the underlined sentence to solve.',
  'published', 'text_structure_and_purpose');

-- Q14 · Persepolis
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q14', 'craft_and_structure',
  'Critics and audiences frequently fear that, in adapting a popular literary work, a film director will deviate from the creative vision of the original source. Nothing of the sort happened with Marjane Satrapi''s Persepolis, a 2000 graphic novel that became a 2007 animated film. Undermining Satrapi''s vision was logically impossible: Satrapi co-directed the film version of Persepolis. By doing so, she ensured that the novel—a brisk though conscientious depiction of her upbringing in Iran—would be sensitively translated to the screen.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 51s on average; the middle half of correct answers take 34s to 1:18.',
  '[
    {"label": "A", "body": "To speculate about the inspirations behind the film version of Persepolis"},
    {"label": "B", "body": "To describe the style and content of Satrapi''s graphic novel"},
    {"label": "C", "body": "To show why most films based on novels are fundamentally problematic"},
    {"label": "D", "body": "To assert that the film version of Persepolis remained true to Satrapi''s vision"}]'::jsonb,
  'D', 'Why D is correct: The text says critics fear film adaptations will stray from the original, then says "nothing of the sort happened" with Persepolis, because Satrapi co-directed the film and so ensured her novel was "sensitively translated to the screen." Its purpose is to show that the film stayed true to her vision.

Why the others are wrong
A: The text does not discuss what inspired the film.
B: The novel''s style and content get only a brief phrase ("a brisk though conscientious depiction"). The text is about the adaptation.
C: The text mentions a common fear but does not claim most film adaptations are flawed. It focuses on one film that avoided the problem.',
  'published', 'text_structure_and_purpose');

-- Q15 · Goose man
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q15', 'craft_and_structure',
  'This text is adapted from Jacob Wassermann''s 1915 novel The Goose Man, in a 1922 translation by Allen W. Porterfield.

The weavers in all the land complained that they could not keep their old pace. It was as though a creeping paralysis had come upon them. The market prices suddenly dropped, and the character of the goods was changed.

This took place toward the end of the eighteen hundred and fifties, when the new power looms were being introduced from America. No toil profited anything. The cheap product which the machines could furnish destroyed the sale of the hand-made weaves.',
  'This took place toward the end of the eighteen hundred and fifties, when the new power looms were being introduced from America.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 81% of its users answer it correctly, in 54s on average; the middle half of correct answers take 34s to 1:23.',
  '[
    {"label": "A", "body": "It portrays the weavers as increasingly distressed by their situation."},
    {"label": "B", "body": "It provides context for the difficulties that the weavers have encountered."},
    {"label": "C", "body": "It suggests that the weavers are gathering new facts about disruptive changes."},
    {"label": "D", "body": "It specifies the reason that the weavers have resisted new methods."}]'::jsonb,
  'B', 'Why B is correct: Before the underlined sentence, the weavers complain they cannot keep up, prices drop and the goods change. The underlined sentence explains when and why: the late 1850s, "when the new power looms were being introduced from America." The text then says the cheap machine-made product destroyed the sale of handmade goods. It gives the context for the weavers'' troubles.

Why the others are wrong
A: The underlined sentence gives a time and a cause; it says nothing about the weavers'' feelings.
C: The weavers are not shown gathering facts. The narrator supplies the background.
D: The text never says the weavers resisted the new methods. The underlined sentence explains the cause of their difficulties.',
  'published', 'text_structure_and_purpose');

-- Q16 · Heat islands
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q16', 'craft_and_structure',
  'Urban areas frequently experience localized heat pollution, resulting in the formation of "heat islands" with higher than average temperatures. Could these heat islands reveal how global warming affects plants? Researchers led by Meghan Blumstein and David Des Marais are skeptical. In a 2025 paper, these specialists consider the growth of urban trees in heat island contexts. Blumstein, Des Marais, and colleagues admit that heat islands provide a convenient way of comparing leaf growth patterns under anomalous heating. However, they caution that a heat island approach relies on too few factors and fails to capture the severity of how warming influences foliage.',
  'Researchers led by Meghan Blumstein and David Des Marais are skeptical.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 48s on average; the middle half of correct answers take 28s to 1:20.',
  '[
    {"label": "A", "body": "It answers a question about how heat islands form."},
    {"label": "B", "body": "It explains why Blumstein and Des Marais became interested in plant growth."},
    {"label": "C", "body": "It mentions doubts that are further explained later in the text."},
    {"label": "D", "body": "It defines the methods that Blumstein and Des Marais used in their research."}]'::jsonb,
  'C', 'Why C is correct: The text asks whether urban heat islands could show how global warming affects plants. The underlined sentence answers that the researchers "are skeptical." The rest of the text explains their doubts: heat islands are convenient, but they rely on "too few factors" and miss how severe warming''s effects are. So it introduces doubts that are explained later.

Why the others are wrong
A: The question the text asks is whether heat islands can reveal warming''s effects on plants, not how heat islands form.
B: The text never explains why the researchers became interested in plant growth.
D: The underlined sentence states a view; it describes no research methods.',
  'published', 'text_structure_and_purpose');

-- Q17 · Ioway regenerative
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q17', 'craft_and_structure',
  'By following the practices of regenerative agriculture, members of the Ioway Tribe of Kansas and Nebraska have improved the soil health and productivity of their reservation''s farms. Formerly, Ioway farmers had followed the "monocropping" approach: growing the same uniform crop type on the same plot of land year over year. It had become evident by 2019 that such regularity exhausted a given plot''s nutrients, so the Ioway tribe switched to a "regenerative" combination of multi-crop plots and plots that would host different crops in different years.',
  'a "regenerative" combination of multi-crop plots and plots that would host different crops in different years.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 69% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 44s to 1:36.',
  '[
    {"label": "A", "body": "It specifies the extent of the difficulties that a monocropping approach created for Ioway farmers."},
    {"label": "B", "body": "It illustrates a few of the beneficial outcomes of the Ioway Tribe''s abandonment of a \"monocropping\" approach."},
    {"label": "C", "body": "It juxtaposes two elements of regenerative agriculture that yielded disparate results for the Ioway Tribe."},
    {"label": "D", "body": "It introduces a few of the regenerative agriculture procedures that Ioway farmers adopted to achieve superior results."}]'::jsonb,
  'D', 'Why D is correct: The text says the Ioway Tribe improved soil health through regenerative agriculture, explains that monocropping exhausted the soil, and says the tribe switched to the underlined approach: multi-crop plots and plots that host different crops in different years. The underlined portion names the practices the farmers adopted to get better results.

Why the others are wrong
A: The difficulties with monocropping (exhausted nutrients) are described before the underlined portion. The portion describes the new approach.
B: The benefits (improved soil health and productivity) are stated in the first sentence. The underlined portion describes methods, not outcomes.
C: The two practices are parts of one approach, and the text gives no different results for them.',
  'published', 'text_structure_and_purpose');

-- Q18 · Poetess in spring
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q18', 'craft_and_structure',
  'This text is adapted from Alice Brown''s 1910 short story "A Poetess in Spring."

Marietta lived in a little, low-browed, gambrel-roofed house, with a vegetable garden in the back, a flower garden in front, and an orchard at the west side. She had sold the adjoining meadows and also the woodland, because she said it was better to lessen care as you grew older, and she was a poor hand to keep up a farm. Marietta was of those who are perhaps not calm by inheritance, but who have attained serenity because life proves it to be desirable.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'hard', 'OnePrep rates this hard: 64% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 51s to 1:48.',
  '[
    {"label": "A", "body": "The text takes a complimentary tone towards a character, acknowledges some of that character''s limitations, and provides a balanced assessment."},
    {"label": "B", "body": "The text illustrates how a setting has changed, notes a character''s responses, and predicts further changes to the same setting."},
    {"label": "C", "body": "The text defines a setting, notes a few of a character''s motives, and delineates the broad features of that character''s personality."},
    {"label": "D", "body": "The text emphasizes the qualities of a place, explains why those qualities appeal to a character, and suggests that the same character nonetheless yearns for change."}]'::jsonb,
  'C', 'Why C is correct: The text first describes Marietta''s house and gardens (the setting), then explains why she sold the meadows and woodland (to "lessen care" as she grew older, being "a poor hand to keep up a farm"), and finally describes her character: not calm by nature, but someone who "attained serenity." Setting, then motives, then personality.

Why the others are wrong
A: The text opens with a description of the house, not praise of a character, and it does not move on to a list of limitations and a balanced judgment.
B: The sale of land is a past change, but the text predicts no further changes to the setting.
D: Marietta shows no wish for change; the text ends by stressing the serenity she has reached.',
  'published', 'text_structure_and_purpose');

-- Q19 · Tyrlova filmmaker
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q19', 'craft_and_structure',
  'In the course of a career that spanned nearly six decades, Czech filmmaker Hermina Týrlová directed a series of short films that are purposefully small in scale, if vast in ingenuity. Týrlová''s shorts rely on stop-motion animation, the technique of posing figurines in multiple positions and taking photographs that, in aggregate, can be sequenced as frames, creating a sense of movement. These manipulations resulted in Ferda the Ant (1944) and Revolt of the Toys (1947). As the titles suggest, Týrlová''s figurines transported viewers into the scaled-down worlds of toys and insects, conjuring whimsical adventures from seemingly homespun resources.',
  null,
  'Which choice best describes the overall structure of the text?',
  'hard', 'OnePrep rates this hard: 82% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 50s to 1:43.',
  '[
    {"label": "A", "body": "The text praises the inventiveness of a filmmaker, then admits that her popularity has begun to diminish."},
    {"label": "B", "body": "The text defines the limitations of a film genre, then demonstrates how one filmmaker repudiated those limitations."},
    {"label": "C", "body": "The text presents a broad assessment of a filmmaker, then justifies this assessment with examples of her creativity."},
    {"label": "D", "body": "The text pinpoints a few of a filmmaker''s inspirations, then illustrates how those inspirations led her to adjust her standard techniques."}]'::jsonb,
  'C', 'Why C is correct: The first sentence gives a broad judgment: Týrlová''s films are "small in scale, if vast in ingenuity." The text then supports it by explaining her stop-motion technique, naming two films and describing how her figurines created "whimsical adventures from seemingly homespun resources."

Why the others are wrong
A: The text says nothing about her popularity declining.
B: The small scale is presented as deliberate, not as a limitation of the genre that she overcame.
D: The text does not discuss her inspirations or any change to her usual techniques.',
  'published', 'text_structure_and_purpose');

-- Q20 · Fortunate foundlings
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q20', 'craft_and_structure',
  'This text is adapted from Eliza Haywood''s 1744 novel The Fortunate Foundlings. In this scene, a young woman named Louisa has just moved to a new set of lodgings; "the lady" is the owner of this residence.

[Louisa] made it her endeavour to banish, as much as possible, all ideas which were displeasing from her mind: to this end, a fine harpsichord happening to stand in the dining-room, whenever the lady was abroad, she went in and diverted herself with playing. She was one day entertaining the housekeeper with a tune, which she accompanied with her voice, when the lady returning sooner than was expected, and hearing the instrument before she came up stairs, would needs know who it was had been making use of it; for Louisa hurried out of the room.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 44s to 1:45.',
  '[
    {"label": "A", "body": "Louisa develops a new passion, but she abandons this preoccupation when she realizes that it is a source of discomfort to others."},
    {"label": "B", "body": "Louisa observes her surroundings eagerly for a time, but she soon begins to feel isolated from other people."},
    {"label": "C", "body": "Louisa experiences a moment of crisis, but she eventually finds a solution to her predicament."},
    {"label": "D", "body": "Louisa finds a new way to spend her time, but this pursuit is interrupted on one specific occasion."}]'::jsonb,
  'D', 'Why D is correct: Louisa tries to put unpleasant thoughts out of her mind by playing the harpsichord whenever the lady is out. Then "one day" the lady comes home early, hears the instrument, and Louisa hurries out of the room. The text shows a new pastime and one occasion when it is interrupted.

Why the others are wrong
A: Louisa leaves the room when the lady returns, but the text does not say she gives up playing or that it upsets others.
B: Louisa is not shown observing her surroundings or feeling isolated; she keeps herself busy with music.
C: There is no crisis that she then solves. The text ends with the interruption.',
  'published', 'text_structure_and_purpose');

-- Q22 · Melville typee
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q22', 'craft_and_structure',
  'The following text is adapted from Herman Melville''s 1846 novel Typee: A Peep at Polynesian Life. Here, the speaker is a low-ranking crew member on a ship in the Pacific Ocean.

Having fully resolved to leave the vessel clandestinely, and having acquired all the knowledge concerning the bay that I could obtain under the circumstances in which I was placed, I now deliberately turned over in my mind every plan to escape that suggested itself, being determined to act with all possible prudence in an attempt where failure would be attended with so many disagreeable consequences. The idea of being taken and brought back ignominiously to the ship was so inexpressibly repulsive to me, that I was determined by no hasty and imprudent measures to render such an event probable.',
  null,
  'Which choice best states the purpose of the text?',
  'hard', 'OnePrep rates this hard: 77% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 50s to 1:51.',
  '[
    {"label": "A", "body": "To sketch out a decision that the speaker has made while conveying the speaker''s awareness of the possible consequences of his actions"},
    {"label": "B", "body": "To justify the speaker''s discontent with a situation while excusing the conduct of a few individuals involved in that situation"},
    {"label": "C", "body": "To describe a setting known to the speaker while explaining the speaker''s growing ambivalence towards that setting"},
    {"label": "D", "body": "To recapitulate a series of events while indicating how these events led to a dilemma that the speaker finds himself unable to resolve"}]'::jsonb,
  'A', 'Why A is correct: The speaker has "fully resolved to leave the vessel clandestinely" and is weighing every escape plan "with all possible prudence," because failure "would be attended with so many disagreeable consequences," above all being brought back "ignominiously." The text lays out a decision and shows the speaker''s awareness of what could go wrong.

Why the others are wrong
B: The speaker does not justify being unhappy, and no other people''s conduct is excused.
C: The bay is mentioned only as something the speaker has learned about. The text does not describe a setting, and the speaker is not torn about it.
D: The text does not retell a series of events, and the speaker is not stuck: the decision has been made, and only the plan remains.',
  'published', 'text_structure_and_purpose');

-- Q23 · Chopin at fault
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q23', 'craft_and_structure',
  'This passage is adapted from Kate Chopin''s 1890 novel At Fault. Fanny has recently relocated to a large estate in the southern United States.

Day by day, Fanny threw off somewhat of the homesickness which had weighted her upon her arrival. Not by any determined effort of the will, nor by any resolve to make the best of things. Outside influences meeting half-way the workings of unconscious inward forces were the agents that by degrees were gently ridding her of the acute pressure of dissatisfaction, which up to the present she had stolidly borne without any personal effort to cast it off.',
  null,
  'Which choice best states the main purpose of the text as a whole?',
  'medium', 'OnePrep rates this medium: 52% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 40s to 1:36.',
  '[
    {"label": "A", "body": "To relate Fanny''s sense of homesickness to a specific incident"},
    {"label": "B", "body": "To illustrate Fanny''s displeasure with her situation"},
    {"label": "C", "body": "To explain why Fanny feels isolated from other people"},
    {"label": "D", "body": "To record a change in Fanny''s state of mind"}]'::jsonb,
  'D', 'Why D is correct: "Day by day," Fanny loses some of the homesickness she felt on arriving. Outside influences and "unconscious inward forces" are "by degrees" ridding her of her dissatisfaction. The text records a gradual change in her state of mind.

Why the others are wrong
A: No single incident is linked to her homesickness; the change happens slowly, "by degrees."
B: Her displeasure is fading. The text describes it lifting, not her displeasure as it stands.
C: The text never says Fanny feels cut off from other people.',
  'published', 'text_structure_and_purpose');

-- Q24 · Eliot felix holt
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q24', 'craft_and_structure',
  'The following text is from George Eliot''s 1866 novel Felix Holt, The Radical.

Harold Transome did not choose to spend the whole evening with his mother. It was his habit to compress a great deal of effective conversation into a short space of time, asking rapidly all the questions he wanted to get answered, and diluting no subject with irrelevancies, paraphrase, or repetitions. He volunteered no information about himself and his past life at Smyrna, but answered pleasantly enough, though briefly, whenever his mother asked for any detail.',
  'It was his habit to compress a great deal of effective conversation into a short space of time, asking rapidly all the questions he wanted to get answered, and diluting no subject with irrelevancies, paraphrase, or repetitions.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'hard', 'OnePrep rates this hard: 47% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 43s to 1:48.',
  '[
    {"label": "A", "body": "It works through the different outcomes of the choice discussed in the previous sentence."},
    {"label": "B", "body": "It outlines a set of values that the narrator endorses in the subsequent sentence."},
    {"label": "C", "body": "It summarizes the remarks of the characters mentioned in the previous sentence."},
    {"label": "D", "body": "It sets out principles that guide the reactions mentioned in the subsequent sentence."}]'::jsonb,
  'D', 'Why D is correct: The underlined sentence describes Harold''s habit: he packs a lot of conversation into a short time, asks exactly the questions he wants answered, and avoids anything irrelevant. The next sentence shows that habit at work: he volunteers nothing about himself and answers his mother''s questions "pleasantly enough, though briefly." The sentence sets out the principles behind the behavior that follows.

Why the others are wrong
A: The previous sentence says Harold did not spend the whole evening with his mother. The underlined sentence describes his general habit; it does not work through the results of that choice.
B: The narrator describes Harold''s habit without praising or endorsing it.
C: The sentence describes how Harold talks in general. It does not summarize anything the characters said.',
  'published', 'text_structure_and_purpose');

-- Q25 · Smith emigrants
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q25', 'craft_and_structure',
  'This text is adapted from Charlotte Turner Smith''s 1793 poem "The Emigrants."

So many years have passed,
Since, on my native hills, I learned to gaze
On these delightful landscapes; and those years
Have taught me so much sorrow, that my soul
Feels not the joy reviving Nature brings;
But, in dark retrospect, dejected dwells
On human follies, and on human woes.',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 56% of its users answer it correctly, in 45s on average; the middle half of correct answers take 26s to 1:16.',
  '[
    {"label": "A", "body": "The speaker considers why recent events have ultimately been disheartening."},
    {"label": "B", "body": "The speaker depicts a community that is in a state of decline."},
    {"label": "C", "body": "The speaker draws a parallel between leaving home and attaining fulfillment."},
    {"label": "D", "body": "The speaker explains how a situation has led to dreary reflections."}]'::jsonb,
  'D', 'Why D is correct: The speaker says many years have passed since first gazing on these landscapes, and that those years "have taught me so much sorrow" that the speaker cannot feel the joy of nature. Instead the speaker''s soul "dejected dwells / On human follies, and on human woes." The poem explains how a situation (years of sorrow) has led to gloomy reflection.

Why the others are wrong
A: The sorrow comes from "so many years," not recent events, and the speaker describes the result rather than asking why.
B: The poem describes the speaker''s state of mind, not a community or its decline.
C: The poem connects the passing years with sorrow, not with fulfilment.',
  'published', 'text_structure_and_purpose');

-- Q26 · Museums yun
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q26', 'craft_and_structure',
  'Recently, museums have undergone a defining shift in visitor experience, according to JinHyo Joseph Yun of the Hankuk University of Foreign Studies, South Korea. In a recent article, Yun and his co-authors explain that museums "have recently been transformed into user-centered institutions." Forces in both technology (the proliferation of smartphone devices) and public health (the 2020 coronavirus pandemic) explain this transformation, sometimes facilitating new museum features, sometimes forcing museums to adapt to a competitive multimedia landscape. Yun''s article often focuses on museums in South Korea. These institutions are using tours led by robot docents and computer-accessible digital galleries to lure visitors away from other entertainment sources and into a new, dynamic art experience.',
  null,
  'Which choice best describes the overall purpose of the text?',
  'easy', 'OnePrep rates this easy: 72% of its users answer it correctly, in 49s on average; the middle half of correct answers take 29s to 1:19.',
  '[
    {"label": "A", "body": "To outline research investigating how museums have responded to new conditions"},
    {"label": "B", "body": "To promote collaborative solutions to several problems facing contemporary museums"},
    {"label": "C", "body": "To survey ways that artists in South Korea are using technology to maximize the profits from new projects"},
    {"label": "D", "body": "To criticize museums that have been slow to adapt to technological and social changes"}]'::jsonb,
  'A', 'Why A is correct: The text reports Yun and colleagues'' article on how museums have become "user-centered institutions" in response to technology and the 2020 pandemic, with examples from South Korea such as robot-led tours and digital galleries. Its purpose is to outline research on how museums have responded to new conditions.

Why the others are wrong
B: The text describes changes museums have already made; it does not propose solutions or call for collaboration.
C: The text is about museums and visitor experience, not artists or profits from their projects.
D: The text does not criticize any museum. It reports how museums have adapted.',
  'published', 'text_structure_and_purpose');

-- Q27 · Murger red sea
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q27', 'craft_and_structure',
  'This text is adapted from Henri Murger''s 1851 short story "The Passage of the Red Sea."

Marcel was comfortably settled in his opinion that his picture was, in a modest way, the companion piece long awaited by the "Wedding of Cana," that gigantic masterpiece whose dazzling splendor the dust of three centuries has not dimmed. Accordingly, each year, at the time of the Salon, Marcel sent his picture to be examined by the jury. Only, in order to throw the examiners off the track and if possible to make them abandon the policy of exclusion which they seemed to have adopted toward the "Passage of the Red Sea," Marcel, without in any way disturbing the general scheme of his picture, modified certain details, and changed its title.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 58s on average; the middle half of correct answers take 35s to 1:32.',
  '[
    {"label": "A", "body": "To describe the actions resulting from Marcel''s high regard for \"Passage of the Red Sea\""},
    {"label": "B", "body": "To call attention to some of the unusual features of Marcel''s best-known picture"},
    {"label": "C", "body": "To explain why the salon judges reject \"Passage of the Red Sea\" despite Marcel''s efforts"},
    {"label": "D", "body": "To illustrate how Marcel and the salon judges have attempted to arrive at a compromise"}]'::jsonb,
  'A', 'Why A is correct: Marcel believes his picture is worthy to stand beside the "Wedding of Cana," so every year he sends it to the Salon jury. When it keeps being rejected, he changes some details and its title to get it past the jury. The text describes what Marcel does because he thinks so highly of the painting.

Why the others are wrong
B: The text does not describe the picture''s features; it says only that he "modified certain details."
C: The text says the jury keeps excluding the picture but never explains why.
D: Only Marcel acts. The judges make no attempt to meet him halfway, and his changes are a trick, not a compromise.',
  'published', 'text_structure_and_purpose');

-- Q28 · Cather song of the lark
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q28', 'craft_and_structure',
  'The following text is from Willa Cather''s 1915 novel The Song of the Lark. This passage centers on the Kronborg family and their daily life in Colorado.

Anna, the elder daughter, was her mother''s lieutenant. All the children knew that they must obey Anna, who was an obstinate contender for proprieties and not always fair minded. To see the young Kronborgs headed for Sunday School was like watching a military drill. Mrs. Kronborg let her children''s minds alone. She did not pry into their thoughts or nag them. She respected them as individuals, and outside of the house they had a great deal of liberty. But their communal life was definitely ordered.',
  'All the children knew that they must obey Anna, who was an obstinate contender for proprieties and not always fair minded.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'medium', 'OnePrep rates this medium: 53% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 38s to 1:33.',
  '[
    {"label": "A", "body": "It summarizes the principles that guide Mrs. Kronborg''s unusual parenting style."},
    {"label": "B", "body": "It documents Anna''s efforts in a manner that sets up a contrast between Anna and Mrs. Kronborg."},
    {"label": "C", "body": "It paraphrases the younger Kronborg children''s complaints about Mrs. Kronborg''s habits."},
    {"label": "D", "body": "It criticizes Anna for holding herself to an unrealistic set of standards."}]'::jsonb,
  'B', 'Why B is correct: The underlined sentence describes how Anna enforces the rules: the children "must obey" her, and she is "an obstinate contender for proprieties and not always fair minded." The text then turns to Mrs. Kronborg, who "let her children''s minds alone," did not "pry" or "nag," and respected them as individuals. Anna''s strictness is set against her mother''s lighter touch.

Why the others are wrong
A: The underlined sentence is about Anna. Mrs. Kronborg''s approach is described afterwards, as a contrast.
C: The sentence does not report any complaints, and it is not about Mrs. Kronborg''s habits.
D: The sentence suggests Anna is strict and sometimes unfair to the other children; it says nothing about the standards she sets for herself.',
  'published', 'text_structure_and_purpose');

-- Q29 · Hypoallergenic cats
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q29', 'craft_and_structure',
  'Veterinary scientists Susan Hazel and Julia Henning set out to debunk a few common misconceptions with their 2022 article "Do Hypoallergenic Cats Even Exist?"—starting with the belief that cat hair is the main culprit in humans'' allergic reactions to cats. For Hazel and Henning, there is "an element of truth" to this myth even though those who have cat-based allergies are reacting not to cat hair itself but to the Fel-d family of proteins, several of which are produced in a cat''s glands and then cling to a cat''s hair.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 48% of its users answer it correctly, in 59s on average; the middle half of correct answers take 40s to 1:26.',
  '[
    {"label": "A", "body": "To explain why Fel-d proteins normally alleviate humans'' allergic reactions to cats"},
    {"label": "B", "body": "To recapitulate how cat hair came to be associated with a specific allergic reaction"},
    {"label": "C", "body": "To summarize the procedures that Hazel and Henning used to locate the Fel-d proteins in samples of cat hair"},
    {"label": "D", "body": "To illustrate how Hazel and Henning''s findings complicate a prevalent idea about allergies"}]'::jsonb,
  'D', 'Why D is correct: The text takes a common belief, that cat hair causes cat allergies, and shows that Hazel and Henning find "an element of truth" in it: people actually react to Fel-d proteins, which are made in a cat''s glands and then cling to its hair. Their findings complicate the popular idea rather than simply confirming or rejecting it.

Why the others are wrong
A: Fel-d proteins are what people react to; they cause allergic reactions rather than relieve them.
B: The text does not explain how cat hair came to be blamed for the allergy.
C: The text says nothing about the scientists'' methods or how they found the proteins.',
  'published', 'text_structure_and_purpose');

-- Q30 · Christie styles
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q30', 'craft_and_structure',
  'The following text is from Agatha Christie''s 1920 novel The Mysterious Affair at Styles.

I turned to Lawrence, to suggest that I had better leave them now that there was no further need of my services, but the words were frozen on my lips. Never have I seen such a ghastly look on any man''s face. He was white as chalk, the candle he held in his shaking hand was sputtering onto the carpet, and his eyes, petrified with terror, or some such kindred emotion, stared fixedly over my head at a point on the further wall. It was as though he had seen something that turned him to stone.',
  'He was white as chalk, the candle he held in his shaking hand was sputtering onto the carpet, and his eyes, petrified with terror, or some such kindred emotion, stared fixedly over my head at a point on the further wall.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'hard', 'OnePrep rates this hard: 51% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 48s to 1:47.',
  '[
    {"label": "A", "body": "To imply that the subsequent statements feature unreliable descriptions"},
    {"label": "B", "body": "To suggest a reason for the narrator''s reaction in the previous sentence"},
    {"label": "C", "body": "To reiterate a point of uncertainty in the narrator''s preceding statements"},
    {"label": "D", "body": "To highlight an exaggeration that is further investigated in the next sentence"}]'::jsonb,
  'B', 'Why B is correct: Just before the underlined sentence, the narrator''s words "were frozen on my lips" and the narrator has "never" seen "such a ghastly look." The underlined sentence describes what caused that reaction: Lawrence is "white as chalk," his candle shakes, and his terrified eyes stare at the wall. It gives the reason for the narrator''s response.

Why the others are wrong
A: Nothing suggests that the narrator''s descriptions are unreliable; the next sentence simply sums up the effect.
C: The narrator''s earlier statements are certain ("Never have I seen…"). The sentence adds detail; it does not repeat a doubt.
D: The description is not presented as an exaggeration, and the next sentence does not examine it. It compares Lawrence to someone turned to stone.',
  'published', 'text_structure_and_purpose');

-- Q32 · Wonderful life
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q32', 'craft_and_structure',
  'The beloved holiday movie It''s a Wonderful Life followed an unusual path to the classic status that it enjoys today. When it was released in 1947, the film performed poorly at the box office—so poorly, in fact, that it would be virtually forgotten over the subsequent quarter of a century. The copyright agreement limiting circulation of It''s a Wonderful Life quietly expired in 1974, and that is where the film''s reemergence begins. Television networks discovered that they could broadcast the movie without paying royalties to Republic Pictures, the company which had produced the film. By the 1990s, when Republic Pictures finally regained control of the film rights, millions of viewers had come to adore It''s a Wonderful Life for its message of Christmastime goodwill.',
  'Television networks discovered that they could broadcast the movie without paying royalties to Republic Pictures',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 82% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 46s to 1:54.',
  '[
    {"label": "A", "body": "It compares two approaches that raised different liabilities for networks and production companies."},
    {"label": "B", "body": "It pinpoints a factor central to the initial poor reception of It''s a Wonderful Life."},
    {"label": "C", "body": "It hints at the storyline of It''s a Wonderful Life in order to anticipate the subsequent sentence."},
    {"label": "D", "body": "It signals how television networks exploited a scenario outlined in the previous sentence."}]'::jsonb,
  'D', 'Why D is correct: The sentence before says the copyright agreement limiting the film''s circulation expired in 1974, "and that is where the film''s reemergence begins." The underlined portion shows what happened next: television networks realized they could broadcast the film without paying royalties. It shows how the networks took advantage of the situation described just before.

Why the others are wrong
A: The text does not compare two approaches or discuss the liabilities of networks and production companies.
B: The poor box office of 1947 came decades earlier. The underlined portion explains the film''s later revival.
C: The underlined portion says nothing about the film''s plot.',
  'published', 'text_structure_and_purpose');

-- Q33 · Humongous fungus
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q33', 'craft_and_structure',
  'In 1998, Catherine Parks and her colleagues with the US Forest Service realized that the trees in Oregon''s Malheur National Forest were dying off in alarming numbers. Researchers soon found the cause: a subterranean growth dubbed the Humongous Fungus, which is among the lifeforms frequently cited on lists of the world''s largest organisms. Since then, fascination with this sprawling fungus has led researchers to map the genomes of Armillaria genus fungi, the primary varieties in the Humongous Fungus. This work could help to explain how the fungus reaches such a colossal size and how its destructive effects on trees could be mitigated.',
  'This work could help to explain how the fungus reaches such a colossal size and how its destructive effects on trees could be mitigated.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 57s on average; the middle half of correct answers take 37s to 1:27.',
  '[
    {"label": "A", "body": "It calls attention to the ways in which Catherine Parks and her colleagues have continued their research."},
    {"label": "B", "body": "It indicates the extent to which new questions about the Humongous Fungus have proliferated."},
    {"label": "C", "body": "It offers a perspective that contradicts earlier hypotheses about the Humongous Fungus."},
    {"label": "D", "body": "It describes possible implications of genomic research on Armillaria genus fungi."}]'::jsonb,
  'D', 'Why D is correct: The text explains that researchers have mapped the genomes of the fungi that make up the Humongous Fungus. The underlined sentence says what that work could lead to: an explanation of how the fungus grows so large and ways to limit the damage it does to trees. It describes possible implications of the genomic research.

Why the others are wrong
A: The text does not say Parks and her colleagues continued the research; the genome work is credited to "researchers" in general.
B: The sentence names two questions the research might answer; it does not say new questions have multiplied.
C: No earlier hypotheses are mentioned, so nothing is contradicted.',
  'published', 'text_structure_and_purpose');

-- Q34 · Fuller flaxman
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q34', 'craft_and_structure',
  'This text is adapted from Margaret Fuller''s 1843 poem "Flaxman."

We deemed the secret lost, the spirit gone,
Which spake in Greek simplicity of thought,
And in the forms of gods and heroes wrought
Eternal beauty from the sculptured stone,—
A higher charm than modern culture won
With all the wealth of metaphysic lore,
Gifted to analyze, dissect, explore.',
  null,
  'Which choice best describes the overall structure of the text?',
  'hard', 'OnePrep rates this hard: 29% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 42s to 1:40.',
  '[
    {"label": "A", "body": "It defines a group by showing how this group''s values are counterproductive."},
    {"label": "B", "body": "It praises a type of creativity by listing a few different remarkable traits."},
    {"label": "C", "body": "It glorifies the past while encouraging appreciation for the present."},
    {"label": "D", "body": "It sets forth a philosophy of art through descriptions of a notable sculpture."}]'::jsonb,
  'B', 'Why B is correct: The poem celebrates the lost "spirit" of Greek art and lists what made it remarkable: its "Greek simplicity of thought," the "eternal beauty" it carved from stone in the forms of gods and heroes, and "a higher charm" than modern culture achieved with all its learning. It praises one kind of creativity by naming its admirable qualities.

Why the others are wrong
A: Modern culture is ranked below the Greek spirit, but the poem does not define a group or show its values to be counterproductive.
C: The poem praises the past at the present''s expense; it does not encourage appreciation of modern culture.
D: The poem refers to "the forms of gods and heroes" in general, not a particular sculpture, and it does not set out a philosophy of art.',
  'published', 'text_structure_and_purpose');

-- Q35 · Shipping containers
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q35', 'craft_and_structure',
  'Rectangular storage containers—the sort that are normally used to transport goods on railroads and aboard cargo ships—have recently inspired innovative home designs. Writing in Architectural Digest, reporter Caitlin Gunther has called attention to creative uses of cargo containers as modular units and has cited the world''s "nine most beautiful" storage container homes. Beyond such vivid experiments, though, shipping containers have limited utility in architecture. Efforts to use adapted cargo containers as cost-efficient housing for low-income residents of England have been hampered by the fact that the containers are difficult to heat and cool.',
  'Beyond such vivid experiments, though',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 47s on average; the middle half of correct answers take 29s to 1:12.',
  '[
    {"label": "A", "body": "It introduces an argument that is quickly dismissed."},
    {"label": "B", "body": "It signals a shift in the tone and emphasis of the author''s discussion."},
    {"label": "C", "body": "It provides a specific example of an innovation mentioned earlier."},
    {"label": "D", "body": "It summarizes the author''s own experiences to support the main argument of the text."}]'::jsonb,
  'B', 'Why B is correct: Before the underlined portion, the text is enthusiastic about "innovative" and "beautiful" container homes. "Beyond such vivid experiments, though" turns the discussion: containers "have limited utility in architecture," and the text then gives a failed attempt to use them for low-income housing. The phrase marks the shift from praise to limitations.

Why the others are wrong
A: The underlined portion introduces the text''s main point about limited utility, and that point is developed, not dismissed.
C: The phrase is a transition, not an example. The example that follows (housing in England) shows a limitation, not an innovation.
D: The author describes no personal experiences.',
  'published', 'text_structure_and_purpose');

-- Q36 · Moon landing
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q36', 'craft_and_structure',
  'Moon Landing, a 2025 installation, represents a synthesis of artistic and historical influences. Blending music, textiles, and a keen sense of space, this work was co-created by Helen Saddick (a composer) and Margo Selby (a weaver). Moon Landing itself consists of one of Selby''s colorful abstract tapestries suspended from a vault of England''s Canterbury Cathedral; a string instrument composition by Saddick plays in the background. The intention, in part, is to honor the people of Native American descent who contributed to US space exploration efforts.',
  null,
  'Which choice best states the main purpose of the text?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 41s on average; the middle half of correct answers take 23s to 1:07.',
  '[
    {"label": "A", "body": "To describe various aspects of Moon Landing"},
    {"label": "B", "body": "To contrast Moon Landing with an earlier work by Margo Selby"},
    {"label": "C", "body": "To explain why Helen Saddick contributed to Moon Landing"},
    {"label": "D", "body": "To argue that Moon Landing is difficult to understand"}]'::jsonb,
  'A', 'Why A is correct: The text describes Moon Landing from several angles: its blend of music, textiles and space, its two creators, its tapestry hung in Canterbury Cathedral with music playing, and its aim of honoring Native American contributors to US space exploration. Its purpose is to describe different aspects of the work.

Why the others are wrong
B: No earlier work by Selby is mentioned.
C: The text names Saddick as a co-creator but never explains why she took part.
D: The text does not suggest the work is hard to understand.',
  'published', 'text_structure_and_purpose');

-- Q37 · Mckay spring new hampshire
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q37', 'craft_and_structure',
  'This text is adapted from Claude McKay''s 1920 poem "Spring in New Hampshire."

Too green the springing April grass,
Too blue the silver speckled sky,
For me to linger here, alas,
While happy winds go laughing by,
Wasting the golden hours indoors,
Washing windows and scrubbing floors.
Too wonderful the April night,
Too faintly sweet the first May flowers,
The stars too gloriously bright,
For me to spend the evening hours,
When fields are fresh and streams are leaping,
Wearied, exhausted, dully sleeping.',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 74% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:32.',
  '[
    {"label": "A", "body": "To contrast the splendor of a season with the tedium of activities familiar to the speaker"},
    {"label": "B", "body": "To pose the speaker''s downcast state of mind against the more upbeat thoughts of the speaker''s companions"},
    {"label": "C", "body": "To juxtapose two seasons that leave memorable impressions on the speaker"},
    {"label": "D", "body": "To analyze how temporary sacrifices help the speaker to appreciate a particular landscape"}]'::jsonb,
  'A', 'Why A is correct: Each stanza sets the beauty of spring (the green grass, blue sky, glorious stars, first May flowers) against the speaker''s dull routine: "washing windows and scrubbing floors" indoors and spending evenings "wearied, exhausted, dully sleeping." The poem contrasts a splendid season with the drudgery of the speaker''s life.

Why the others are wrong
B: There are no companions in the poem; only the speaker''s feelings appear.
C: Both stanzas describe the same season, spring (April and the first May flowers).
D: The speaker resents the chores for keeping the speaker from the landscape; the poem does not say they help the speaker appreciate it.',
  'published', 'text_structure_and_purpose');

-- Q38 · Pachinko
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q38', 'craft_and_structure',
  'Min Jin Lee''s novel Pachinko (2017) has been compared to the sweeping social and historical novels of the nineteenth century. Pachinko invites this comparison through some of its own details: one of Lee''s characters is an avid reader of the long fiction of this earlier era. Unavoidable though these comparisons may be, the uniqueness of Lee''s achievement should not be underestimated. Indeed, Pachinko portrays a region of the world (the Korean Peninsula) that rarely appears in nineteenth-century novels from Europe or North America.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'easy', 'OnePrep rates this easy: 76% of its users answer it correctly, in 20s on average; the middle half of correct answers take 12s to 37s.',
  '[
    {"label": "A", "body": "The text criticizes a group of nineteenth-century novels, then explains the historical events that led to the writing of Pachinko."},
    {"label": "B", "body": "The text compares Pachinko to another novel, then provides a profile of Pachinko''s author."},
    {"label": "C", "body": "The text evaluates a novel that resembles Pachinko, then describes multiple characters from Pachinko itself."},
    {"label": "D", "body": "The text explains the grounds for a comparison, then asserts that Pachinko is an exceptional work of fiction."}]'::jsonb,
  'D', 'Why D is correct: The text first explains why Pachinko is compared to nineteenth-century novels: its scope, and a character who reads that era''s fiction. Then "Unavoidable though these comparisons may be" turns to the novel''s "uniqueness," pointing out that it portrays a region those older novels rarely show. It explains the grounds for a comparison, then insists the book is exceptional.

Why the others are wrong
A: The text does not criticize nineteenth-century novels, and it does not discuss events that led to the writing of Pachinko.
B: Pachinko is compared with a group of novels, not one novel, and the text gives no profile of Lee.
C: No single resembling novel is evaluated, and only one of Pachinko''s characters is mentioned.',
  'published', 'text_structure_and_purpose');

-- Q39 · Wordsworth fidelity
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q39', 'craft_and_structure',
  'This text is adapted from William Wordsworth''s 1807 poem "Fidelity." Here, a shepherd in the English countryside has just noticed an unfamiliar dog.

The Dog is not of mountain breed;
Its motions, too, are wild and shy;
With something, as the Shepherd thinks,
Unusual in its cry:
Nor is there any one in sight
All round, in hollow or on height;
Nor shout, nor whistle strikes his ear;
What is the Creature doing here?',
  'What is the Creature doing here?',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 50s on average; the middle half of correct answers take 32s to 1:19.',
  '[
    {"label": "A", "body": "It describes the peaceful and silent scene that surrounds the speaker."},
    {"label": "B", "body": "It calls attention to the speaker''s fears and doubts."},
    {"label": "C", "body": "It conveys the speaker''s uncertainty about the reason for the dog''s presence."},
    {"label": "D", "body": "It illustrates the speaker''s willingness to approach the dog."}]'::jsonb,
  'C', 'Why C is correct: The shepherd notices that the dog is not a mountain breed, moves "wild and shy," and cries strangely, and that no owner is in sight or calling. The underlined question, "What is the Creature doing here?", expresses his puzzlement about why the dog is there.

Why the others are wrong
A: The quiet surroundings are described in the lines before. The underlined line is a question about the dog.
B: The shepherd is puzzled, not afraid; the line asks why the dog is there and expresses no fear.
D: Nothing in the underlined line says the shepherd will approach the dog.',
  'published', 'text_structure_and_purpose');

-- Q40 · Reloj de flores
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q40', 'craft_and_structure',
  'Constructed in the Chilean city of Viña del Mar, the Reloj de Flores, or "Flower Clock," was originally a tourist attraction designed specifically for Chile''s 1962 FIFA World Cup. The clock has survived to the present day but requires frequent upkeep, given its unusual composition. Although the hands and the original timekeeping mechanism of the Reloj de Flores were crafted of traditional metal components, the face and numerals of this roughly 20-foot-wide, ground-based clock are made entirely of sprouting flowers. In recent years, Viña del Mar custodians have kept the flowers carefully trimmed to facilitate the sweep of the clock hands. The Reloj de Flores was also damaged, at least temporarily, by a tree that had fallen.',
  'The clock has survived to the present day but requires frequent upkeep, given its unusual composition.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 47s on average; the middle half of correct answers take 29s to 1:14.',
  '[
    {"label": "A", "body": "It demonstrates how the Reloj de Flores was an asset to the 1962 World Cup."},
    {"label": "B", "body": "It calls attention to the motives for the creation of the Reloj de Flores."},
    {"label": "C", "body": "It emphasizes the unpopularity of the Reloj de Flores by criticizing the makers of the clock."},
    {"label": "D", "body": "It specifies features of the Reloj de Flores in order to anticipate the descriptions that follow."}]'::jsonb,
  'D', 'Why D is correct: The underlined sentence says the clock has survived but needs frequent upkeep because of "its unusual composition." The following sentences explain that composition and that upkeep: a face and numerals made of flowers, custodians trimming them so the hands can move, and damage from a fallen tree. It names features that the rest of the text describes.

Why the others are wrong
A: The sentence is about the clock''s survival and upkeep today, not its value to the 1962 event.
B: The reason the clock was built is given in the first sentence. The underlined sentence moves on to its upkeep.
C: The text does not say the clock is unpopular or criticize its makers.',
  'published', 'text_structure_and_purpose');

-- Q41 · Chunnel
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q41', 'craft_and_structure',
  'The "Chunnel" is an underwater railway that connects France and England by way of the English Channel, as this transit system''s name (an abridgement of "Channel Tunnel") suggests. While the railway began operation in 1994, the history of the Chunnel—as a concept, at least—stretches back nearly two centuries. Around 1802, French leader Napoleon Bonaparte proposed an ambitious piece of infrastructure that would link England to the European mainland; his idea, reliant on horse-drawn carriages, preceded the widespread adoption of steam-driven trains. Napoleon''s vision was never fulfilled. Then, in 1875, England and France began constructing a Channel train system, only to abandon the project in 1876.',
  null,
  'Which choice best describes the overall structure of the text?',
  'hard', 'OnePrep rates this hard: 62% of its users answer it correctly, in 1:25 on average; the middle half of correct answers take 57s to 2:05.',
  '[
    {"label": "A", "body": "The text suggests the need for a specific solution, then juxtaposes two cases that involved incompatible solutions."},
    {"label": "B", "body": "The text compares competing methods for making an improvement, then analyzes the method that was ultimately successful."},
    {"label": "C", "body": "The text introduces a situation from the present day, then cites a few episodes from earlier in history."},
    {"label": "D", "body": "The text characterizes a current system as efficient, then notes that previous but analogous systems failed to be implemented."}]'::jsonb,
  'C', 'Why C is correct: The text opens with the Chunnel as it exists today, a railway operating since 1994. It then says its history "stretches back" much further and cites earlier episodes: Napoleon''s proposal around 1802 and the project begun in 1875 and abandoned in 1876. A present-day situation comes first, then examples from history.

Why the others are wrong
A: The text does not argue that a solution is needed, and the two earlier efforts are not described as incompatible with each other.
B: The text does not compare methods for building the link or analyze why the final one succeeded.
D: The text never calls the Chunnel efficient. It mentions earlier failed plans, but the first half does not characterize the present system.',
  'published', 'text_structure_and_purpose');

-- Q42 · Wheatley imagination
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q42', 'craft_and_structure',
  'This text is adapted from Phillis Wheatley''s 1773 poem "On Imagination."

Now here, now there, the roving Fancy flies,
Till some loved object strikes her wandering eyes,
Whose silken fetters all the senses bind,
And soft captivity involves the mind.
Imagination! who can sing thy force?
Or who describe the swiftness of thy course?',
  null,
  'Which choice best describes the overall structure of the text?',
  'hard', 'OnePrep rates this hard: 57% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 39s to 1:38.',
  '[
    {"label": "A", "body": "The speaker describes a reaction, then explains the nature of a powerful influence."},
    {"label": "B", "body": "The speaker proposes a course of action, then discusses a likely obstacle."},
    {"label": "C", "body": "The speaker introduces an abstract idea, then relates it to a specific moment of conflict."},
    {"label": "D", "body": "The speaker construes a certain trait as desirable, then notes a competing perspective."}]'::jsonb,
  'A', 'Why A is correct: The first four lines describe a reaction: "Fancy" roams until a loved object catches her eye, and its "silken fetters" bind the senses and captivate the mind. The speaker then addresses Imagination directly and marvels at its "force" and the "swiftness" of its course. A reaction is described, then the power behind it is named and characterized.

Why the others are wrong
B: The speaker proposes nothing and mentions no obstacle.
C: The poem describes no conflict; the "captivity" of the mind is "soft" and pleasant.
D: The poem offers only admiration for imagination; no competing view appears.',
  'published', 'text_structure_and_purpose');

-- Q43 · Suyematsu far japan
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q43', 'craft_and_structure',
  'This text is adapted from Baron Suyematsu''s 1905 personal narrative A Fantasy of Far Japan. The speaker here describes life as a student at an academy for young men.

I can never forget the days when I, in common with all others, of course, ate meals only twice a day, and those, too, of the simplest diet. The food often consisted of nothing else than a little rice with a very little salt, or the like. We ourselves were cooks in turn. We swept and washed out not only our own rooms but those of the master also. We often used cold water in the depth of severe winters for the purpose of washing, and suchlike.',
  null,
  'Which choice best states the purpose of the text?',
  'hard', 'OnePrep rates this hard: 86% of its users answer it correctly, in 58s on average; the middle half of correct answers take 39s to 1:25.',
  '[
    {"label": "A", "body": "To illustrate the events that led to a change in the speaker''s circumstances"},
    {"label": "B", "body": "To indicate that the speaker and the other students feel a growing sense of camaraderie despite the hardships that they face"},
    {"label": "C", "body": "To explain the austere conditions and various duties characteristic of an earlier stage of the speaker''s life"},
    {"label": "D", "body": "To call into question the value of a lifestyle that the speaker had once held in high regard"}]'::jsonb,
  'C', 'Why C is correct: The speaker recalls student days of two plain meals a day, rice "with a very little salt," taking turns as cooks, cleaning their own and the master''s rooms, and washing in cold water in winter. The text explains the austere conditions and duties of that earlier time.

Why the others are wrong
A: The text describes a way of life, not events that led to a change.
B: The students share the work, but the text says nothing about a growing sense of friendship.
D: The speaker does not question whether that life was worthwhile; "I can never forget" suggests a lasting memory, not a change of heart.',
  'published', 'text_structure_and_purpose');

-- Q44 · Guardian llamas
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q44', 'craft_and_structure',
  'Kim Goodling of Vermont''s Grand View Farm notes that there are strong protective and supervisory tendencies in a somewhat unexpected animal: the llama. These large mammals have been known to supervise groups of sheep and diminutive goats. As Goodling, a modern-day shepherd, explains, a single guardian llama can herd other livestock while watching out for danger. The llama can investigate new areas (using a clucking call to signal to other animals) or locate threats (releasing a high-pitched call if a threat is detected). Two guardian llamas can divide these duties.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 58s on average; the middle half of correct answers take 34s to 1:29.',
  '[
    {"label": "A", "body": "The text mentions Kim Goodling''s most recent research, then describes how Goodling discovered new information about the activities of guardian llamas."},
    {"label": "B", "body": "The text introduces the role played by llamas in some herding contexts, then explains how llamas function as guardians for other livestock."},
    {"label": "C", "body": "The text explains Goodling''s work at the Grand View Farm, then illustrates why Goodling has devoted more attention to observing guardian llamas in the recent past."},
    {"label": "D", "body": "The text suggests that llamas are not normally used in guardian roles, then argues that llamas are more suitable for herding livestock than other large mammals are."}]'::jsonb,
  'B', 'Why B is correct: The text first introduces llamas'' "protective and supervisory tendencies," noting that they have been known to watch over sheep and goats. It then explains how a guardian llama works: herding other animals, watching for danger, using different calls, and sharing duties with a second llama. The role is introduced, then explained.

Why the others are wrong
A: The text does not describe Goodling''s research or how she discovered anything.
C: The text does not explain why Goodling has paid more attention to llamas recently.
D: The text calls llamas "somewhat unexpected" guardians but does not compare them with other large mammals or argue that they are better.',
  'published', 'text_structure_and_purpose');

-- Q45 · Kafka metamorphosis
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q45', 'craft_and_structure',
  'This text is adapted from Franz Kafka''s 1915 short novel The Metamorphosis. Three characters—Mr. Samsa, Mrs. Samsa, and their adult daughter Grete—are taking time off from work.

The three [Samsas] left the flat together, which was something they had not done for months, and took the tram out to the open country outside the town. They had the tram, filled with warm sunshine, all to themselves. Leaning back comfortably on their seats, they discussed their prospects and found that on closer examination they were not at all bad—until then they had never asked each other about their work but all three had jobs which were very good and held particularly good promise for the future.',
  null,
  'Which choice best states the purpose of the text?',
  'hard', 'OnePrep rates this hard: 66% of its users answer it correctly, in 54s on average; the middle half of correct answers take 31s to 1:25.',
  '[
    {"label": "A", "body": "To convey the feelings of reassurance and optimism experienced by the Samsas during a specific event"},
    {"label": "B", "body": "To justify the hopeful sentiments of the Samsas by indicating how the family has recently moved past a difficult time"},
    {"label": "C", "body": "To juxtapose the idealistic outlook of the Samsas with the more pragmatic views of other characters"},
    {"label": "D", "body": "To indicate that the Samsas see their surroundings as reflective of their newfound sense of hope"}]'::jsonb,
  'A', 'Why A is correct: The text follows the Samsas on one outing: they leave the flat together for the first time in months, ride a sunny tram, lean back "comfortably," and find their prospects "not at all bad," with jobs that hold "particularly good promise for the future." Its purpose is to convey their relief and optimism during this trip.

Why the others are wrong
B: The text does not mention any difficult time that the family has moved past, so it does not justify their hope that way.
C: No other characters appear, so there is no contrast with anyone else''s views.
D: The sunshine is part of the setting, but the text does not say the Samsas see their surroundings as reflecting their hope. Their optimism comes from discussing their jobs.',
  'published', 'text_structure_and_purpose');

-- Q46 · Wordsworth last of the flock
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q46', 'craft_and_structure',
  'This text is adapted from William Wordsworth''s 1798 poem "The Last of the Flock." The narrator describes an encounter with a shepherd who is walking along a countryside road.

He saw me, and he turned aside,
As if he wished himself to hide:
Then with his coat he made essay
To wipe those briny tears away.
I follow''d him, and said, "My friend
"What ails you? wherefore weep you so?"
—"Shame on me, Sir! this lusty lamb,
He makes my tears to flow.
To-day I fetched him from the rock;
He is the last of all my flock."',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 51s on average; the middle half of correct answers take 34s to 1:16.',
  '[
    {"label": "A", "body": "The speaker poses a direct question, then regrets this bold move."},
    {"label": "B", "body": "The speaker makes a new acquaintance, then seeks solace in solitude."},
    {"label": "C", "body": "The speaker notices a state of distress, then discovers the precise cause."},
    {"label": "D", "body": "The speaker begins a dialogue, then abruptly stops the discussion."}]'::jsonb,
  'C', 'Why C is correct: The speaker sees the shepherd turn aside "as if he wished himself to hide" and wipe away tears, asks what is wrong, and learns the cause: the lamb he carries is "the last of all my flock." The poem moves from noticing distress to discovering exactly why.

Why the others are wrong
A: The speaker asks a kind question and shows no regret about it.
B: It is the shepherd who turns aside; the speaker follows him rather than seeking solitude.
D: The speaker''s question is answered fully; the conversation is not cut off.',
  'published', 'text_structure_and_purpose');

-- Q47 · Miyamori boy samurai
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q47', 'craft_and_structure',
  'This text is adapted from Asataro Miyamori''s 1920 short story "The Loyalty of a Boy Samurai."

That night when all was quiet, Chōshirō managed somehow or other to get out on to the roof, and crawling carefully on all fours to the spot where the parent birds had built their nest, reached out one hand and seized one of the little sparrows. Poor little things! Surprised in their sleep they were not able to escape. Transferring his captive to the left hand Chōshirō again stretched out his right and caught another. Whether the attainment of his purpose caused him to relax his care or for some other reason, certain it is that at this moment his foot slipped and with a heavy thud he fell down into the court-yard below.',
  'Poor little things!',
  'Which choice best describes the function of the underlined portion?',
  'hard', 'OnePrep rates this hard: 57% of its users answer it correctly, in 1:29 on average; the middle half of correct answers take 58s to 2:08.',
  '[
    {"label": "A", "body": "It exemplifies the manner in which Chōshirō tends to disregard the emotions of animals for the sake of his own enjoyment."},
    {"label": "B", "body": "It introduces a contrast between Chōshirō''s response to the sparrows and the narrator''s own sense of pity."},
    {"label": "C", "body": "It prioritizes the perspective of the narrator in order to suggest the unreliability of Chōshirō''s perceptions."},
    {"label": "D", "body": "It qualifies a flattering earlier depiction of Chōshirō by highlighting this character''s impulsive nature."}]'::jsonb,
  'B', 'Why B is correct: Chōshirō creeps onto the roof and seizes the sleeping sparrows. "Poor little things!" breaks into the action with the narrator''s own pity for the birds, which Chōshirō does not show as he goes on to grab another. The exclamation sets the narrator''s sympathy against Chōshirō''s actions.

Why the others are wrong
A: The text shows one incident, not a habit, and the exclamation expresses the narrator''s feeling rather than describing Chōshirō''s attitude.
C: The exclamation does not suggest that Chōshirō sees things wrongly; it adds the narrator''s feeling about the birds.
D: There is no earlier flattering description of Chōshirō in the text for this line to qualify.',
  'published', 'text_structure_and_purpose');

-- Q48 · Rabasa independent press
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q48', 'craft_and_structure',
  'This text is adapted from Emilio Rabasa''s short story "The Independent Press," in a 1904 edition. The speaker is a young newspaper reporter.

Albar came down into the editorial room and, approaching me, picked up, one by one, the yet fresh sheets. He was satisfied, extremely so.

"Very good," he said to me, "this will cause a sensation, and will exalt your name yet more. Attack fearlessly."

At twelve, he called me up to his writing-room, not without my feeling a strange fear, presentiment of danger.

"I want you to take this matter on yourself," he said, "Besides, I know you are from the State of X—— and I suppose you know its men, its history, its conditions, better than anyone else on the force."

"I think so," I replied, trembling.',
  '"I think so," I replied, trembling.',
  'Which choice best describes the function of the underlined portion?',
  'hard', 'OnePrep rates this hard: 32% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 42s to 1:44.',
  '[
    {"label": "A", "body": "It suggests why the speaker feels that Albar''s request will prove difficult to fulfill."},
    {"label": "B", "body": "It pinpoints the emotions that guide the speaker''s response to Albar''s directions."},
    {"label": "C", "body": "It epitomizes the speaker''s response to the routine activities that Albar performs around the office."},
    {"label": "D", "body": "It makes evident the narrator''s anxiousness to please Albar when faced with a particularly difficult task."}]'::jsonb,
  'B', 'Why B is correct: The speaker has already felt "a strange fear, presentiment of danger" when called to Albar''s room. When Albar hands over the assignment, the underlined line shows the speaker agreeing while "trembling." It identifies the fear behind the speaker''s answer.

Why the others are wrong
A: The speaker agrees that he knows the state well, and the line does not explain why the task would be hard.
C: The line answers one specific request, not Albar''s routine office activities.
D: The trembling shows fear, not eagerness to please Albar.',
  'published', 'text_structure_and_purpose');

-- Q49 · Nesbit treasure seekers
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q49', 'craft_and_structure',
  'The following text is from Edith Nesbit''s 1899 novel The Treasure Seekers. This portion is narrated by a child and begins the novel''s second chapter.

I am afraid the last chapter was rather dull. It is always dull in books when people talk and talk, and don''t do anything, but I was obliged to put it in, or else you wouldn''t have understood all the rest. The best part of books is when things are happening. That is the best part of real things too. This is why I shall not tell you in this story about all the days when nothing happened.',
  null,
  'Which choice best describes the main purpose of the text?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 48s on average; the middle half of correct answers take 32s to 1:13.',
  '[
    {"label": "A", "body": "To apologize for the narrator''s taste in literature"},
    {"label": "B", "body": "To name a few books that the narrator enjoys"},
    {"label": "C", "body": "To connect the narrator''s own writing to specific principles"},
    {"label": "D", "body": "To recall a pivotal scene from the narrator''s education"}]'::jsonb,
  'C', 'Why C is correct: The child narrator explains how the story is written: talk without action is dull, "the best part of books is when things are happening," and so the narrator will leave out the days when nothing happened. The text connects the narrator''s own writing to these principles.

Why the others are wrong
A: The narrator apologizes for a dull chapter, not for liking certain books.
B: No books are named.
D: The text does not describe any moment from the narrator''s schooling.',
  'published', 'text_structure_and_purpose');

-- Q50 · Harding presidency
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q50', 'craft_and_structure',
  'Several controversies defined the presidency of Warren G. Harding (in office 1921 through 1923), though the extent to which these problems reflect upon Harding himself remains a point of contention. On the one hand, Harding did not by any means personally orchestrate or profit from the Teapot Dome Scandal, the Veterans Bureau Scandal, or any other ethical problem resulting from the actions of Harding Administration officials. On the other hand, Harding''s trust in ethically questionable fellow politicians—some of whom were personal friends—led to the misuses of power that define the Harding Administration for many historians.',
  'the extent to which these problems reflect upon Harding himself remains a point of contention',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 57s on average; the middle half of correct answers take 35s to 1:29.',
  '[
    {"label": "A", "body": "It emphasizes the degree to which assigning blame for the problems that attended the Harding Administration remains impossible."},
    {"label": "B", "body": "It sets out a position that the author then explains by outlining competing perspectives."},
    {"label": "C", "body": "It highlights the extent to which Harding was oblivious to problems associated with his presidency."},
    {"label": "D", "body": "It presents a fact that is ultimately refuted by a piece of evidence set out later in the text."}]'::jsonb,
  'B', 'Why B is correct: The underlined portion says it is still debated how far the scandals reflect on Harding himself. The text then gives both sides: "On the one hand," he did not orchestrate or profit from them; "On the other hand," his trust in questionable colleagues led to the abuses. It states a position that the competing perspectives then explain.

Why the others are wrong
A: The text says the question is disputed, not that assigning blame is impossible.
C: The text says Harding trusted the wrong people; it does not say he was unaware of the problems.
D: Nothing later refutes the underlined claim; both sides support the idea that the question is contested.',
  'published', 'text_structure_and_purpose');

-- Q51 · Barbara rose abc art
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q51', 'craft_and_structure',
  'With her 1965 essay "ABC Art," critic Barbara Rose provided an account of the minimalistic and ironic style that, at the time of publication, was embraced by New York painters, sculptors, and multimedia artists—a group that Rose knew intimately. "ABC Art" was itself the product of this community spirit. As Rose quipped in a 2015 interview with Art in America, the publication which originally circulated the essay, "none of [her] friends could sell anything, so it was really propaganda for their work." Rose noted in the same interview that even the title "ABC Art" resulted from an offbeat personal connection: she was friends with Art in America editor Jean Lipman, who took the liberty of devising the title on her own. For her part, Rose "first saw [the article''s title] when the article came out in print."',
  '"ABC Art" was itself the product of this community spirit.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 38% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 43s to 1:43.',
  '[
    {"label": "A", "body": "It notes the origin of a tendency that the previous sentence introduces."},
    {"label": "B", "body": "It illustrates the influence of a source noted in the previous sentence."},
    {"label": "C", "body": "It presents an interpretation that the subsequent sentences undermine."},
    {"label": "D", "body": "It summarizes a premise that is illustrated in the following sentences."}]'::jsonb,
  'D', 'Why D is correct: The underlined sentence says the essay was itself a product of the close artistic community. The following sentences illustrate that: Rose called it "propaganda" for her friends'' work, and its title was chosen by her friend, the editor Jean Lipman. It states a premise that the rest of the text illustrates.

Why the others are wrong
A: The previous sentence describes the style and the artists; the underlined sentence does not explain where any tendency came from.
B: The previous sentence mentions no source whose influence is being shown.
C: The later sentences support the claim about community spirit rather than undermine it.',
  'published', 'text_structure_and_purpose');

-- Q52 · Bastiani bellini
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q52', 'craft_and_structure',
  'Painter Lazzaro Bastiani (circa 1429–1512) signed his name to a considerable number of paintings of religious subjects, though a definitive count has not been produced. Perhaps some of this ambiguity stems from the fact that Bastiani has often been compared unfavorably to Giovanni Bellini (circa 1435–1516). Admittedly, the general acceptance among art critics of Bastiani as the less innovative of these two contemporaneous artists has resulted in less interest in documenting Bastiani''s works. Other factors may be at work, however, since Bellini''s signed works have eluded definitive documentation in a similar manner.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 42% of its users answer it correctly, in 59s on average; the middle half of correct answers take 36s to 1:36.',
  '[
    {"label": "A", "body": "To contend that Bastiani''s paintings are inferior to the paintings of Bellini"},
    {"label": "B", "body": "To point out the degree of uncertainty about whether several paintings attributed to Bastiani were actually created by this artist"},
    {"label": "C", "body": "To outline an issue in scholarly study that is relevant to both Bellini and Bastiani"},
    {"label": "D", "body": "To promote the reassessment of the aesthetic value of Bastiani''s works"}]'::jsonb,
  'C', 'Why C is correct: The text says no definitive count exists of Bastiani''s signed paintings and considers why: his reputation next to Bellini has reduced interest in documenting his work. It then notes that Bellini''s signed works have also "eluded definitive documentation," so other causes may be involved. It outlines a scholarly problem that affects both painters.

Why the others are wrong
A: The text reports critics'' view of Bastiani as less innovative but does not argue it.
B: The problem is how many paintings Bastiani signed, not whether paintings credited to him are really his.
D: The text does not call for reassessing the artistic value of Bastiani''s paintings.',
  'published', 'text_structure_and_purpose');

-- Q53 · Jewett late supper
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q53', 'craft_and_structure',
  'The following text is from Sarah Orne Jewett''s 1878 short story "A Late Supper."

Miss Spring had finished her dinner that day, and had washed the few dishes, and put them away. She never could get used to there being so few, because she had been one of a large family. She had put on the gray alpaca dress which she wore afternoons at home, and had taken her sewing, and sat down at one of the front windows in the sitting-room, which was shaded by a green old lilac-bush. But she did not sew as if she were much interested in the work, or were in any hurry.',
  'She never could get used to there being so few, because she had been one of a large family.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 41s on average; the middle half of correct answers take 24s to 1:08.',
  '[
    {"label": "A", "body": "It places Miss Spring''s present circumstances in the context of her earlier life."},
    {"label": "B", "body": "It offers a general statement to which the next sentence gives more precise support."},
    {"label": "C", "body": "It redirects the focus of the narration from Miss Spring''s present to her future."},
    {"label": "D", "body": "It evokes the traits of a group that the following sentences depict in additional detail."}]'::jsonb,
  'A', 'Why A is correct: Miss Spring has just washed her few dishes. The underlined sentence explains why that still feels strange to her: she "had been one of a large family." It sets her present, quiet life against her past.

Why the others are wrong
B: The next sentence describes her dress and her sewing; it does not give precise support to the underlined sentence.
C: The sentence looks back to her past, not ahead to her future.
D: Her large family is mentioned only in passing; the following sentences go back to Miss Spring alone.',
  'published', 'text_structure_and_purpose');

-- Q54 · Washington larger education
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q54', 'craft_and_structure',
  'This passage is from Booker T. Washington''s 1911 memoir My Larger Education. Washington was a famous African American intellectual and reformer.

Seldom do I go into any city, or even step out on the platform between trains, but that it seems to me some newspaper reporter finds me. I used to be surprised at the unexpected places in which these representatives of the press would turn up, and still more surprised and sometimes embarrassed by the questions they would ask me. It seemed to me that, if there was any particular thing that I happened to know and did not feel at liberty to talk about, that would be the precise thing that the reporter who met me wanted to question me about.',
  null,
  'Which choice best states the main purpose of the text as a whole?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 52s on average; the middle half of correct answers take 33s to 1:23.',
  '[
    {"label": "A", "body": "To list several questions that reporters asked Washington"},
    {"label": "B", "body": "To criticize the way reporters treated Washington and his colleagues"},
    {"label": "C", "body": "To outline Washington''s experiences with reporters"},
    {"label": "D", "body": "To denounce particular reporters who approached Washington"}]'::jsonb,
  'C', 'Why C is correct: Washington says reporters find him almost everywhere, that he used to be surprised by where they turned up and by what they asked, and that they always seemed to want the one thing he could not talk about. The text outlines his experiences with reporters.

Why the others are wrong
A: The text describes the kind of questions reporters asked, but it does not list any.
B: Washington describes surprise and some embarrassment without criticizing the reporters, and he does not mention colleagues.
D: No particular reporters are named or condemned.',
  'published', 'text_structure_and_purpose');

-- Q55 · Browning father birthday
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q55', 'craft_and_structure',
  'This text is adapted from Elizabeth Barrett Browning''s 1850 poem "To My Father on His Birthday."

Amidst the days of pleasant mirth,
That throw their halo round our earth;
Amidst the tender thoughts that rise
To call bright tears to happy eyes;
Amidst the silken words that move
To syllable the names we love;
There glides no day of gentle bliss
More soothing to the heart than this!',
  null,
  'Which choice best describes the overall structure of the text?',
  'easy', 'OnePrep rates this easy: 59% of its users answer it correctly, in 46s on average; the middle half of correct answers take 27s to 1:14.',
  '[
    {"label": "A", "body": "It compares two days that were unusually important."},
    {"label": "B", "body": "It portrays an unfortunate person who is reassured by the events of a single day."},
    {"label": "C", "body": "It pivots from mentioning sad occurrences to promoting a hopeful stance."},
    {"label": "D", "body": "It considers a particular day alongside other happy occasions."}]'::jsonb,
  'D', 'Why D is correct: The poem lists happy times ("days of pleasant mirth," "tender thoughts," "silken words" for loved ones) and concludes that no day is "more soothing to the heart than this," meaning the father''s birthday. It considers one particular day alongside other happy occasions.

Why the others are wrong
A: The poem sets one day against many happy occasions, not two specific days.
B: No unhappy person is described; the poem celebrates a happy day.
C: The poem mentions no sad events; even the "bright tears" fall from "happy eyes."',
  'published', 'text_structure_and_purpose');

-- Q56 · Galsworthy buttercup night
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q56', 'craft_and_structure',
  'The following text is from John Galsworthy''s 1918 short story "Buttercup Night." In this scene, the narrator is on a solitary excursion in the rural "West country" of England.

Around, as far as one could see, there was hardly a yard of level ground; all was hill and hollow, that long ago had been reclaimed from the moor; and against the distant folds of the hills the farmhouse and its thatched barns were just visible, embowered amongst beeches and some dark trees, with a soft bright crown of sunlight over the whole. A gentle wind brought a faint rustling up from those beeches, and from a large lime tree that stood by itself.',
  null,
  'Which choice best describes the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 44s to 1:38.',
  '[
    {"label": "A", "body": "To show how a single area seems dramatically different at dawn and at dusk"},
    {"label": "B", "body": "To celebrate the simple lifestyle of an area''s inhabitants"},
    {"label": "C", "body": "To convey impressions of a terrain at a particular time of day"},
    {"label": "D", "body": "To suggest that difficult travel enhances an appreciation for natural beauty"}]'::jsonb,
  'C', 'Why C is correct: The text describes what the narrator sees and hears: hilly ground reclaimed from the moor, a farmhouse among beeches, "a soft bright crown of sunlight over the whole," and a faint rustling carried on a gentle wind. Its purpose is to convey impressions of the landscape at one moment of the day.

Why the others are wrong
A: The text describes the landscape at one time only; there is no comparison of dawn and dusk.
B: No inhabitants or their way of life are described; the farmhouse is only part of the view.
D: The text says nothing about a hard journey or how one affects the narrator''s appreciation.',
  'published', 'text_structure_and_purpose');

-- Q57 · Thoreau summer rain
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q57', 'craft_and_structure',
  'This text is adapted from Henry David Thoreau''s 1841 poem "The Summer Rain." The speaker has recently been reading literature from the past, as indicated by the reference to Renaissance author William Shakespeare.

Tell Shakespeare to attend some leisure hour,
For now I''ve business with this drop of dew,
And see you not, the clouds prepare a shower,—
I''ll meet him shortly when the sky is blue.

This bed of herdsgrass and wild oats was spread
Last year with nicer skill than monarchs use,
A clover tuft is pillow for my head,
And violets quite overtop my shoes.',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 54% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 46s to 1:47.',
  '[
    {"label": "A", "body": "The speaker dismisses literary study, then describes appealing sights from nature."},
    {"label": "B", "body": "The speaker defends scholarly inquiry, then moves to a defense of a solitary lifestyle."},
    {"label": "C", "body": "The speaker questions Shakespeare''s value, then cites symbols from Shakespeare''s works."},
    {"label": "D", "body": "The speaker challenges an interpretation of Shakespeare, then offers a new interpretation based on everyday experiences."}]'::jsonb,
  'A', 'Why A is correct: The speaker puts Shakespeare off to "some leisure hour" because "now I''ve business with this drop of dew" and the coming rain. The second stanza describes the bed of grass and wild oats, the clover pillow and the violets. The poem sets literature aside, then dwells on attractive natural sights.

Why the others are wrong
B: The speaker sets reading aside rather than defending it, and the second stanza describes nature rather than defending a lifestyle.
C: The speaker does not question Shakespeare''s worth ("I''ll meet him shortly") and cites nothing from his works.
D: No interpretation of Shakespeare is discussed or offered.',
  'published', 'text_structure_and_purpose');

-- Q58 · Choucair sculptures
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q58', 'craft_and_structure',
  'Some of the most striking sculptures of Lebanese artist Saloua Raouda Choucair are crafted from fiberglass and burnished metal, and Choucair at one point studied under Fernand Léger, a Paris-based painter often construed as an advocate of streamlined industrial forms in modern art. However, it would be a mistake to understand Choucair as embodying a thoroughly "machine age" sensibility. Several of her sculptures consist of interlocking wooden blocks. Others are totem-like stone carvings that suggest biological structures. On occasion, Choucair would even fuse the "industrial" and "organic" aspects of her creativity—for instance, by creating a silvery metallic sculpture with intersecting units that recall her wooden sculptures.',
  'for instance, by creating a silvery metallic sculpture with intersecting units that recall her wooden sculptures.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 59s on average; the middle half of correct answers take 37s to 1:28.',
  '[
    {"label": "A", "body": "It presents an argument that reconciles competing assessments of Choucair''s work."},
    {"label": "B", "body": "It illustrates how Choucair reconciled two tendencies mentioned earlier in the passage."},
    {"label": "C", "body": "It describes the purely industrial sculptures that are central to Choucair''s reputation."},
    {"label": "D", "body": "It explains how a single tendency mentioned previously has gradually dominated Choucair''s art."}]'::jsonb,
  'B', 'Why B is correct: The text shows two sides of Choucair''s art: "industrial" works in fiberglass and metal, and "organic" works in wood and stone. It then says she sometimes fused the two, and the underlined portion gives an example: a metal sculpture whose interlocking units recall her wooden ones. It illustrates how she combined the two tendencies.

Why the others are wrong
A: The underlined portion is an example from her art, not an argument about critics'' assessments.
C: The sculpture described blends metal with forms taken from her wooden work, so it is not purely industrial.
D: The example combines two tendencies; it does not show one gradually taking over.',
  'published', 'text_structure_and_purpose');

-- Q59 · Mitra indigo planting mirror
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q59', 'craft_and_structure',
  'This text is adapted from Dinabandhu Mitra''s 1860 drama The Indigo Planting Mirror. The term "Ryot" refers to a farmer with limited resources, while the "Saheb" is a local official.

FIRST RYOT: I am laboring with my plough for these two years, and I have cultivated a little piece of ground. That piece of ground which I prepared this year, I kept for sesamum, but one day, our young Saheb, riding on his horse, came to the place, and waiting there himself, took possession of the whole piece. How can the ryots live if this is to continue?',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 82% of its users answer it correctly, in 52s on average; the middle half of correct answers take 34s to 1:19.',
  '[
    {"label": "A", "body": "To evoke the peacefulness of the Ryot''s living situation"},
    {"label": "B", "body": "To communicate the Ryot''s sense of injustice"},
    {"label": "C", "body": "To illustrate the unusual nature of the Saheb''s conduct"},
    {"label": "D", "body": "To explain the Ryot''s role within his community"}]'::jsonb,
  'B', 'Why B is correct: The Ryot explains that he worked his land for two years and prepared a plot for sesame, but the young Saheb rode up and "took possession of the whole piece." He ends with the question "How can the ryots live if this is to continue?" The speech conveys his sense of injustice.

Why the others are wrong
A: His situation is anything but peaceful: his land has just been taken.
C: "If this is to continue" suggests the Saheb''s behavior is a pattern, not something unusual, and the focus is the Ryot''s grievance.
D: The Ryot describes what happened to him, not his role in the community.',
  'published', 'text_structure_and_purpose');

-- Q60 · Marlowe hero and leander
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q60', 'craft_and_structure',
  'This text is adapted from Christopher Marlowe''s 1598 narrative poem Hero and Leander. The story is set in ancient Greece. Here, Leander has undertaken a perilous swim across the sea to visit Hero, the woman he loves.

Leander, being near the land,
Cast down his weary feet and felt the sand.
Breathless albeit he were he rested not
Till to the solitary tower he got,
And knocked and called. At which celestial noise
The longing heart of Hero much more joys
Than nymphs and shepherds when the timbrel rings,
Or crooked dolphin when the sailor sings.',
  'Breathless albeit he were he rested not
Till to the solitary tower he got,
And knocked and called.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 53s on average; the middle half of correct answers take 29s to 1:29.',
  '[
    {"label": "A", "body": "It depicts a turning point in Leander''s desire to reach Hero primarily by depicting Leander''s immediate actions and emotions."},
    {"label": "B", "body": "It implies a comparison between the confidence that Leander feels upon reaching the shore and Hero''s own disregard for apparent difficulties."},
    {"label": "C", "body": "It underscores the extent of Leander''s determination to reach Hero."},
    {"label": "D", "body": "It draws a parallel between the daunting aspects of the natural world and Leander''s own disregard for danger."}]'::jsonb,
  'C', 'Why C is correct: Leander has just survived a dangerous swim, yet "breathless albeit he were he rested not" until he reached Hero''s tower, knocked and called. The underlined lines stress how determined he is to reach her.

Why the others are wrong
A: Leander''s desire to reach Hero does not change here; the lines show it carrying him past exhaustion.
B: The lines show Leander''s persistence, not confidence, and they say nothing about Hero facing difficulties.
D: The underlined lines do not describe the natural world; the sea and its dangers are not part of them.',
  'published', 'text_structure_and_purpose');

-- Q61 · Ofarrell fishing exploration
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q61', 'craft_and_structure',
  'Shay O''Farrell, James N. Sanchirico, and colleagues set out to assess how exploration helps humans respond to disruption, assessing a large dataset of fishing vessel travel patterns. Considering 2,494 trips by fishing vessels, which yielded a dataset of over half a million positional readings, the researchers discovered that the exploratory tendencies correlate with resilience and adaptation. For instance, fishing crews that branched out into regions during peaceful times thrived, relative to less adventurous vessels, when access to some common areas was restricted in 2009.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 59% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 39s to 1:36.',
  '[
    {"label": "A", "body": "To describe a research project that explains how fishing vessels record positional readings"},
    {"label": "B", "body": "To highlight the limitations of adaptive and exploratory approaches"},
    {"label": "C", "body": "To outline the methods and findings of a study by O''Farrell, Sanchirico, and colleagues"},
    {"label": "D", "body": "To illustrate how thousands of fishing vessels found new fishing grounds in 2009"}]'::jsonb,
  'C', 'Why C is correct: The text explains what O''Farrell, Sanchirico and colleagues studied (how exploration helps people respond to disruption), how (2,494 fishing trips and over half a million positional readings), and what they found (exploration correlates with resilience), with an example from 2009. It outlines a study''s methods and findings.

Why the others are wrong
A: The positional readings are the study''s data; the research is not about how vessels record them.
B: The study finds that exploration helps; it does not highlight its limits.
D: The 2009 example compares adventurous crews with less adventurous ones; it does not say thousands of vessels found new grounds.',
  'published', 'text_structure_and_purpose');

-- Q62 · Rachel maclean
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q62', 'craft_and_structure',
  'Rachel Maclean, a Scottish artist, investigates consumer culture in works that combine videos, constructions, and public performance, in varying configurations. In 2017, Maclean took up residence in the well-known Bullring shopping center in Birmingham, England. She stayed in the Bullring for roughly a month, donning outrageous costumes and documenting her escapades in film clips. While this project inserted rebellious gestures into regimented commercial settings, another project, a pop-up shop that Maclean opened in 2023, offered a different critique of modern merchandising. Here, the shop''s bold pink hues and unusual signage—with objects labeled not for sale—invite passersby to stop by and perhaps contemplate the permanence of small businesses.',
  null,
  'Which choice best describes the overall structure of the text?',
  'easy', 'OnePrep rates this easy: 64% of its users answer it correctly, in 41s on average; the middle half of correct answers take 24s to 1:12.',
  '[
    {"label": "A", "body": "The text sets forward a statement, then illustrates that statement with specific examples."},
    {"label": "B", "body": "The text profiles one artist, then celebrates another artist whose works are more prominent."},
    {"label": "C", "body": "The text praises an artist, then pivots to an unfavorable assessment of that artist''s work."},
    {"label": "D", "body": "The text describes a single work of art, then explains what inspired the work."}]'::jsonb,
  'A', 'Why A is correct: The first sentence states that Maclean investigates consumer culture through works that combine video, constructions and performance. The text then gives two examples: her month-long residence in the Bullring shopping center in 2017 and her 2023 pop-up shop. A statement comes first, then specific examples.

Why the others are wrong
B: Only one artist, Maclean, is discussed.
C: The text does not turn to criticism of Maclean''s work; it describes her projects favorably.
D: The text describes two works, not one, and does not explain what inspired them.',
  'published', 'text_structure_and_purpose');

-- Q63 · Troubadours
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q63', 'craft_and_structure',
  'Wandering poets and musicians known as troubadours roamed medieval Europe. These poets are easily imagined as solitary, rather moody individuals; many troubadours did indeed speak and sing about intense themes such as courtly romance. These realities should not obscure the fact that troubadours were diverse. Some of these entertainers were of relatively humble origins. However, other troubadours were highly educated by medieval standards and came from families that comprised the landed elites of the time.',
  'These realities should not obscure the fact that troubadours were diverse.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 76% of its users answer it correctly, in 46s on average; the middle half of correct answers take 28s to 1:14.',
  '[
    {"label": "A", "body": "It expresses doubt about the accuracy of a historical source."},
    {"label": "B", "body": "It rejects a theory about why troubadours became popular."},
    {"label": "C", "body": "It supports the position that many troubadours came from the same background."},
    {"label": "D", "body": "It presents an argument that is developed in the sentences that follow."}]'::jsonb,
  'D', 'Why D is correct: The text first admits the familiar picture of troubadours as solitary, moody singers of romance. The underlined sentence says these "realities" should not hide the fact that troubadours "were diverse." The next sentences develop that claim: some came from humble origins, others were educated members of landed families.

Why the others are wrong
A: No historical source is mentioned or doubted.
B: The text offers no theory about why troubadours became popular.
C: The text argues the opposite: troubadours came from very different backgrounds.',
  'published', 'text_structure_and_purpose');

-- Q64 · Mansfield ideal family
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q64', 'craft_and_structure',
  'The following text is from Katherine Mansfield''s 1921 short story "An Ideal Family."

Harold was too handsome, too handsome by far; that had been the trouble all along. No man had a right to such eyes, such lashes, and such lips; it was uncanny. As for his mother, his sisters, and the servants, it was not too much to say they made a young god of him; they worshipped Harold, they forgave him everything; and he had needed some forgiving ever since the time when he was thirteen and he had stolen his mother''s purse, taken the money, and hidden the purse in the cook''s bedroom.',
  'As for his mother, his sisters, and the servants',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 53% of its users answer it correctly, in 42s on average; the middle half of correct answers take 27s to 1:06.',
  '[
    {"label": "A", "body": "It anticipates the reactions detailed in the remainder of the sentence."},
    {"label": "B", "body": "It disregards the tragedy explained in the previous sentence."},
    {"label": "C", "body": "It builds on the previous sentence with an allusion to a character''s education."},
    {"label": "D", "body": "It leads into the remaining portions of the sentence by praising a setting."}]'::jsonb,
  'A', 'Why A is correct: The underlined portion names Harold''s mother, sisters and the servants. The rest of the sentence describes how they treated him: they "made a young god of him," "worshipped" him and "forgave him everything." The phrase sets up the reactions that follow.

Why the others are wrong
B: The previous sentence describes Harold''s looks; there is no tragedy in it.
C: The text mentions no education; the next detail is a theft when Harold was thirteen.
D: No setting is described or praised; the phrase introduces people.',
  'published', 'text_structure_and_purpose');

-- Q65 · Shonagon pillow book
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q65', 'craft_and_structure',
  'This passage is adapted from Sei Shōnagon''s late tenth century CE collection of reflections and anecdotes The Pillow Book, translated by Arthur Waley in 1928.

When I was away from the Palace on holidays, there were several Court gentlemen who used to come and visit us. This seemed to agitate the people of the house. I was, however, not at all sorry to see it put a stop to, for I had no very strong feeling about any of these visitors. But it was difficult without rudeness to be invariably "not at home" to people who were calling repeatedly at all hours of the night and day, all the more so because, precisely with those whose visits were causing most scandal, my acquaintance was in reality very slight.',
  null,
  'Which choice best states the main purpose of the text as a whole?',
  'medium', 'OnePrep rates this medium: 43% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 38s to 1:36.',
  '[
    {"label": "A", "body": "To contrast the narrator''s respect for the gentlemen with the indifference exhibited by the narrator''s acquaintances"},
    {"label": "B", "body": "To illustrate how the narrator and the narrator''s acquaintances react to the gentlemen"},
    {"label": "C", "body": "To emphasize the extent of the narrator''s dislike for visitors generally"},
    {"label": "D", "body": "To show why the narrator finds the presence of the gentlemen somewhat hard to understand"}]'::jsonb,
  'B', 'Why B is correct: The narrator describes how different people react to the Court gentlemen''s visits: the people of the house are "agitate[d]," while the narrator has "no very strong feeling" about the visitors but finds it hard to turn them away politely. The text shows the reactions of the narrator and those around the narrator.

Why the others are wrong
A: The narrator feels nothing strong about the gentlemen, so not respect, and the people of the house are agitated, not indifferent.
C: The narrator does not dislike visitors in general; the narrator simply feels nothing much about these ones.
D: The narrator understands the visits well enough; the difficulty is refusing them politely.',
  'published', 'text_structure_and_purpose');

-- Q66 · Rossetti apple gathering
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q66', 'craft_and_structure',
  'This text is adapted from Christina Rossetti''s 1862 poem "An Apple Gathering."

I plucked pink blossoms from my apple-tree
And wore them all that evening in my hair:
Then in due season when I went to see
I found no apples there.
With dangling basket all along the grass
As I had come I went the selfsame track:
My neighbours mocked me while they saw me pass
So empty-handed back.',
  null,
  'Which choice best describes the overall structure of the text?',
  'easy', 'OnePrep rates this easy: 51% of its users answer it correctly, in 39s on average; the middle half of correct answers take 23s to 1:03.',
  '[
    {"label": "A", "body": "It depicts the outcome of a rebellious action."},
    {"label": "B", "body": "It contrasts the perspectives of two communities."},
    {"label": "C", "body": "It presents a change within a single setting."},
    {"label": "D", "body": "It reveals the consequences of a character''s misdeeds."}]'::jsonb,
  'C', 'Why C is correct: The poem stays with the speaker''s apple tree and the path beside it. In spring the speaker plucks its blossoms; "in due season" there are no apples, and the speaker walks back the "selfsame track" with an empty basket while the neighbours mock. The poem presents a change within one setting.

Why the others are wrong
A: Picking the blossoms is not presented as an act of rebellion.
B: The neighbours mock the speaker, but the poem does not set two communities'' views against each other.
D: The speaker picked blossoms from her own tree. The poem shows the result but does not call it a misdeed.',
  'published', 'text_structure_and_purpose');

-- Q67 · Anderson seeds of america
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q67', 'craft_and_structure',
  'In the Seeds of America trilogy, her set of novels about the American Revolution, Laurie Halse Anderson depicts an unassuming young woman, Isabel, who seems to play an outsized role in historical events. At one point in the first Seeds of America novel, Chains, Isabel uncovers and helps to defeat a conspiracy that threatens the life of George Washington. Anderson''s series is of course a work of fiction, but it does call to mind some of the most intriguing tales and records of how women could nonetheless impact the course of the war. There was by some accounts a 1777 attempt on Washington''s life, and this conspiracy was purportedly discovered and foiled by Lydia Darragh, a Philadelphia homemaker.',
  'There was by some accounts a 1777 attempt on Washington''s life, and this conspiracy was purportedly discovered and foiled by Lydia Darragh, a Philadelphia homemaker.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 42s on average; the middle half of correct answers take 23s to 1:10.',
  '[
    {"label": "A", "body": "It explains why a character mentioned earlier is unrealistic."},
    {"label": "B", "body": "It offers an example of the sort of tales and records mentioned previously."},
    {"label": "C", "body": "It contradicts the passage''s otherwise positive assessment of Anderson''s trilogy."},
    {"label": "D", "body": "It shows why Anderson''s characters are popular among modern readers."}]'::jsonb,
  'B', 'Why B is correct: The sentence before says Anderson''s fiction recalls "tales and records" of women affecting the course of the Revolutionary War. The underlined sentence gives one: by some accounts, Lydia Darragh, a Philadelphia homemaker, uncovered a 1777 plot against Washington. It is an example of the kind of story just mentioned.

Why the others are wrong
A: The underlined sentence makes Isabel''s role seem more plausible, not unrealistic, by pointing to a real-life parallel.
C: The sentence supports the link between the trilogy and history; it does not criticize the books.
D: The text says nothing about how popular Anderson''s characters are.',
  'published', 'text_structure_and_purpose');

-- Q68 · Von arnim benefactress
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q68', 'craft_and_structure',
  'This text is adapted from Elizabeth von Arnim''s 1901 novel The Benefactress.

Peter, meditating on the banks of the river at Estcourt, came to the conclusion that a journey to London would be made unnecessary by the equal efficacy of a congratulatory letter.

He had been greatly moved by the news of his sister''s good fortune, and in the first flush of pleasure and sympathy had ordered his things to be packed in readiness for his departure by the night train. Then he had gone down to the river, and there, thinking the matter over quietly, amid the soothing influences of grey sky, grey water, and green grass, he gradually perceived that a letter would convey all that he felt quite well, perhaps better than any verbal expressions of joy.',
  null,
  'Which choice best states the purpose of the text?',
  'hard', 'OnePrep rates this hard: 54% of its users answer it correctly, in 1:18 on average; the middle half of correct answers take 51s to 1:56.',
  '[
    {"label": "A", "body": "To illustrate how Peter analyzed and addressed a gladdening development in his sister''s life"},
    {"label": "B", "body": "To depict Peter''s surprising indifference to a piece of fortunate news"},
    {"label": "C", "body": "To call into question Peter''s belief that a letter to his sister would convey emotion more effectively than a congratulatory visit would"},
    {"label": "D", "body": "To show how Peter''s sense of reserve makes him nervous about responding to his sister"}]'::jsonb,
  'A', 'Why A is correct: Peter is "greatly moved" by his sister''s good fortune and at first plans to travel to London. Then, thinking it over quietly by the river, he decides that a letter would convey his feelings just as well, "perhaps better." The text shows how he considered the happy news and decided how to respond.

Why the others are wrong
B: Peter is not indifferent: he is "greatly moved" and feels "pleasure and sympathy."
C: The narrator reports Peter''s reasoning without suggesting that it is wrong.
D: Peter is calm and reflective, soothed by his surroundings, not nervous.',
  'published', 'text_structure_and_purpose');

-- Q69 · Bronte villette
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q69', 'craft_and_structure',
  'The following text is from Charlotte Brontë''s 1853 novel Villette. The narrator has recently arrived at an inn located in the town of Villette, which is the endpoint of her travels.

As I slowly descended the broad staircase, halting on each step (for I was in wonderfully little haste to get down), I gazed at the high ceiling above me, at the painted walls around, at the wide windows which filled the house with light, at the veined marble I trod (for the steps were all of marble, though uncarpeted and not very clean), and contrasting all this with the dimensions of the closet assigned to me as a chamber, with the extreme modesty of its appointments, I fell into a philosophizing mood.',
  null,
  'Which choice best describes the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 45s to 1:41.',
  '[
    {"label": "A", "body": "To criticize the narrator''s materialistic mentality"},
    {"label": "B", "body": "To record the narrator''s leisurely impressions"},
    {"label": "C", "body": "To hint that the narrator is naturally uncommunicative"},
    {"label": "D", "body": "To foreshadow an interruption to the narrator''s reflections"}]'::jsonb,
  'B', 'Why B is correct: The narrator descends the staircase slowly, "in wonderfully little haste," taking in the ceiling, painted walls, wide windows and marble steps, and comparing them with her tiny room, which puts her in "a philosophizing mood." The text records her unhurried impressions.

Why the others are wrong
A: The narrator compares the grand house with her small room but is not criticized for wanting things.
C: Nothing suggests she is naturally quiet or reluctant to talk.
D: The text ends as she begins to reflect; it does not hint at anything interrupting her.',
  'published', 'text_structure_and_purpose');

-- Q70 · Natanii means
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q70', 'craft_and_structure',
  'Hip hop artist Natanii Means belongs to the Oglala Lakota, Umoⁿhoⁿ (Omaha), and Diné Nations; his music, accordingly, channels the historical and present-day realities of Native American life. It would be somewhat narrow, though, to understand Means''s work solely on the basis of musical expression. Complementing the recognition that his albums have garnered, Means runs the "Music Is Medicine Workshop." Music is naturally central to this initiative for young adults, but so are sound design, cinema, social advocacy, and storytelling generally—all of which contribute to the performances of the participants.',
  null,
  'Which choice best states the main purpose of the text as a whole?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 47s to 1:43.',
  '[
    {"label": "A", "body": "To establish Means''s identity as a member of multiple Native American communities"},
    {"label": "B", "body": "To connect specific albums by Means to the founding of the \"Music Is Medicine Workshop\""},
    {"label": "C", "body": "To demonstrate how a typical \"Music Is Medicine Workshop\" moves from preliminary stages to a final project"},
    {"label": "D", "body": "To describe how Means has combined music with other forms of creative activity"}]'::jsonb,
  'D', 'Why D is correct: The text says it would be "somewhat narrow" to judge Means only as a musician, and describes his "Music Is Medicine Workshop," where music sits alongside sound design, cinema, social advocacy and storytelling. Its purpose is to describe how he combines music with other creative work.

Why the others are wrong
A: Means''s Nations are mentioned only in the opening clause, as background.
B: No specific albums are named or linked to the workshop''s founding.
C: The text lists the workshop''s elements but does not describe how a workshop progresses from start to finish.',
  'published', 'text_structure_and_purpose');

-- Q71 · Indigenous rangers
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q71', 'craft_and_structure',
  'Programs that hire wildlife rangers of Indigenous descent have enjoyed broad-based support in Australia, according to ecological researchers Emilie Ens and Alana Grech. In 2018, polling in the state of Queensland, Australia, revealed that nearly four fifths of those surveyed supported Indigenous-led land management. Some of the same research revealed similarly broad-based enthusiasm for the recruitment of new rangers from among Indigenous peoples.',
  null,
  'Which choice best states the main purpose of the text?',
  'easy', 'OnePrep rates this easy: 57% of its users answer it correctly, in 48s on average; the middle half of correct answers take 32s to 1:12.',
  '[
    {"label": "A", "body": "To indicate the high level of public approval for specific policies"},
    {"label": "B", "body": "To question the current status of a policy"},
    {"label": "C", "body": "To point out the results of Indigenous-led environmental initiatives"},
    {"label": "D", "body": "To survey opinions about ecological research in Australia"}]'::jsonb,
  'A', 'Why A is correct: The text reports "broad-based support" in Australia for hiring Indigenous wildlife rangers, citing a 2018 poll in which nearly four fifths of people backed Indigenous-led land management, along with similar enthusiasm for recruiting Indigenous rangers. Its purpose is to show strong public approval for these policies.

Why the others are wrong
B: The text reports support for the policies; it does not question them.
C: The text gives poll results about public opinion, not results of the programs themselves.
D: The opinions surveyed concern land management and ranger hiring, not ecological research.',
  'published', 'text_structure_and_purpose');

-- Q72 · Conrad victory
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q72', 'craft_and_structure',
  'This text is adapted from Joseph Conrad''s 1915 novel Victory: An Island Tale.

There is, as every schoolboy knows in this scientific age, a very close chemical relation between coal and diamonds. It is the reason, I believe, why some people allude to coal as "black diamonds." Both these commodities represent wealth, but coal is a much less portable form of property. There is, from that point of view, a deplorable lack of concentration in coal. Now, if a coal-mine could be put into one''s waistcoat pocket—but it can''t! At the same time, there is a fascination in coal, the supreme commodity of the age in which we are camped like bewildered travellers in a garish, unrestful hotel.',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 56% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 39s to 1:39.',
  '[
    {"label": "A", "body": "To convey the narrator''s awareness of the high regard in which both coal and diamonds are held"},
    {"label": "B", "body": "To describe the processes that have led to the usage of coal and diamonds throughout communities that the narrator knows well"},
    {"label": "C", "body": "To present an admittedly unconventional theory about the scientific connection between coal and diamonds"},
    {"label": "D", "body": "To critique those who assume that coal and diamonds are commodities of comparable value"}]'::jsonb,
  'A', 'Why A is correct: The narrator notes the chemical link between coal and diamonds, the nickname "black diamonds," the fact that "both these commodities represent wealth," and the "fascination in coal, the supreme commodity of the age." The text conveys the narrator''s awareness of how highly both are valued.

Why the others are wrong
B: The text does not describe how coal or diamonds came to be used in any community.
C: The chemical link is something "every schoolboy knows," so it is not presented as an unconventional theory.
D: The narrator agrees that both represent wealth and only notes that coal is less portable. No one is criticized.',
  'published', 'text_structure_and_purpose');

-- Q73 · Brown wieland
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q73', 'craft_and_structure',
  'The following text is from Charles Brockden Brown''s 1798 novel Wieland; or the Transformation. In this passage, the narrator describes his father''s early years as an apprentice to a London merchant.

My father was not fortunate in the character of him under whose care he was now placed. He was treated with rigor, and full employment was provided for every hour of his time. His duties were laborious and mechanical. He had been educated with a view to this profession, and, therefore, was not tormented with unsatisfied desires. He did not hold his present occupations in abhorrence, because they withheld him from paths more flowery and more smooth, but he found in unintermitted labour, and in the sternness of his master, sufficient occasions for discontent.',
  'My father was not fortunate in the character of him under whose care he was now placed.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 49s on average; the middle half of correct answers take 27s to 1:20.',
  '[
    {"label": "A", "body": "It provides a generality that is held up to questioning."},
    {"label": "B", "body": "It mentions a goal that is further explained."},
    {"label": "C", "body": "It calls attention to an ambition that proves unrealistic."},
    {"label": "D", "body": "It surveys a situation that is elaborated upon."}]'::jsonb,
  'D', 'Why D is correct: The underlined sentence gives the general situation: the narrator''s father was unlucky in the master he served. The rest of the text fills it in: he was treated "with rigor," worked every hour at "laborious and mechanical" duties, and found "sufficient occasions for discontent" in his master''s "sternness."

Why the others are wrong
A: The details that follow support the opening statement; nothing questions it.
B: The sentence describes the father''s circumstances, not a goal he had.
C: No ambition is mentioned. The text even says the father "was not tormented with unsatisfied desires."',
  'published', 'text_structure_and_purpose');

-- Q74 · Bruges waterways
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q74', 'craft_and_structure',
  'Since the late Middle Ages, the fortunes of the Belgian city of Bruges have often been linked to the fates of nearby waterways. Located near Belgium''s northwestern coast, Bruges ranked as a major commercial power in the 1200s and 1300s, only to enter a state of decline when silt began to fill up the Zwin Inlet, the waterway that ensured Bruges''s access to the sea. The city remained a cultural center even as its economic importance eroded, though Bruges''s status began to rebound in the early 1900s, when new canal and port infrastructure revitalized commerce.',
  null,
  'Which choice best describes the overall purpose of the text?',
  'hard', 'OnePrep rates this hard: 73% of its users answer it correctly, in 1:24 on average; the middle half of correct answers take 50s to 2:11.',
  '[
    {"label": "A", "body": "To demonstrate how efforts to remove silt from the Zwin Inlet improved Bruges''s commerce"},
    {"label": "B", "body": "To develop a contrast between Bruges''s commercial and cultural roles in various time periods"},
    {"label": "C", "body": "To suggest that the role of waterways in the history of Bruges deserves further study"},
    {"label": "D", "body": "To illustrate how a specific factor has influenced Bruges in different eras"}]'::jsonb,
  'D', 'Why D is correct: The text traces how waterways shaped Bruges in different periods: access to the sea made it a commercial power in the 1200s and 1300s, silt in the Zwin Inlet brought decline, and new canals and port infrastructure revived it in the early 1900s. It shows one factor influencing the city across eras.

Why the others are wrong
A: The text never mentions removing silt; the recovery came from new canal and port infrastructure.
B: The cultural role is mentioned once, in passing. The text is organized around waterways and commerce.
C: The text does not call for further study.',
  'published', 'text_structure_and_purpose');

-- Q75 · Airport checked bags
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q75', 'craft_and_structure',
  'Travelers might naturally suppose that smaller airports would be more adept at retrieving and returning checked bags (that is, any luggage not carried on a flight by that same flight''s passengers and handled by airport staff instead). While understandable, this supposition conflicts with reality. At larger airports, correspondingly larger numbers of baggage claims personnel result in more efficient systems and faster delivery times. These same airports also host large airlines known to process checked bags rapidly and to compensate passengers for delays in returning checked bags; thus, these airlines have strong reputational incentives to return bags efficiently.',
  'smaller airports would be more adept at retrieving and returning checked bags (that is, any luggage not carried on a flight by that same flight''s passengers and handled by airport staff instead).',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 54s on average; the middle half of correct answers take 33s to 1:24.',
  '[
    {"label": "A", "body": "It juxtaposes two positions on an issue that remains unresolved."},
    {"label": "B", "body": "It casts doubt on the validity of an idea strongly endorsed earlier in the text."},
    {"label": "C", "body": "It emphasizes a viewpoint contradicted by evidence later in the text."},
    {"label": "D", "body": "It contrasts the accepted view of a phenomenon with a less traditional but more innovative explanation."}]'::jsonb,
  'C', 'Why C is correct: The underlined portion states what travelers "might naturally suppose": that smaller airports handle checked bags better. The text then says this "conflicts with reality" and gives evidence that larger airports are faster. It sets out a view that the rest of the text contradicts.

Why the others are wrong
A: Only one view is stated in the underlined portion, and the text treats the question as settled.
B: The underlined portion comes first, so there is no earlier endorsement for it to doubt.
D: The underlined portion states only the common assumption. The text''s own explanation follows later and is not presented as innovative.',
  'published', 'text_structure_and_purpose');

-- Q76 · Pennycook cheyne
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q76', 'craft_and_structure',
  'Gordon Pennycook, James Allan Cheyne, and colleagues have recently evaluated the apparently logical idea that strong evidence should effectively alter a person''s beliefs. When exposed to compelling, valid data, an individual should be able to reason through various possibilities and determine which one is most logically sound. However, as the researchers note, other thought processes reveal themselves as more decisive: shortsighted biases do sometimes indeed guide people in place of evidence, but Pennycook and colleagues also cite the role of expert intuition (rather than extensive data) in valued deliberations.',
  'Gordon Pennycook, James Allan Cheyne, and colleagues have recently evaluated the apparently logical idea that strong evidence should effectively alter a person''s beliefs.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 55% of its users answer it correctly, in 52s on average; the middle half of correct answers take 32s to 1:22.',
  '[
    {"label": "A", "body": "It places the research by Pennycook and colleagues in the context of previous investigations."},
    {"label": "B", "body": "It contrasts the hypothesis behind an investigation with the conclusions that the same investigation eventually reached."},
    {"label": "C", "body": "It summarizes the aim and principles significant to a particular research project."},
    {"label": "D", "body": "It conveys information about the methods used by Pennycook and colleagues."}]'::jsonb,
  'C', 'Why C is correct: The underlined sentence tells us what Pennycook, Cheyne and colleagues set out to examine: the seemingly logical idea that strong evidence should change a person''s beliefs. The next sentence spells out that principle, and the rest reports what the researchers found. It summarizes the project''s aim and the principle behind it.

Why the others are wrong
A: No earlier investigations are mentioned.
B: The contrast with the researchers'' conclusions comes later, after "However." The underlined sentence states only the idea being tested.
D: The text says nothing about how the research was carried out.',
  'published', 'text_structure_and_purpose');

-- Q77 · Dj kool herc
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q77', 'craft_and_structure',
  'Clive Campbell, a New York-based musician and entertainer also known as DJ Kool Herc, developed the rhythmic arrangements and performance cues that, to an extent, still guide breakdancing performances. While working as a DJ at dance parties in the mid-1970s, Herc would choose tracks with strong drumbeats. He would then play the percussion sections on repeat while calling out individual dancers; each one would take to the floor in a bravado performance of rhythmic and acrobatic feats. Herc''s breakdance template and iconic DJ setup—two record turntables in front, massive speakers to the sides—have proven so influential that some scholars date the birth of hip hop to his 1973 events.',
  'He would then play the percussion sections on repeat while calling out individual dancers',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 39s to 1:48.',
  '[
    {"label": "A", "body": "It demonstrates how Herc departed from the breakdance motifs used by previous entertainers."},
    {"label": "B", "body": "It emphasizes the importance of individual acrobatic displays at Herc''s breakdancing events."},
    {"label": "C", "body": "It pinpoints the innovation that accounts for Herc''s status among scholars of music."},
    {"label": "D", "body": "It calls attention to an important characteristic of Herc''s classic breakdancing format."}]'::jsonb,
  'D', 'Why D is correct: The text says Herc created the template that still guides breakdancing. The underlined portion describes a key part of that format: replaying the drum breaks while calling out individual dancers, each of whom then performed. It highlights an important feature of his breakdancing format.

Why the others are wrong
A: No earlier entertainers are mentioned, so the text shows no departure from them.
B: The dancers'' acrobatic feats are described after the underlined portion; the portion itself is about what Herc did.
C: The final sentence credits Herc''s "breakdance template and iconic DJ setup" together. It does not single out this practice as the reason for his standing.',
  'published', 'text_structure_and_purpose');

-- Q78 · Shelley to a skylark
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q78', 'craft_and_structure',
  'This text is adapted from Percy Bysshe Shelley''s 1820 poem "To a Skylark." The "thou" or "you" mentioned in the poem is a bird observed by the speaker.

In the golden lightning
Of the sunken sun,
Over which clouds are brightening,
Thou dost float and run;
Like an unbodied joy whose race is just begun.

The pale purple even
Melts around thy flight;
Like a star of Heaven,
In the broad day-light
Thou art unseen, but yet I hear thy shrill delight.',
  null,
  'Which choice best describes the overall structure of the text?',
  'hard', 'OnePrep rates this hard: 59% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 47s to 1:56.',
  '[
    {"label": "A", "body": "The speaker reflects on the movements of the bird, then notes the sound of its song."},
    {"label": "B", "body": "The speaker compares the bird to the sky, then contrasts its activities with human customs."},
    {"label": "C", "body": "The speaker expresses admiration for the bird, then hints at deeper feelings of intimidation."},
    {"label": "D", "body": "The speaker addresses the bird directly, then addresses the reader of the poem."}]'::jsonb,
  'A', 'Why A is correct: The first stanza follows the skylark''s movement: in the sunset it "dost float and run," "like an unbodied joy." The second stanza says that, though the bird is now "unseen," the speaker can still "hear thy shrill delight." The poem moves from the bird''s motion to the sound of its song.

Why the others are wrong
B: The bird is compared to "an unbodied joy" and to "a star of Heaven," not to the sky, and no human customs are mentioned.
C: The speaker''s admiration never turns into fear or intimidation.
D: The speaker addresses the bird ("thou") throughout and never turns to the reader.',
  'published', 'text_structure_and_purpose');

-- Q79 · Bernese mountain dogs
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q79', 'craft_and_structure',
  'Studying the genomic profiles of 33 Bernese mountain dogs, Anna Letko, Benoît Hédan, and team determined that, despite the geographic spread of this large canine breed and its frequent association with robust physical work, a lack of genetic diversity poses a liability across relevant dog populations. The team evaluated dogs from France, Sweden, Switzerland, and the US. Each group of Bernese mountain dogs displayed considerable genotypic similarities both internally and when compared to the other cohorts, leading the researchers to further conclude that outbreeding (i.e., breeding given animal populations with populations of dissimilar lineages) might preclude inbreeding-associated detriments to health.',
  'The team evaluated dogs from France, Sweden, Switzerland, and the US.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 46% of its users answer it correctly, in 1:44 on average; the middle half of correct answers take 58s to 2:42.',
  '[
    {"label": "A", "body": "It specifies the extent to which Letko, Hédan, and team evaluated Bernese mountain dogs from regions where the breed is most prominent."},
    {"label": "B", "body": "It cites a factor central to the framework used by a research team in evaluating Bernese mountain dogs."},
    {"label": "C", "body": "It signals how frequently Bernese mountain dogs have experienced outbreeding within specific areas."},
    {"label": "D", "body": "It implies that the geographical dissemination of Bernese mountain dogs is somewhat more prominent than the breed''s association with arduous physical tasks."}]'::jsonb,
  'B', 'Why B is correct: The study''s conclusions depend on comparing groups of dogs: each group was genetically similar "both internally and when compared to the other cohorts." The underlined sentence names those groups, dogs from four countries. It identifies a basic element of the framework the team used to evaluate the breed.

Why the others are wrong
A: The text does not say these four countries are where the breed is most common.
C: The sentence lists where the dogs came from. Outbreeding comes up later as a recommendation, not as something the dogs had experienced.
D: The sentence does not compare how widespread the breed is with its link to hard physical work.',
  'published', 'text_structure_and_purpose');

-- Q80 · Whitman live oak
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q80', 'craft_and_structure',
  'This text is adapted from Walt Whitman''s 1892 poem "I Saw in Louisiana a Live-Oak Growing."

All alone stood it and the moss hung down from the branches,
Without any companion it grew there uttering joyous leaves of dark green,
And its look, rude, unbending, lusty, made me think of myself,
But I wondered how it could utter joyous leaves standing alone there without its friend near, for I knew I could not,',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 71% of its users answer it correctly, in 52s on average; the middle half of correct answers take 32s to 1:21.',
  '[
    {"label": "A", "body": "The speaker is impressed by the tree, then starts to see the tree as unremarkable."},
    {"label": "B", "body": "The speaker worries about the state of a friendship, then finds solace by observing the tree."},
    {"label": "C", "body": "The speaker speculates about the tree''s past, then focuses on the tree''s stately appearance."},
    {"label": "D", "body": "The speaker observes the tree closely, then takes it as a symbol of human interactions."}]'::jsonb,
  'D', 'Why D is correct: The speaker describes the live-oak closely: standing alone, hung with moss, "uttering joyous leaves," with a "rude, unbending, lusty" look. Then the speaker relates it to people: it reminds the speaker of himself, and he wonders how it can thrive "without its friend near, for I knew I could not." The tree becomes a symbol for human companionship.

Why the others are wrong
A: The speaker never finds the tree ordinary; his wonder at it grows.
B: The poem begins with the tree, not with a worry about friendship, and the tree prompts a sense of difference rather than comfort.
C: The speaker does not speculate about the tree''s past.',
  'published', 'text_structure_and_purpose');

-- Q81 · Moliere middle class gentleman
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q81', 'craft_and_structure',
  'This text is adapted from Molière''s circa 1670 play The Middle-Class Gentleman. Here, Monsieur Jourdain is describing one of his friends.

Is it not a thing which does me great honor, that a person of this quality is seen to come so often to my house, who calls me his dear friend and treats me as if I were his equal? He has more regard for me than one would ever imagine, and, in front of everyone, he shows me so much affection that I am embarrassed myself.',
  null,
  'Which choice best describes the main purpose of the text?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 55s on average; the middle half of correct answers take 35s to 1:24.',
  '[
    {"label": "A", "body": "To illustrate the speaker''s desperation to improve his social status"},
    {"label": "B", "body": "To highlight the speaker''s discomfort with the presence of another character"},
    {"label": "C", "body": "To emphasize the high regard in which another character holds the speaker"},
    {"label": "D", "body": "To suggest the speaker is eager to attain greater recognition"}]'::jsonb,
  'C', 'Why C is correct: Monsieur Jourdain stresses how highly his friend thinks of him: a person "of this quality" visits often, calls him "his dear friend," treats him "as if I were his equal," and shows him so much affection in public that Jourdain is embarrassed. The speech emphasizes the friend''s regard for him.

Why the others are wrong
A: Jourdain is pleased and flattered, not desperate.
B: He is honored by the visits; his only embarrassment comes from the amount of affection shown.
D: He describes recognition he already enjoys; he does not say he wants more.',
  'published', 'text_structure_and_purpose');

-- Q82 · More humble virtue
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q82', 'craft_and_structure',
  'This text is adapted from Hannah More''s 1796 poem "Humble and Unnoticed Virtue."

O my son!
The ostentatious virtues which still press
For notice and for praise; the brilliant deeds
Which live but in the eye of observation—
These have their meed at once, but there''s a joy
To the fond votaries of fame unknown—
To hear the still small voice of conscience speak.',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 35s to 1:33.',
  '[
    {"label": "A", "body": "To contrast earlier and later stages in the life of a specific type of person"},
    {"label": "B", "body": "To argue that humility can be an asset in the pursuit of power and glory"},
    {"label": "C", "body": "To examine two alternatives that both have appealing aspects"},
    {"label": "D", "body": "To reveal the similarities between conflicting versions of history"}]'::jsonb,
  'C', 'Why C is correct: The speaker sets "ostentatious virtues," which "have their meed at once" (an immediate reward of praise), beside a quieter joy unknown to those who seek fame: hearing "the still small voice of conscience." Both are presented as having something to offer, so the text examines two appealing alternatives.

Why the others are wrong
A: The poem compares two kinds of virtue, not two stages of anyone''s life.
B: The quiet joy of conscience is set against the pursuit of glory; humility is not presented as a route to power.
D: The poem says nothing about history.',
  'published', 'text_structure_and_purpose');

-- Q83 · Millay departure
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q83', 'craft_and_structure',
  'This text is adapted from Edna St. Vincent Millay''s 1919 poem "Departure."

It''s little I care what path I take,
And where it leads it''s little I care,
But out of this house, lest my heart break,
I must go, and off somewhere!

It''s little I know what''s in my heart,
What''s in my mind it''s little I know,
But there''s that in me must up and start,
And it''s little I care where my feet go!',
  null,
  'Which choice best describes the overall structure of the text?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 49s on average; the middle half of correct answers take 31s to 1:13.',
  '[
    {"label": "A", "body": "The speaker expresses confusion while asserting that action is needed."},
    {"label": "B", "body": "The speaker evokes distant events while anticipating a troubled future."},
    {"label": "C", "body": "The speaker imagines a pleasant future while paraphrasing a heated argument."},
    {"label": "D", "body": "The speaker addresses an old friend while envisioning a life of solitude."}]'::jsonb,
  'A', 'Why A is correct: The speaker admits uncertainty again and again ("It''s little I know what''s in my heart, / What''s in my mind it''s little I know") while insisting on leaving: "out of this house… / I must go" and "there''s that in me must up and start." The poem pairs confusion with a strong need to act.

Why the others are wrong
B: The speaker recalls no distant events and does not predict trouble; the poem is about leaving now.
C: The speaker does not imagine a pleasant future, and no argument is reported.
D: No friend is addressed; the speaker is talking about herself.',
  'published', 'text_structure_and_purpose');

-- Q84 · Dvorak new world
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q84', 'craft_and_structure',
  'When Antonin Dvořák composed his New World Symphony in the 1890s, he didn''t simply set out to represent the best-known figures and moments from American history. Dvořák, himself a Czech composer then living in New York, wanted to channel the music and traditions of populations that had seldom guided the classical music of his day. He drew upon Black and Native American sources, crafting an expansive record of America''s musical history by bringing the traditions of these groups into classical concert halls—and by seeking out talented musicians steeped in uniquely American forms. For instance, a talented African American baritone, Harry Burleigh, served as Dvořák''s assistant and enriched Dvořák''s understanding of Black religious music.',
  null,
  'Which choice best describes the overall purpose of the text?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 37s on average; the middle half of correct answers take 18s to 1:05.',
  '[
    {"label": "A", "body": "To catalog the difficulties that Dvořák encountered while composing the New World Symphony"},
    {"label": "B", "body": "To assert that Dvořák''s New World Symphony was more influential than Dvořák''s subsequent works"},
    {"label": "C", "body": "To explain the motives and approaches that guided Dvořák''s New World Symphony project"},
    {"label": "D", "body": "To describe how Dvořák and Burleigh successfully promoted the New World Symphony"}]'::jsonb,
  'C', 'Why C is correct: The text explains what Dvořák wanted (to channel the music of populations that had seldom shaped classical music) and how he went about it: drawing on Black and Native American sources and working with musicians such as Harry Burleigh. It explains the motives and methods behind the symphony.

Why the others are wrong
A: The text describes no difficulties Dvořák faced.
B: Dvořák''s later works are not mentioned.
D: Burleigh helped Dvořák understand Black religious music; the text says nothing about promoting the symphony.',
  'published', 'text_structure_and_purpose');

-- Q85 · Hawthorne marble faun
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q85', 'craft_and_structure',
  'The following text is from Nathaniel Hawthorne''s 1860 novel The Marble Faun.

Miriam''s sadder mood, it might be, had at first an effect on Donatello''s spirits. It checked the joyous ebullition into which they would otherwise have effervesced when he found himself in her society, not, as heretofore, in the old gloom of Rome, but under that bright soft sky and in those Arcadian woods. He was silent for a while; it being, indeed, seldom Donatello''s impulse to express himself copiously in words. His usual modes of demonstration were by the natural language of gesture, the instinctive movement of his agile frame, and the unconscious play of his features, which, within a limited range of thought and emotion, would speak volumes in a moment.',
  'His usual modes of demonstration were by the natural language of gesture, the instinctive movement of his agile frame, and the unconscious play of his features',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 84% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 46s to 1:52.',
  '[
    {"label": "A", "body": "It calls into question the previous sentence''s praise of Donatello''s demeanor."},
    {"label": "B", "body": "It clarifies the previous sentence''s claim about Donatello''s habits of communication."},
    {"label": "C", "body": "It concludes the discussion as a whole by suggesting a reconciliation between Donatello and Miriam."},
    {"label": "D", "body": "It contrasts Donatello''s natural high spirits with the gloom of his surroundings."}]'::jsonb,
  'B', 'Why B is correct: The sentence before says Donatello was silent, since he seldom expressed himself "copiously in words." The underlined portion explains how he usually did express himself: through gesture, the movement of his body and the play of his features. It clarifies the earlier claim about how he communicates.

Why the others are wrong
A: The previous sentence does not praise Donatello''s manner, and the underlined portion does not question it.
C: The text does not end with a reconciliation between Donatello and Miriam.
D: The contrast between gloomy Rome and the bright woods comes earlier. The underlined portion is about how Donatello communicates.',
  'published', 'text_structure_and_purpose');

-- Q86 · Steinbeck grapes of wrath
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q86', 'craft_and_structure',
  'John Steinbeck''s concern with the hardships of migrant farm workers during the Great Depression culminated in the 1939 novel The Grapes of Wrath, an expansive social saga that many critics regard as the American author''s masterpiece. Remarkable in scope, this book is the product of what, to Steinbeck, felt like a series of false starts. Mere years before he composed The Grapes of Wrath, Steinbeck penned L''Affaire Lettuceberg, a darkly satirical portrayal of the injustices that farm workers faced. He ultimately decided not to publish this work and destroyed its manuscript. Steinbeck also composed a 1930s play featuring impoverished farm workers as its protagonists. This text, too, never reached the press and has not survived.',
  null,
  'Which choice best describes the purpose of the text?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 52s to 1:50.',
  '[
    {"label": "A", "body": "To note parallels between The Grapes of Wrath and a few of Steinbeck''s unpublished writings"},
    {"label": "B", "body": "To contrast Steinbeck''s The Grapes of Wrath with some of the author''s less ambitious projects"},
    {"label": "C", "body": "To show how Steinbeck''s approach to writing evolved during the composition of The Grapes of Wrath"},
    {"label": "D", "body": "To imply that the Steinbeck publications that followed The Grapes of Wrath were dissatisfying to Steinbeck himself"}]'::jsonb,
  'A', 'Why A is correct: The text calls The Grapes of Wrath the product of "a series of false starts" and describes two of them: L''Affaire Lettuceberg, a satire about farm workers'' injustices, and a play about poor farm workers. Neither was published. The text points out what these works share with the novel.

Why the others are wrong
B: The earlier works share the novel''s subject; the text does not call them less ambitious or set them against it.
C: The false starts came before the novel; the text does not describe how Steinbeck''s method changed while writing it.
D: The text does not discuss anything Steinbeck published after The Grapes of Wrath.',
  'published', 'text_structure_and_purpose');

-- Q87 · Aztec tlaxcala
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q87', 'craft_and_structure',
  'By the time of its sudden collapse in 1521, the Aztec Empire had accumulated significant territory in Mesoamerica but had not fully integrated the areas within its farthest borders, which extended from Mexico''s western to eastern coast. Here, a group of four city-states collectively known as Tlaxcala constituted the main anomaly. Surrounded by Aztec territory on all sides, Tlaxcala remained autonomous up to the broader Empire''s fall, but the situation surrounding Tlaxcala should not be construed as truly symptomatic of Aztec political or military fragility: the Aztec Empire was expanding (albeit not into Tlaxcala''s own region of influence) when external shocks led to the Empire''s demise.',
  null,
  'Which choice best states the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 64% of its users answer it correctly, in 1:23 on average; the middle half of correct answers take 56s to 2:00.',
  '[
    {"label": "A", "body": "To provide a summary of Tlaxcala''s largely overlooked involvement in reversing the military and political fortunes of the Aztec Empire generally"},
    {"label": "B", "body": "To contend that Tlaxcala''s role in the formation of Aztec national boundaries was markedly more significant than its role in the decline of the Aztec Empire"},
    {"label": "C", "body": "To proffer examples of the manner in which Tlaxcala resisted Aztec political hegemony even during periods when the Aztec Empire was generally ascendant"},
    {"label": "D", "body": "To observe that the rather conspicuous status of Tlaxcala as independent from Aztec rule does not explain the downfall of the Aztec Empire"}]'::jsonb,
  'D', 'Why D is correct: The text notes that Tlaxcala stayed independent though surrounded by Aztec territory, then argues that this "should not be construed as truly symptomatic of Aztec political or military fragility," since the empire was still expanding when outside shocks brought it down. The point is that Tlaxcala''s independence does not explain the empire''s fall.

Why the others are wrong
A: The text does not say Tlaxcala helped reverse the empire''s fortunes.
B: The text makes no claim about Tlaxcala''s part in forming the empire''s borders.
C: The text says Tlaxcala remained autonomous but gives no examples of how it resisted.',
  'published', 'text_structure_and_purpose');

-- Q88 · Muzak squier
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q88', 'craft_and_structure',
  'The unobtrusive background music played in hotels and offices has been known by a few different names—"muzak," "elevator music"—and has been assigned a few different functions in the course of the past hundred years. For some musicologists and psychologists, muzak is meant to be soothing—to mitigate the anxieties of navigating crowded and possibly unfamiliar settings. For others, including muzak pioneer George O. Squier, so-called elevator music facilitated profit and productivity. Squier established the company that popularized the term "muzak," Wired Radio Inc., in 1922; the company would go on to promote muzak as a way of intensifying work output, claiming that synchronized 15-minute stretches of muzak could enable workers to focus their energies.',
  null,
  'Which choice best describes the purpose of the text?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 55s on average; the middle half of correct answers take 33s to 1:23.',
  '[
    {"label": "A", "body": "To analyze the creator of muzak and a few controversies that he addressed"},
    {"label": "B", "body": "To catalog various uses of muzak and finally advocate a single use"},
    {"label": "C", "body": "To describe muzak and specify some of the roles attributed to it"},
    {"label": "D", "body": "To note the origins of muzak and refute a few criticisms of it"}]'::jsonb,
  'C', 'Why C is correct: The text describes muzak (unobtrusive background music, also called "elevator music") and the different functions people have assigned to it: some see it as soothing, while Squier promoted it to raise productivity. It describes muzak and the roles attributed to it.

Why the others are wrong
A: Squier is one of several views mentioned, and the text describes no controversies.
B: The text reports different uses without arguing for any one of them.
D: The text does not respond to criticisms of muzak.',
  'published', 'text_structure_and_purpose');

-- Q89 · Blue whale calls
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q89', 'craft_and_structure',
  'Whales'' calls yield many insights about the population health of these animals. Some of the most recent calls and songs observed by marine biologists signal hope for vulnerable species. Australian scientists recorded the "vocalizations" of the Southern Ocean''s blue whales between 2006 and 2011. The takeaway? Blue whale populations could have stabilized after years of decline, based on the number and the nature of the songs observed by researchers. Some scientists are even optimistic that these massive whales could be increasing in number.',
  null,
  'Which choice best states the main purpose of the text as a whole?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 51s on average; the middle half of correct answers take 33s to 1:17.',
  '[
    {"label": "A", "body": "To emphasize that the songs and calls of blue whales suggest a favorable situation"},
    {"label": "B", "body": "To illustrate the reasons that blue whales are different from other whale species"},
    {"label": "C", "body": "To describe the typical song of a blue whale observed in the Southern Ocean"},
    {"label": "D", "body": "To explain why Australian researchers began to study blue whales"}]'::jsonb,
  'A', 'Why A is correct: The text says whale calls reveal a population''s health, then reports that recent recordings "signal hope": the number and nature of blue whale songs suggest populations may have stabilized, and some scientists think they could be growing. Its purpose is to stress that the songs point to a hopeful situation.

Why the others are wrong
B: Blue whales are not compared with other species.
C: The text does not describe what a typical blue whale song sounds like; it reports what the songs suggest.
D: The text does not say why the Australian scientists began their study.',
  'published', 'text_structure_and_purpose');

-- Q90 · Aerographene
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q90', 'craft_and_structure',
  'When researchers at Zhejiang University discovered aerographene in 2013, they uncovered a substance of remarkable intrinsic properties. Aerographene is technically an extreme low-density solid, one with high air content and high resilience when compressed. Currently, aerographene enjoys a measure of fame as the least dense substance on Earth, yet engineers envision a variety of uses for this remarkable substance. With its high absorbency, aerographene could be instrumental in cleaning up oceanic oil spills. With its relatively high electrical conductivity, it could become a lightweight component of batteries.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 53s on average; the middle half of correct answers take 33s to 1:21.',
  '[
    {"label": "A", "body": "The text outlines the traits of aerographene, then calls attention to a few possible applications of this material."},
    {"label": "B", "body": "The text explains why aerographene fascinates researchers, then argues that this fascination extends to the general public."},
    {"label": "C", "body": "The text indicates that aerographene represents an unprecedented development, then argues that this material will require further modifications."},
    {"label": "D", "body": "The text describes how aerographene was developed, then surveys new research on the properties of aerographene."}]'::jsonb,
  'A', 'Why A is correct: The text first describes aerographene''s properties: an extremely low-density solid with high air content, resilient under compression, and the least dense substance on Earth. It then turns to possible uses: cleaning up oil spills thanks to its absorbency, and lighter batteries thanks to its conductivity. Traits first, then applications.

Why the others are wrong
B: The text mentions the material''s "fame" but does not argue anything about the public''s fascination.
C: The text does not say the material needs further modification.
D: The text gives only the year and place of discovery, and it describes possible uses rather than new research on its properties.',
  'published', 'text_structure_and_purpose');

-- Q91 · Samuelsson gumbo
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q91', 'craft_and_structure',
  'Shrimp, sausage, rice, vegetables, and a spiced, simmered sauce base are among the signature ingredients in gumbo, a staple of New Orleans cuisine. Still, for Swedish-Ethiopian chef Marcus Samuelsson, gumbo''s complexity of taste and heritage is traceable to two other ingredients: okra and filé. In his 2020 cookbook The Rise: Black Cooks and the Soul of American Food, Samuelsson cited the okra plant as a defining feature of African American cooking and filé, a seasoning derived from the sassafras plant, as an ingredient with a Native American heritage. Most gumbo recipes call for only one of these two ingredients; Samuelsson''s uses both to achieve a flavorful balance.',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 88% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 41s to 1:30.',
  '[
    {"label": "A", "body": "The text lists the important elements of gumbo, then discusses one chef''s noteworthy gumbo recipe."},
    {"label": "B", "body": "The text surveys different gumbo recipes, then advocates one specific recipe as superior."},
    {"label": "C", "body": "The text profiles an unconventional chef, then critiques the gumbo recipes of more established chefs."},
    {"label": "D", "body": "The text highlights a few challenges in preparing gumbo, then notes how one chef has overcome those challenges."}]'::jsonb,
  'A', 'Why A is correct: The text first lists gumbo''s signature ingredients, then turns to Samuelsson, who traces its taste and heritage to okra (African American cooking) and filé (Native American heritage), and whose recipe stands out because it uses both where most use one. Elements of gumbo first, then one chef''s notable recipe.

Why the others are wrong
B: The text does not survey different recipes or claim that Samuelsson''s is the best.
C: No other chefs'' recipes are criticized.
D: The text describes no difficulties in making gumbo.',
  'published', 'text_structure_and_purpose');

-- Q92 · Herodotus phoenicians
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q92', 'craft_and_structure',
  'According to the ancient Greek historian Herodotus, the Phoenicians successfully sailed around the southern tip of Africa around 600 BCE. This voyage would represent a remarkable feat for Phoenician civilization, which was based in cities in northern Africa and western Asia on the borders of the Mediterranean Sea. Later historians such as Polybius disputed the idea that Phoenicians could have circumnavigated, or "sailed around," the entire African continent, but the successful 2008–2010 voyage of the Phoenicia—a modern ship modeled entirely on ancient Phoenician methods—proved Herodotus''s circumnavigation claims to be highly realistic.',
  'According to the ancient Greek historian Herodotus, the Phoenicians successfully sailed around the southern tip of Africa around 600 BCE.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 52s on average; the middle half of correct answers take 32s to 1:18.',
  '[
    {"label": "A", "body": "It establishes a theory that the passage ultimately portrays as questionable."},
    {"label": "B", "body": "It conveys the magnitude of the difficulties that the Phoenicians most likely faced in performing a particular feat of navigation."},
    {"label": "C", "body": "It sets forth a supposition that appears to be valid based on evidence introduced later in the passage."},
    {"label": "D", "body": "It provides a definition that the passage later depicts as only partially valid."}]'::jsonb,
  'C', 'Why C is correct: The underlined sentence reports Herodotus''s claim that Phoenicians sailed around the southern tip of Africa. The text admits that later historians doubted it, but says the 2008–2010 voyage of a ship built with ancient Phoenician methods showed the claim to be "highly realistic." The sentence sets out a claim that later evidence supports.

Why the others are wrong
A: The text ends by treating the claim as realistic, not questionable.
B: The underlined sentence reports the claim; it does not describe how hard the voyage would have been.
D: The sentence reports a historical claim, not a definition.',
  'published', 'text_structure_and_purpose');

-- Q93 · Shonibare african library
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q93', 'craft_and_structure',
  'Yinka Shonibare''s art installation The African Library (2018) consists of 6,000 books, each one bearing the name of an important person from African history. These books are colorfully patterned, sometimes with plant and floral motifs. Each commemorated person''s name is printed in gold leaf on the relevant book''s spine. Altogether, the items in The African Library are meant to prompt viewers to think about the forms of colonization, migration, and cultural exchange that shaped societies all across Africa.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 46s on average; the middle half of correct answers take 27s to 1:13.',
  '[
    {"label": "A", "body": "The text describes an art installation by Shonibare, then comments on the installation''s broader purpose."},
    {"label": "B", "body": "The text explains why The African Library is important, then addresses criticisms of Shonibare''s artistic choices."},
    {"label": "C", "body": "The text lists a few of the books found in The African Library, then shows why these books are more important than others chosen by Shonibare."},
    {"label": "D", "body": "The text offers a profile of Shonibare, then describes how a specific installation was influenced by multiple artists."}]'::jsonb,
  'A', 'Why A is correct: The text first describes The African Library: 6,000 patterned books, each naming an important person from African history in gold leaf on the spine. The last sentence explains its broader purpose: to make viewers think about the colonization, migration and cultural exchange that shaped African societies.

Why the others are wrong
B: No criticisms of Shonibare''s choices are mentioned.
C: No individual books are listed, and none is ranked above the others.
D: The text does not profile Shonibare, and no other artists are mentioned.',
  'published', 'text_structure_and_purpose');

-- Q94 · Grand beth book
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q94', 'craft_and_structure',
  'This text is adapted from Sarah Grand''s 1897 novel The Beth Book.

During the next two years, Beth continued to look on at life, with eyes wide open, deeply interested.
Her mind at this time, acting without conscious effort, was a mere photographic apparatus for the registration of impressions on the brain. Every incident stored and docketed itself somewhere in her consciousness for future use, and it was upon this hoard that she drew eventually with such astonishing effect.',
  'During the next two years, Beth continued to look on at life, with eyes wide open, deeply interested.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 36s to 1:38.',
  '[
    {"label": "A", "body": "It describes Beth''s way of thinking during a specific period of time."},
    {"label": "B", "body": "It depicts Beth as unnecessarily focused on her own emotions."},
    {"label": "C", "body": "It calls attention to Beth''s most powerful memories."},
    {"label": "D", "body": "It shows why Beth has become fascinated with other characters."}]'::jsonb,
  'A', 'Why A is correct: The underlined sentence says that, for two years, Beth "continued to look on at life, with eyes wide open, deeply interested." The rest of the text expands on this way of thinking: her mind worked like "a mere photographic apparatus," storing impressions for later. It describes how Beth''s mind worked during that period.

Why the others are wrong
B: Beth is described as watching the world around her, not dwelling on her own feelings.
C: The underlined sentence describes a general habit of observing, not particular memories.
D: No other characters are mentioned.',
  'published', 'text_structure_and_purpose');

-- Q95 · Octopus color change
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q95', 'craft_and_structure',
  'Octopuses change color to escape predators—though the energy costs of such a maneuver are enormous. Researchers Sofie Sonner and Kirt L. Onthank examined how chromatophores, small organs that facilitate color change, functioned in 17 samples of octopus skin. By considering levels of oxygen consumption—a proxy for an octopus''s total metabolic activity—during conditions that would prompt color change, these researchers found that camouflage involves high metabolic "costs" for octopuses. In fact, the metabolic requirements of color change are nearly as high as the requirements of all of a resting octopus''s other bodily processes combined.',
  'In fact, the metabolic requirements of color change are nearly as high as the requirements of all of a resting octopus''s other bodily processes combined.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 47s to 1:55.',
  '[
    {"label": "A", "body": "It illustrates why octopuses ultimately find camouflage counterproductive to their survival."},
    {"label": "B", "body": "It highlights the extent of the metabolic \"costs\" that octopuses must incur to change color."},
    {"label": "C", "body": "It describes the outcome of lowering the metabolic \"costs\" of an octopus''s activities."},
    {"label": "D", "body": "It specifies the conditions under which octopuses most readily change color."}]'::jsonb,
  'B', 'Why B is correct: The sentence before says camouflage has high metabolic "costs." The underlined sentence, starting "In fact," shows how high: color change requires nearly as much as all of a resting octopus''s other bodily processes combined. It highlights the size of those costs.

Why the others are wrong
A: The text says color change is costly, not that it harms the octopus''s survival; it opens by saying octopuses use it to escape predators.
C: The text does not describe lowering any costs.
D: The sentence measures the cost of color change; it does not say when octopuses are most likely to change color.',
  'published', 'text_structure_and_purpose');

-- Q96 · Cellini autobiography
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q96', 'craft_and_structure',
  'This text is adapted from Benvenuto Cellini''s Autobiography. Cellini lived from 1500 to 1571; this translation from the Italian is by John Addington Symonds and was published in 1887.

My father began teaching me to play upon the flute and sing by note; although I was of that tender age when little children are wont to take pastime in whistles and such toys, I had an inexpressible dislike for it, and played and sang only to obey him. My father in those times fashioned wonderful organs with pipes of wood, spinets the fairest and most excellent which then could be seen, viols and lutes and harps of the most beautiful and perfect construction. He was an engineer, and had marvelous skill in making instruments for lowering bridges and for working mills.',
  'My father began teaching me to play upon the flute and sing by note',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 50s on average; the middle half of correct answers take 27s to 1:20.',
  '[
    {"label": "A", "body": "It cites the role of the author''s father in the author''s musical training."},
    {"label": "B", "body": "It emphasizes the extent of the author''s aversion to learning how to play music."},
    {"label": "C", "body": "It praises the patience exhibited by the author''s father."},
    {"label": "D", "body": "It presents information about the skill of the author''s father in fields such as music and engineering."}]'::jsonb,
  'A', 'Why A is correct: The underlined portion says that Cellini''s father began teaching him the flute and singing. It identifies the father''s role in his musical training, before Cellini goes on to describe his dislike of the lessons and his father''s other skills.

Why the others are wrong
B: Cellini''s dislike of music is described after the underlined portion, not in it.
C: The text does not mention the father''s patience.
D: The father''s skill as an instrument maker and engineer is described later in the text, not in the underlined portion.',
  'published', 'text_structure_and_purpose');

-- Q97 · Bahram gur shahnama
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q97', 'craft_and_structure',
  'Multiple images depict the legendary hero-king Bahram Gur, whose adventures are described in the Persian epic The Shahnama (The Book of Kings, composed by Abu al-Qāsim Ferdowsi circa 977 to 1010 CE), defeating monstrous presences in battle. In one illuminated manuscript page currently in the collection of the Cleveland Museum of Art, Bahram Gur emerges victorious against a dragon. Another manuscript depicts him overcoming the karg, a mythical horned wolf. Though style and content vary for these depictions, each one celebrates Bahram Gur (and, by extension, Persian civilization) as symbolic of strength and security.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 59s on average; the middle half of correct answers take 40s to 1:28.',
  '[
    {"label": "A", "body": "To describe an episode from The Shahnama that has proven particularly difficult to interpret"},
    {"label": "B", "body": "To explain why some images of Bahram Gur incorporate details that are not included in other images of this figure"},
    {"label": "C", "body": "To draw parallels between Bahram Gur''s encounters with monstrous figures and particular events in Persian history"},
    {"label": "D", "body": "To contend that various depictions of Bahram Gur ultimately convey similar ideas"}]'::jsonb,
  'D', 'Why D is correct: The text describes several images of Bahram Gur defeating monsters, such as a dragon on one manuscript page and the karg on another, and concludes that, though they vary in style and content, "each one celebrates Bahram Gur" as a symbol of strength and security. Its purpose is to argue that the different depictions share a message.

Why the others are wrong
A: The text does not say any episode is hard to interpret.
B: The text notes that the images vary but does not explain why.
C: No events from Persian history are compared to Bahram Gur''s battles.',
  'published', 'text_structure_and_purpose');

-- Q98 · Wilde by the arno
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q98', 'craft_and_structure',
  'This text is adapted from Oscar Wilde''s 1881 poem "By the Arno." The title refers to a river that famously flows through the center of Florence, Italy.

The dew is bright upon the hill,
And bright the blossoms overhead,
But ah! the grasshoppers have fled,
The little Attic song is still.

Only the leaves are gently stirred
By the soft breathing of the gale,
And in the almond-scented vale
The lonely nightingale is heard.

The day will make thee silent soon,
O nightingale sing on for love!
While yet upon the shadowy grove
Splinter the arrows of the moon.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 55s on average; the middle half of correct answers take 32s to 1:26.',
  '[
    {"label": "A", "body": "To trace the origins of the speaker''s creativity"},
    {"label": "B", "body": "To convey the mostly peaceful mood of a landscape"},
    {"label": "C", "body": "To suggest that the speaker prefers nighttime to daytime"},
    {"label": "D", "body": "To compare a present event to an episode from the past"}]'::jsonb,
  'B', 'Why B is correct: The poem describes bright dew and blossoms, leaves "gently stirred" by "soft breathing" wind, and a nightingale singing in an "almond-scented vale" under the moon. The only shadows are the grasshoppers'' silence and the coming of day. Its purpose is to convey the largely peaceful mood of the scene.

Why the others are wrong
A: The poem says nothing about where the speaker''s creativity comes from.
C: The speaker urges the nightingale to sing before day silences it, but does not say that night is preferable to day.
D: The scene is not compared with any past episode.',
  'published', 'text_structure_and_purpose');

-- Q99 · Burney cecilia
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q99', 'craft_and_structure',
  'The following text is from Frances Burney''s 1782 novel Cecilia: Memoirs of an Heiress.

Very few families visited at the castle, and fewer still had their visits returned. The arrogance of Mr. Delvile had offended all the neighbouring gentry, who could easily be better entertained than by receiving instructions of their own inferiority, which however readily they might allow, was by no means so pleasant a subject as to recompense them for hearing no other. And if Mr. Delvile was shunned through hatred, his lady no less was avoided through fear; high-spirited and fastidious, she was easily wearied and disgusted.',
  'And if Mr. Delvile was shunned through hatred, his lady no less was avoided through fear',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 40s to 1:36.',
  '[
    {"label": "A", "body": "To convey the distasteful qualities of a particular setting"},
    {"label": "B", "body": "To introduce a character who is comparable to Mr. Delvile"},
    {"label": "C", "body": "To suggest the origins of Mr. Delvile''s disdainful mentality"},
    {"label": "D", "body": "To contrast Mr. Delvile with those who find his personality repulsive"}]'::jsonb,
  'B', 'Why B is correct: The text first explains that Mr. Delvile''s arrogance drove the neighbours away. The underlined portion introduces his wife, who was "no less" avoided, though "through fear" rather than hatred, because she was "high-spirited and fastidious." She is presented as comparable to her husband.

Why the others are wrong
A: The underlined portion is about a person, not the castle or any setting.
C: The underlined portion does not explain where Mr. Delvile''s arrogance came from.
D: The underlined portion compares Mr. Delvile with his wife, not with the neighbours who dislike him.',
  'published', 'text_structure_and_purpose');

-- Q100 · Shakespeare midsummer
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q100', 'craft_and_structure',
  'This text is adapted from William Shakespeare''s circa 1595 comedy A Midsummer Night''s Dream. Theseus is the ruler of Athens; Philostrate, an official in the Athenian government, has just informed Theseus that some local men want to perform a play.

THESEUS: What are they that do play it?

PHILOSTRATE: Hard-handed men that work in Athens here,
Which never labour''d in their minds till now;
And now have toil''d their unbreathed memories
With this same play against your nuptial.

THESEUS: And we will hear it.

PHILOSTRATE: No, my noble lord,
It is not for you: I have heard it over,
And it is nothing, nothing in the world;
Unless you can find sport in their intents,
Extremely stretch''d and conn''d with cruel pain
To do you service.

THESEUS: I will hear that play;
For never anything can be amiss
When simpleness and duty tender it.',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 58s on average; the middle half of correct answers take 34s to 1:27.',
  '[
    {"label": "A", "body": "To contrast Theseus''s cynical approach with Philostrate''s more optimistic view"},
    {"label": "B", "body": "To delineate a few similarities between Theseus and Philostrate"},
    {"label": "C", "body": "To illustrate Theseus''s ultimate disregard for Philostrate''s objections"},
    {"label": "D", "body": "To provide several reasons for Theseus''s disinclination to see the play performed"}]'::jsonb,
  'C', 'Why C is correct: Philostrate tries to talk Theseus out of seeing the play: the actors are untrained laborers, the play is "nothing, nothing in the world," and it is "not for you." Theseus answers, "I will hear that play," because nothing offered out of "simpleness and duty" can be wrong. The scene shows Theseus overriding Philostrate''s objections.

Why the others are wrong
A: Theseus is generous rather than cynical, and it is Philostrate who is negative about the play.
B: The two disagree; the scene highlights their difference, not their similarities.
D: Theseus wants to see the play; it is Philostrate who gives reasons against it.',
  'published', 'text_structure_and_purpose');

-- Q101 · Cullen dialogue
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q101', 'craft_and_structure',
  'The following text is from Countee Cullen''s 1925 poem "Dialogue." Here, Cullen depicts a discussion in which the Soul and the Body serve as characters.

SOUL: There is no stronger thing than song;
In sun and rain and leafy trees
It wafts the timid soul along
On crested waves of melodies.

BODY: But leaves the body bare to feed
Its hunger with its very need.

SOUL: Although the frenzied belly writhes,
Yet render up in song your tithes;
Song is the weakling''s oaken rod.',
  'There is no stronger thing than song;',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 59% of its users answer it correctly, in 58s on average; the middle half of correct answers take 34s to 1:31.',
  '[
    {"label": "A", "body": "It asserts a preference that the Body does not share with the Soul."},
    {"label": "B", "body": "It demonstrates the Soul''s obliviousness to the Body''s biases."},
    {"label": "C", "body": "It summarizes an argument that the Soul later rejects."},
    {"label": "D", "body": "It hints at why the Body ultimately finds the Soul''s position compelling."}]'::jsonb,
  'A', 'Why A is correct: The Soul opens with "There is no stronger thing than song," praising how song carries the soul along. The Body answers that song "leaves the body bare" to its hunger. The underlined line states a preference that the Body does not share.

Why the others are wrong
B: The Soul answers the Body''s objection directly, so it is not unaware of the Body''s view.
C: The Soul does not give up its position; it repeats the value of song at the end.
D: The Body is not persuaded in this text; it objects to the Soul''s claim.',
  'published', 'text_structure_and_purpose');

-- Q102 · Globetrotters woodard
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q102', 'craft_and_structure',
  'Players on the Harlem Globetrotters, a famous "exhibition" basketball team, do not in fact play competitive games: rather, Globetrotter games are elaborately choreographed displays of basketball tricks that pit the Globetrotters against the Washington Generals. In a typical game, the Globetrotters, in a flurry of stunts that range from humorous to awe-inspiring, emerge victorious. Potential Globetrotters are by no means basketball amateurs, and prominent members of this entertainment-based squad have later flourished in competitive basketball. Lynette Woodard is but one example. An Olympic gold medalist in basketball, she was named the first female Globetrotter in 1985 and later played in the WNBA for two seasons.',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 54s on average; the middle half of correct answers take 32s to 1:22.',
  '[
    {"label": "A", "body": "The text mentions notable figures in the history of the Globetrotters, then argues that these figures followed different paths to success."},
    {"label": "B", "body": "The text clarifies a few points about the Harlem Globetrotters, then focuses on the career of one noteworthy athlete."},
    {"label": "C", "body": "The text describes a typical Harlem Globetrotters game, then explains why some spectators may find a game of this sort unsatisfying."},
    {"label": "D", "body": "The text pinpoints the earliest Globetrotters events, then contrasts Globetrotters games with other forms of basketball."}]'::jsonb,
  'B', 'Why B is correct: The text first clears up points about the Globetrotters: their games are choreographed shows, not competition, and their players are skilled athletes, some of whom later succeed in competitive basketball. It then focuses on one example, Lynette Woodard: Olympic gold medalist, first female Globetrotter and later a WNBA player.

Why the others are wrong
A: Only one figure, Woodard, is discussed, so there is no comparison of different paths.
C: The text describes a typical game but does not say spectators find it unsatisfying.
D: The text does not describe the earliest Globetrotters events.',
  'published', 'text_structure_and_purpose');

-- Q103 · Metallophiles
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q103', 'craft_and_structure',
  'Metallophiles, or bacteria that potentially thrive in environments with high metal concentrations, represent one means of eliminating contamination from soil and groundwater. In recent research (published 2009), Ludo Diels, Sandra Van Roy, and team examined how one metallophile, Cupriavidus metallidurans CH34, could operate in aquatic settings abounding in iron particles. Heavy concentrations of iron did not appear detrimental to the growth of C. metallidurans, and the team further observed that the bacterium secreted compounds known as siderophores to isolate iron contamination from the surrounding water.',
  'Metallophiles, or bacteria that potentially thrive in environments with high metal concentrations, represent one means of eliminating contamination from soil and groundwater.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 52% of its users answer it correctly, in 52s on average; the middle half of correct answers take 31s to 1:24.',
  '[
    {"label": "A", "body": "It defines the attributes of metallophiles so as to suggest the unprecedented nature of the investigation completed by Diels, Van Roy, and team."},
    {"label": "B", "body": "It provides an explanation of the traits of metallophiles that anticipates one of the findings of the team''s research."},
    {"label": "C", "body": "It suggests a difference between C. metallidurans and better-known metallophiles."},
    {"label": "D", "body": "It presents the hypothesis that guided the project by Diels, Van Roy, and team."}]'::jsonb,
  'B', 'Why B is correct: The underlined sentence explains that metallophiles can thrive amid high metal concentrations and might help clean up contaminated soil and water. The team''s findings match both points: heavy iron did not harm C. metallidurans''s growth, and the bacterium secreted siderophores that isolated the iron. The sentence describes traits that anticipate the findings.

Why the others are wrong
A: The sentence describes metallophiles in general and does not suggest the research was unprecedented.
C: No other metallophiles are compared with C. metallidurans.
D: The sentence gives general background about metallophiles; the text does not present it as the team''s hypothesis.',
  'published', 'text_structure_and_purpose');

-- Q104 · Lewis the job
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q104', 'craft_and_structure',
  'The following text is from Sinclair Lewis''s 1917 novel The Job.

Una, the initiate New Yorker, continued her study of city ways and city currents during her lunch-hours. She went down to Broad Street to see the curb market; marveled at the men with telephones in little coops behind opened windows; stared at the great newspaper offices on Park Row, the old City Hall, the mingling on lower Broadway of sky-challenging buildings with the history of pre-Revolutionary days.',
  'She went down to Broad Street to see the curb market',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 58s on average; the middle half of correct answers take 36s to 1:31.',
  '[
    {"label": "A", "body": "It situates a character in a scene that interests her mainly from a historical perspective."},
    {"label": "B", "body": "It indicates the emotional distance between a character and the people around her."},
    {"label": "C", "body": "It defines a character and her surroundings in anticipation of the descriptions that follow."},
    {"label": "D", "body": "It emphasizes the sociable yet thoughtful personality of a single character."}]'::jsonb,
  'C', 'Why C is correct: The underlined portion places Una at a particular spot, Broad Street and its curb market, during her exploration of the city. The rest of the sentence lists what she sees there and nearby: men with telephones, newspaper offices, City Hall and lower Broadway. It sets the character in her surroundings before the details that follow.

Why the others are wrong
A: Una is interested in "city ways and city currents" in general. History is only one element, mentioned at the end.
B: Una marvels and stares at the city; nothing shows emotional distance from the people around her.
D: Una explores alone, so the text shows curiosity rather than sociability.',
  'published', 'text_structure_and_purpose');

-- Q105 · Tudor ice trade
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q105', 'craft_and_structure',
  'The first American companies to ship massive quantities of ice faced an unusual obstacle. It wasn''t a matter of technology or transportation: after all, ice manufacturers Frederic and William Tudor successfully shipped 80 tons of ice from New England to the Caribbean island of Martinique—in 1806, no less! Instead, the core challenge was convincing consumers that they wanted or needed ice. Only from the 1820s onwards—once households became accustomed to refrigerated foods and restaurant-goers began to crave iced beverages—did the ice industry truly begin to prosper, lifting the fortunes of the Tudors and other enterprising ice suppliers.',
  null,
  'Which choice best describes the overall structure of the text?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 55s on average; the middle half of correct answers take 36s to 1:25.',
  '[
    {"label": "A", "body": "The text profiles two notable figures, then describes an event that placed these two figures at odds."},
    {"label": "B", "body": "The text outlines a process, then surveys opinions that led to the refinement of that same process."},
    {"label": "C", "body": "The text describes a dilemma, then indicates that this difficulty was resolved over time."},
    {"label": "D", "body": "The text praises an innovation, then concedes that the innovation has yet to be put to practical use."}]'::jsonb,
  'C', 'Why C is correct: The text describes an unusual problem for early ice shippers: the technology worked, but consumers had to be convinced they wanted ice. It then explains that from the 1820s, as households and restaurant-goers grew used to cold food and iced drinks, the industry prospered. A difficulty first, then how it was overcome over time.

Why the others are wrong
A: The Tudors are not set against each other; they are named together as successful shippers.
B: The text does not describe a process being refined in response to opinions.
D: The industry did come into use and prospered from the 1820s onwards.',
  'published', 'text_structure_and_purpose');

-- Q106 · Nepal dharahara
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q106', 'craft_and_structure',
  'Nepal''s masterpieces of historic architecture are, unfortunately, particularly vulnerable to earthquakes. When a deadly earthquake struck the Kathmandu Valley in 2015, complexes that attest to the country''s Hindu, Buddhist, and Islamic religious traditions sustained considerable damage. The pristine white Dharahara Tower, a nearly 200-year-old edifice that resembles a Muslim minaret, was almost entirely leveled, yet Nepal''s government undertook the construction of a replacement. Similar efforts were made to reconstruct the Hindu and Buddhist sites that had been impacted—among them a fifth-century C.E. Buddhist temple complex at Swayambhunath, though here the damage was significantly less severe.',
  'The pristine white Dharahara Tower, a nearly 200-year-old edifice that resembles a Muslim minaret, was almost entirely leveled',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 1:22.',
  '[
    {"label": "A", "body": "It sets forth statistical evidence that could be useful in repairing Nepal''s architecture."},
    {"label": "B", "body": "It develops the passage''s critical stance on Nepal''s architecture with precise examples."},
    {"label": "C", "body": "It leads into the subsequent sentences by introducing a point of contention that is later resolved."},
    {"label": "D", "body": "It builds upon the previous sentence by noting a specific instance of vulnerability."}]'::jsonb,
  'D', 'Why D is correct: The sentence before says that Nepal''s religious complexes "sustained considerable damage" in the 2015 earthquake, after the opening claim that its historic architecture is vulnerable. The underlined portion gives a specific case: the Dharahara Tower "was almost entirely leveled." It builds on that point with one example.

Why the others are wrong
A: The sentence gives a description and an age, not statistics for repairs.
B: The text calls the buildings "masterpieces"; it is not critical of Nepal''s architecture.
C: The tower''s destruction is not a point of disagreement, and nothing is resolved.',
  'published', 'text_structure_and_purpose');

-- Q107 · Gissing new grub street
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q107', 'craft_and_structure',
  'The following text is from George Gissing''s 1891 novel New Grub Street.

It would be difficult to mention any department of literary endeavour in which Yule did not, at one time or another, try his fortune. Turn to his name in the Museum Catalogue; the list of works appended to it will amuse you. In his thirtieth year he published a novel; it failed completely, and the same result awaited a similar experiment five years later. He wrote a drama of modern life, and for some years strove to get it acted, but in vain.',
  'In his thirtieth year he published a novel; it failed completely, and the same result awaited a similar experiment five years later.',
  'Which choice best describes the function of the underlined sentence in the text as a whole?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 49s on average; the middle half of correct answers take 29s to 1:16.',
  '[
    {"label": "A", "body": "To specify some of the outcomes of the efforts mentioned earlier"},
    {"label": "B", "body": "To allude to a misconception that is further explained in the next sentence"},
    {"label": "C", "body": "To note an exception to the mostly disparaging characterization of Yule"},
    {"label": "D", "body": "To establish Yule as a figure of integrity in at least one of his pursuits"}]'::jsonb,
  'A', 'Why A is correct: The text says Yule tried "any department of literary endeavour." The underlined sentence gives results of those attempts: his first novel "failed completely," and so did another five years later. It specifies some outcomes of the efforts mentioned earlier.

Why the others are wrong
B: No misconception is mentioned, and the next sentence describes another failure.
C: The sentence reports failures, so it is not an exception to an unflattering picture.
D: The text says nothing about Yule''s integrity; it lists his attempts and their failure.',
  'published', 'text_structure_and_purpose');

-- Q108 · Levy romance of a shop
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q108', 'craft_and_structure',
  'The following text is from Amy Levy''s 1888 novel The Romance of a Shop, which describes the activities and aspirations of the women of the Lorimer family.

A few days afterwards the Lorimers found themselves the holders of a lease, terminable at one, three, or seven years, for a studio and upper part of the house, known as 20B, Upper Baker Street.

Then followed a period of absorbing and unremitting toil. All through the sweet June month the girls laboured at setting things in order in the new home. Expense being a matter of vital consequence, they endeavoured to do everything, within the limits of possibility, themselves. Workmen were of course needed for repairing the studio and fitting the kitchen fire-place, but their services were dispensed with in almost every other case.',
  null,
  'Which choice best describes the main purpose of the text?',
  'hard', 'OnePrep rates this hard: 40% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 47s to 1:50.',
  '[
    {"label": "A", "body": "To juxtapose characters who greet the same tasks with radically different outlooks"},
    {"label": "B", "body": "To foreshadow the difficulties that a few characters will face during a period of rapid change"},
    {"label": "C", "body": "To examine the ideals and the realities contemplated by a group of characters"},
    {"label": "D", "body": "To illustrate the lively and purposeful activity characteristic of a single setting"}]'::jsonb,
  'D', 'Why D is correct: After taking a lease on 20B Upper Baker Street, the Lorimer sisters begin "a period of absorbing and unremitting toil," setting the new home in order through June and doing almost everything themselves to save money. The text shows busy, purposeful activity in one place.

Why the others are wrong
A: The sisters work together, and no difference in attitude is shown.
B: The text describes their present work and does not hint at difficulties to come.
C: The text describes practical tasks and does not discuss the sisters'' ideals.',
  'published', 'text_structure_and_purpose');

-- Q109 · Hugo notre dame
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q109', 'craft_and_structure',
  'This text is adapted from Victor Hugo''s 1831 novel Notre Dame de Paris, translated by Isabel F. Hapgood. Quasimodo is a twenty-year-old man who works as a bellringer in Paris''s Notre Dame cathedral.

The cathedral was not only society for [Quasimodo], but the universe, and all nature beside. He dreamed of no other hedgerows than the painted windows, always in flower; no other shade than that of the foliage of stone which spread out, loaded with birds, in the tufts of the Saxon capitals; of no other mountains than the colossal towers of the church; of no other ocean than Paris, roaring at their bases.',
  'The cathedral was not only society for [Quasimodo], but the universe, and all nature beside.',
  'Which choice best describes the function of the underlined portion?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 39s to 1:33.',
  '[
    {"label": "A", "body": "It demonstrates the extent of Quasimodo''s isolation while suggesting Quasimodo''s eagerness to extend his realm of experience beyond the cathedral."},
    {"label": "B", "body": "It juxtaposes Quasimodo''s heightened awareness of his immediate surroundings in the cathedral with his indifference to most forms of social and personal interaction."},
    {"label": "C", "body": "It underscores the centrality of the cathedral in Quasimodo''s view of the world while anticipating the later descriptions of Quasimodo''s immediate surroundings."},
    {"label": "D", "body": "It presents the cathedral in figurative and imaginative terms in order to imply that Quasimodo himself is largely unaware of the splendor and majesty of the cathedral itself."}]'::jsonb,
  'C', 'Why C is correct: The underlined sentence says the cathedral was "not only society" for Quasimodo "but the universe, and all nature beside." The next sentence develops this with details of his surroundings: painted windows as hedgerows, stone foliage as shade, towers as mountains, Paris as an ocean. It stresses the cathedral''s central place in his world and leads into those descriptions.

Why the others are wrong
A: Quasimodo dreams of "no other" world than the cathedral; nothing suggests he wants to go beyond it.
B: The text says the cathedral was his "society," not that he is indifferent to people.
D: Quasimodo sees the cathedral as everything beautiful in nature, so he is not unaware of its splendor.',
  'published', 'text_structure_and_purpose');

-- Q110 · Leroux phantom of the opera
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q110', 'craft_and_structure',
  'This text is adapted from Gaston Leroux''s 1910 novel The Phantom of the Opera. These words are spoken by Madame Giry, who believes that a ghost is haunting a Paris opera house.

He has a man''s voice, oh, such a lovely man''s voice! This is what happens: when he comes to the opera, it''s usually in the middle of the first act. He gives three little taps on the door of Box Five. The first time I heard those three taps, when I knew there was no one in the box, you can think how puzzled I was! I opened the door, listened, looked; nobody! And then I heard a voice say, "Madame Jules"—my poor husband''s name was Jules—"a footstool, please." . . . But the voice went on, "Don''t be frightened, Madame Jules. I''m the Opera ghost!" And the voice was so soft and kind that I hardly felt frightened.',
  'And the voice was so soft and kind that I hardly felt frightened.',
  'Which choice best states the function of the underlined portion in the text as a whole?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 47s to 1:51.',
  '[
    {"label": "A", "body": "It reinforces a positive impression articulated earlier in the text."},
    {"label": "B", "body": "It resolves an uncertainty about the cause of Madame Giry''s apprehension."},
    {"label": "C", "body": "It evokes a moment that Madame Giry struggles to comprehend."},
    {"label": "D", "body": "It contributes new details to the description of a setting that occurs earlier in the text."}]'::jsonb,
  'A', 'Why A is correct: Madame Giry has already praised the ghost''s voice: "oh, such a lovely man''s voice!" After the ghost tells her not to be frightened, the underlined sentence adds that the voice "was so soft and kind that I hardly felt frightened." It reinforces the positive impression she gave earlier.

Why the others are wrong
B: Who was in the box is answered just before ("I''m the Opera ghost!"). The underlined sentence describes how she felt, not the cause of her fear.
C: She describes the moment clearly and calmly; nothing shows her struggling to understand it.
D: The sentence is about the ghost''s voice, not about the opera house or Box Five.',
  'published', 'text_structure_and_purpose');

-- Q111 · Waller smith preparation
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q111', 'craft_and_structure',
  'This text is adapted from Effie Waller Smith''s 1909 poem "Preparation."

"I have no time for those things now," we say;
"But in the future just a little way,
No longer by this ceaseless toil oppressed,
I shall have leisure then for thought and rest.
When I the debts upon my land have paid,
Or on foundations firm my business laid,
I shall take time for discourse long and sweet
With those beloved who round my hearthstone meet."',
  null,
  'Which choice best states the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 53s on average; the middle half of correct answers take 33s to 1:22.',
  '[
    {"label": "A", "body": "To argue that most people are eager to embrace change"},
    {"label": "B", "body": "To demonstrate how people think when anticipating the future"},
    {"label": "C", "body": "To represent an unusual set of circumstances using familiar comparisons"},
    {"label": "D", "body": "To describe one scene that proves the value of hard work"}]'::jsonb,
  'B', 'Why B is correct: The poem quotes what "we say": we have no time now, but "in the future just a little way," once debts are paid and business is secure, we will have leisure for thought, rest and loved ones. Its purpose is to show how people think about the future, always putting off what matters.

Why the others are wrong
A: The speakers in the poem put things off; nothing shows them eager to embrace change.
C: The circumstances (work, debts, business) are ordinary, and the poem does not use comparisons to describe them.
D: The poem describes no single scene, and the toil is called "ceaseless" and oppressive rather than valuable.',
  'published', 'text_structure_and_purpose');

-- Q112 · Juarez reforms
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q112', 'craft_and_structure',
  'Following its defeat in the Mexican-American War (1846–1848), Mexico underwent major reforms under the leadership of the charismatic politician Benito Juárez. Much of Juárez''s agenda revolved around economic and governmental changes that, rather than entrenching the differences between Mexico and the victorious US, made the two countries more comparable. Juárez curtailed the authority of Mexico''s clergy and hereditary aristocracy, groups without clear US counterparts. To replace these forms of power, he sought to foster a robust middle class and a constitutional central government.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 53s on average; the middle half of correct answers take 30s to 1:24.',
  '[
    {"label": "A", "body": "It mentions an event that preceded Juárez''s reforms, then outlines Juárez''s major objectives."},
    {"label": "B", "body": "It surveys the political and economic goals that Juárez set, then indicates the extent to which these goals faced resistance."},
    {"label": "C", "body": "It establishes Juárez''s reasons for pursuing reform, then illustrates how Juárez''s views changed over time."},
    {"label": "D", "body": "It describes several of Juárez''s reforms, then indicates which ones were most divisive."}]'::jsonb,
  'A', 'Why A is correct: The text opens with Mexico''s defeat in the Mexican-American War, the event before Juárez''s reforms. It then outlines what Juárez aimed to do: make Mexico more comparable to the US, curb the power of the clergy and hereditary aristocracy, and build a strong middle class and constitutional government.

Why the others are wrong
B: The text does not mention any resistance to the reforms.
C: The text does not describe Juárez''s views changing over time.
D: The text does not say which reforms were most divisive.',
  'published', 'text_structure_and_purpose');

-- Q113 · Howells silas lapham
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q113', 'craft_and_structure',
  'The following text is from William Dean Howells''s 1885 novel The Rise of Silas Lapham. Bartley, a reporter, is conducting an interview with Silas Lapham, a businessman who is widely known for his paint products.

It was very cool and pleasant in that dim wareroom, with the rafters showing overhead in a cloudy perspective, and darkening away into the perpetual twilight at the rear of the building; and Bartley had found an agreeable seat on the head of a half-barrel of the paint, which he was reluctant to leave. But he rose and followed the vigorous lead of Lapham back to the office, where the sun of a long summer afternoon was just beginning to glare in at the window. On shelves opposite Lapham''s desk were tin cans of various sizes, arranged in tapering cylinders, and showing, in a pattern diminishing toward the top, the same label borne by the casks and barrels in the wareroom.',
  'But he rose and followed the vigorous lead of Lapham back to the office',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 68% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 41s to 1:44.',
  '[
    {"label": "A", "body": "To lead into the subsequent sentence by confirming that Bartley is keenly aware of small details of shape and color"},
    {"label": "B", "body": "To differentiate Lapham and Bartley by pinpointing their reactions to an appealing landscape"},
    {"label": "C", "body": "To build on the previous sentence by implying that Bartley feels at least temporarily submissive to Lapham"},
    {"label": "D", "body": "To intensify the tone of the narration by gesturing towards a future conflict between Lapham and Bartley"}]'::jsonb,
  'C', 'Why C is correct: The sentence before shows Bartley comfortable in the cool wareroom and "reluctant to leave" his seat. The underlined portion begins "But he rose and followed the vigorous lead of Lapham," so he gives up his comfort to follow the energetic Lapham. It builds on the previous sentence by suggesting that Bartley yields to Lapham, at least for now.

Why the others are wrong
A: The details of shape and color come in the next sentence''s description of the cans. The underlined portion is about Bartley following Lapham.
B: The setting is an indoor wareroom, not a landscape, and the text does not describe Lapham''s reaction to it.
D: Nothing points to a future conflict; the tone stays calm.',
  'published', 'text_structure_and_purpose');

-- Q114 · James turn of the screw
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q114', 'craft_and_structure',
  'The following text is from Henry James''s 1898 short novel The Turn of the Screw. In this excerpt, the narrator—a governess responsible for the upbringing of two young children—describes her pupils Miles and Flora.

In my room, with Flora at peace beside me, I sat for a long time before a blank sheet of paper and listened to the lash of the rain and the batter of the gusts. Finally I went out, taking a candle; I crossed the passage and listened a minute at Miles''s door. What, under my endless obsession, I had been impelled to listen for was some betrayal of his not being at rest, and I presently caught one, but not in the form I had expected. His voice tinkled out. "I say, you there—come in." It was a gaiety in the gloom!',
  'I presently caught one, but not in the form I had expected.',
  'Which choice best describes the function of the underlined portion in the text as a whole?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 48s to 1:50.',
  '[
    {"label": "A", "body": "It returns to a parallel between the narrator''s emotions and the weather that the narrator has recently observed."},
    {"label": "B", "body": "It resolves a point of ambivalence introduced by the narrator in the previous sentence."},
    {"label": "C", "body": "It alludes to a moment that the narrator portrays more specifically in the subsequent sentence."},
    {"label": "D", "body": "It conveys the narrator''s growing awareness that her protective feelings may ultimately be a source of harm."}]'::jsonb,
  'C', 'Why C is correct: The narrator says she was listening at Miles''s door for a sign that he was not at rest. The underlined portion says she "caught one, but not in the form I had expected," without saying what it was. The next sentence shows it: "His voice tinkled out. ''I say, you there—come in.''" It points to a moment that the following sentence describes.

Why the others are wrong
A: The underlined portion does not mention the weather or compare it with her feelings.
B: The previous sentence describes her going to the door and listening; it does not introduce ambivalence for the portion to resolve.
D: Nothing in the portion suggests that she fears her protectiveness could cause harm.',
  'published', 'text_structure_and_purpose');

-- Q115 · Du bois darkwater
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q115', 'craft_and_structure',
  'This text is adapted from W.E.B. Du Bois''s 1920 autobiographical book Darkwater: Voices from Within the Veil. Here, Du Bois describes some of the employment that he obtained after graduating from college.

For fifteen years I was a teacher of youth. They were years out of the fullness and bloom of my younger manhood. They were years mingled of half breathless work, of anxious self-questionings, of planning and replanning, of disillusion, of mounting wonder.

The teacher''s life is a double one. He stands in a certain fear. He tends to be stilted, almost dishonest, veiling himself before those awful eyes.',
  null,
  'Which choice best describes the structure of the text as a whole?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 45s on average; the middle half of correct answers take 28s to 1:14.',
  '[
    {"label": "A", "body": "The author introduces an element of his background, then generalizes about the role of teachers."},
    {"label": "B", "body": "The author criticizes a set of professional expectations, then implies that it is possible to transcend those expectations."},
    {"label": "C", "body": "The author describes his activities as a teacher, then maintains that his view of teaching is anomalous."},
    {"label": "D", "body": "The author recalls an incident from his past, then relates that incident to a series of broader ideas about the proper purpose of education."}]'::jsonb,
  'A', 'Why A is correct: Du Bois first introduces part of his background: fifteen years as "a teacher of youth" and what those years were like. The second paragraph generalizes: "The teacher''s life is a double one," and teachers stand "in a certain fear," veiling themselves before their students.

Why the others are wrong
B: Du Bois describes the teacher''s position but does not suggest it can be overcome.
C: He presents his view as true of teachers in general, not as unusual.
D: He recalls fifteen years, not a single incident, and does not discuss the proper purpose of education.',
  'published', 'text_structure_and_purpose');

-- Q116 · Stein good anna
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q116', 'craft_and_structure',
  'The following text is from "The Good Anna," one of the stories in Gertrude Stein''s 1909 book Three Lives.

Anna managed the whole little house for Miss Mathilda. It was a funny little house, one of a whole row of all the same kind that made a close pile like a row of dominoes that a child knocks over, for they were built along a street which at this point came down a steep hill. They were funny little houses, two stories high, with red brick fronts and long white steps.

This one little house was always very full with Miss Mathilda, an under servant, stray dogs and cats and Anna''s voice that scolded, managed, grumbled all day long.',
  null,
  'Which choice best describes the main purpose of the text?',
  'easy', 'OnePrep rates this easy: 80% of its users answer it correctly, in 42s on average; the middle half of correct answers take 27s to 1:04.',
  '[
    {"label": "A", "body": "To illustrate a few misconceptions about a setting and its inhabitants"},
    {"label": "B", "body": "To demonstrate that two characters are fundamentally similar"},
    {"label": "C", "body": "To reveal the positive aspects of a character''s ideas"},
    {"label": "D", "body": "To depict a location and explain a character''s role in this context"}]'::jsonb,
  'D', 'Why D is correct: The text first describes the setting: a row of "funny little houses" like dominoes on a steep street, with red brick fronts and white steps. It then explains Anna''s place in the house: she "managed the whole little house," and her voice "scolded, managed, grumbled all day long." It depicts a place and a character''s role in it.

Why the others are wrong
A: The text does not correct any misconceptions.
B: Anna and Miss Mathilda are not compared, so no similarity is shown.
C: The text shows Anna managing and scolding; it does not present her ideas.',
  'published', 'text_structure_and_purpose');

-- Q117 · Superfine dandyism
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q117', 'craft_and_structure',
  'As a concept, "dandyism" is largely traceable to nineteenth-century trendsetter Beau Brummell, a man whose ideas about finely tailored, expressive clothing have guided fashion in the centuries since, though with important modifications. Evidence here was offered by the 2025 fashion exhibition Superfine: Tailoring Black Style. Nearly 230 items attested to the manner in which twentieth-century and contemporary Black designers had transformed the concept of dandyism—combining a love of sleek craftsmanship and distinctive accessories inherited from Brummell with an interest in workwear materials, unexpected bold patterns, and allusions to African and African American politics.',
  null,
  'Which choice best states the main purpose of the text as a whole?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 45s to 1:47.',
  '[
    {"label": "A", "body": "To illustrate the manner in which a fashion exhibition called Brummell''s reputation for \"dandyism\" into question"},
    {"label": "B", "body": "To describe some of the notable clothing items featured in Superfine: Tailoring Black Style"},
    {"label": "C", "body": "To discuss a particular exhibition in the context of \"dandyism\" as a broad idea"},
    {"label": "D", "body": "To argue that the connection between self-expression and \"dandyism\" originated in the work of twentieth-century Black designers"}]'::jsonb,
  'C', 'Why C is correct: The text traces "dandyism" to Beau Brummell, notes that his ideas have changed over time, and then discusses the Superfine exhibition as "evidence" of how Black designers transformed the concept. It places a particular exhibition in the context of dandyism as a broad idea.

Why the others are wrong
A: The exhibition shows designers building on what they "inherited from Brummell"; it does not question his reputation.
B: The text describes the general features of the designers'' work, not particular clothing items.
D: The text traces dandyism to Brummell in the nineteenth century. Twentieth-century designers transformed it; they did not originate it.',
  'published', 'text_structure_and_purpose');

-- Q118 · Shevchenko memories of an exile
perform seed_bank_item(
  'ENG-PRACTICE-TSP-Q118', 'craft_and_structure',
  'This text is adapted from Taras Shevchenko''s 1840 poem "Memories of an Exile," in a 1922 translation by A. J. Hunter. The Dnieper is a river that flows through Ukraine, Shevchenko''s country of origin.

Memories of mine,
Memories of home,

Sole wealth of mine,
Where''er I roam.
When sorrows lower
In evil hour
And griefs o''ertake me
You''ll not forsake me

From the land of my early loves
You will fly like grey-winged doves
From broad Dnieper''s shore
O''er the steppes to soar.',
  null,
  'Which choice best describes the main purpose of the text?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 46s on average; the middle half of correct answers take 30s to 1:10.',
  '[
    {"label": "A", "body": "To convey the value that the speaker places on his recollections"},
    {"label": "B", "body": "To illustrate the uncertain nature of some of the speaker''s memories"},
    {"label": "C", "body": "To suggest the speaker''s desire to forget a difficult past"},
    {"label": "D", "body": "To communicate the speaker''s confusion in the aftermath of a dramatic event"}]'::jsonb,
  'A', 'Why A is correct: The speaker calls his memories of home his "sole wealth," says they will "not forsake" him when sorrows come, and pictures them flying like doves from the Dnieper over the steppes. The poem conveys how much the speaker values his memories.

Why the others are wrong
B: The speaker trusts his memories completely; nothing suggests they are uncertain.
C: The speaker treasures his memories and does not want to forget them.
D: The poem shows comfort in memory, not confusion after any dramatic event.',
  'published', 'text_structure_and_purpose');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-TSP-Q%';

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
    'ENG-PRACTICE-TSP-Q01',
    'ENG-PRACTICE-TSP-Q02',
    'ENG-PRACTICE-TSP-Q03',
    'ENG-PRACTICE-TSP-Q04',
    'ENG-PRACTICE-TSP-Q05',
    'ENG-PRACTICE-TSP-Q06',
    'ENG-PRACTICE-TSP-Q07',
    'ENG-PRACTICE-TSP-Q08',
    'ENG-PRACTICE-TSP-Q09',
    'ENG-PRACTICE-TSP-Q10',
    'ENG-PRACTICE-TSP-Q12',
    'ENG-PRACTICE-TSP-Q13',
    'ENG-PRACTICE-TSP-Q14',
    'ENG-PRACTICE-TSP-Q15',
    'ENG-PRACTICE-TSP-Q16',
    'ENG-PRACTICE-TSP-Q17',
    'ENG-PRACTICE-TSP-Q18',
    'ENG-PRACTICE-TSP-Q19',
    'ENG-PRACTICE-TSP-Q20',
    'ENG-PRACTICE-TSP-Q22',
    'ENG-PRACTICE-TSP-Q23',
    'ENG-PRACTICE-TSP-Q24',
    'ENG-PRACTICE-TSP-Q25',
    'ENG-PRACTICE-TSP-Q26',
    'ENG-PRACTICE-TSP-Q27',
    'ENG-PRACTICE-TSP-Q28',
    'ENG-PRACTICE-TSP-Q29',
    'ENG-PRACTICE-TSP-Q30',
    'ENG-PRACTICE-TSP-Q32',
    'ENG-PRACTICE-TSP-Q33',
    'ENG-PRACTICE-TSP-Q34',
    'ENG-PRACTICE-TSP-Q35',
    'ENG-PRACTICE-TSP-Q36',
    'ENG-PRACTICE-TSP-Q37',
    'ENG-PRACTICE-TSP-Q38',
    'ENG-PRACTICE-TSP-Q39',
    'ENG-PRACTICE-TSP-Q40',
    'ENG-PRACTICE-TSP-Q41',
    'ENG-PRACTICE-TSP-Q42',
    'ENG-PRACTICE-TSP-Q43',
    'ENG-PRACTICE-TSP-Q44',
    'ENG-PRACTICE-TSP-Q45',
    'ENG-PRACTICE-TSP-Q46',
    'ENG-PRACTICE-TSP-Q47',
    'ENG-PRACTICE-TSP-Q48',
    'ENG-PRACTICE-TSP-Q49',
    'ENG-PRACTICE-TSP-Q50',
    'ENG-PRACTICE-TSP-Q51',
    'ENG-PRACTICE-TSP-Q52',
    'ENG-PRACTICE-TSP-Q53',
    'ENG-PRACTICE-TSP-Q54',
    'ENG-PRACTICE-TSP-Q55',
    'ENG-PRACTICE-TSP-Q56',
    'ENG-PRACTICE-TSP-Q57',
    'ENG-PRACTICE-TSP-Q58',
    'ENG-PRACTICE-TSP-Q59',
    'ENG-PRACTICE-TSP-Q60',
    'ENG-PRACTICE-TSP-Q61',
    'ENG-PRACTICE-TSP-Q62',
    'ENG-PRACTICE-TSP-Q63',
    'ENG-PRACTICE-TSP-Q64',
    'ENG-PRACTICE-TSP-Q65',
    'ENG-PRACTICE-TSP-Q66',
    'ENG-PRACTICE-TSP-Q67',
    'ENG-PRACTICE-TSP-Q68',
    'ENG-PRACTICE-TSP-Q69',
    'ENG-PRACTICE-TSP-Q70',
    'ENG-PRACTICE-TSP-Q71',
    'ENG-PRACTICE-TSP-Q72',
    'ENG-PRACTICE-TSP-Q73',
    'ENG-PRACTICE-TSP-Q74',
    'ENG-PRACTICE-TSP-Q75',
    'ENG-PRACTICE-TSP-Q76',
    'ENG-PRACTICE-TSP-Q77',
    'ENG-PRACTICE-TSP-Q78',
    'ENG-PRACTICE-TSP-Q79',
    'ENG-PRACTICE-TSP-Q80',
    'ENG-PRACTICE-TSP-Q81',
    'ENG-PRACTICE-TSP-Q82',
    'ENG-PRACTICE-TSP-Q83',
    'ENG-PRACTICE-TSP-Q84',
    'ENG-PRACTICE-TSP-Q85',
    'ENG-PRACTICE-TSP-Q86',
    'ENG-PRACTICE-TSP-Q87',
    'ENG-PRACTICE-TSP-Q88',
    'ENG-PRACTICE-TSP-Q89',
    'ENG-PRACTICE-TSP-Q90',
    'ENG-PRACTICE-TSP-Q91',
    'ENG-PRACTICE-TSP-Q92',
    'ENG-PRACTICE-TSP-Q93',
    'ENG-PRACTICE-TSP-Q94',
    'ENG-PRACTICE-TSP-Q95',
    'ENG-PRACTICE-TSP-Q96',
    'ENG-PRACTICE-TSP-Q97',
    'ENG-PRACTICE-TSP-Q98',
    'ENG-PRACTICE-TSP-Q99',
    'ENG-PRACTICE-TSP-Q100',
    'ENG-PRACTICE-TSP-Q101',
    'ENG-PRACTICE-TSP-Q102',
    'ENG-PRACTICE-TSP-Q103',
    'ENG-PRACTICE-TSP-Q104',
    'ENG-PRACTICE-TSP-Q105',
    'ENG-PRACTICE-TSP-Q106',
    'ENG-PRACTICE-TSP-Q107',
    'ENG-PRACTICE-TSP-Q108',
    'ENG-PRACTICE-TSP-Q109',
    'ENG-PRACTICE-TSP-Q110',
    'ENG-PRACTICE-TSP-Q111',
    'ENG-PRACTICE-TSP-Q112',
    'ENG-PRACTICE-TSP-Q113',
    'ENG-PRACTICE-TSP-Q114',
    'ENG-PRACTICE-TSP-Q115',
    'ENG-PRACTICE-TSP-Q116',
    'ENG-PRACTICE-TSP-Q117',
    'ENG-PRACTICE-TSP-Q118'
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

-- All 115 in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref like 'ENG-PRACTICE-TSP-Q%'
     and q.skill = 'text_structure_and_purpose'
     and q.status = 'published';
  if n <> 115 then
    raise exception 'Text Structure and Purpose practice questions: % of 115 in the English pool', n;
  end if;
end $check$;
