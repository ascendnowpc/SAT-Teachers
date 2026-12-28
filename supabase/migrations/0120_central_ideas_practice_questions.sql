-- ============================================================================
--  0120 — 118 Central Ideas and Details questions for the practice pool
--
--  The OnePrep Central Ideas and Details set, into the English practice pool —
--  33 easy, 45 medium, 40 hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → Information and Ideas → Central Ideas and Details, 121 questions,
--  sent in December 2026 and numbered as OnePrep numbers them.
--
--  WHAT IS LEFT OUT.
--    * Q11, Q21, Q31 have not been sent.
--
--  WHAT GOES WHERE (as in 0113).
--    * passage      the text, with a break after an introduction.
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
--    * Q6    "platyctenes"; the species come from finds published in 2018
--            and 2022;
--    * Q8, Q10, Q91 "heterogeneous", "wildly popular", "simply formatted";
--    * Q14   the title is Queer Little People;
--    * Q15   "Middle Ages", not "late Middle Ages";
--    * Q16   "moisture-based";
--    * Q17   59 species, not 52, and option A says "all of";
--    * Q20   "randomly selected";
--    * Q23   "newly installed"; a lunar month is a cycle of phases;
--    * Q25, Q84 quotation marks around the titles;
--    * Q26   1895, not 1913, and the poem's own "o'er";
--    * Q29   a railway line, not a station;
--    * Q36   collected in 1922, not 1924;
--    * Q41   Han van Meegeren, not Hans;
--    * Q43   Benh Zeitlin, not Behn;
--    * Q47   "has died", not "has recently died";
--    * Q53   the finds are molds for amulets, not coins, and option D says
--            "craft production";
--    * Q54   "In 1885" and "nearly every year";
--    * Q57   "In 1999", not "In the early 2000s";
--    * Q60   an 1860 novella, not an 1862 novel;
--    * Q61   Hercules Oetaeus is only traditionally attributed to Seneca;
--    * Q63   the audiences are those of London's theaters, not of
--            Shakespeare alone;
--    * Q67   Valancy, not Valency;
--    * Q69   a story collected in 1896, not an 1869 one;
--    * Q71   "The Western Emigrant", from an 1849 collection;
--    * Q72   "Too Much Night, Again" has a comma;
--    * Q76   "a less pronounced twist";
--    * Q78   Stan Lee was Marvel's longtime writer and editor, not its
--            founder;
--    * Q81   the 8th century, not the 6th;
--    * Q82   1949-1954, not 1949;
--    * Q83, Q98 stray and missing periods;
--    * Q84   the introduction no longer says that a telegram has just
--            arrived;
--    * Q87   Office in a Small City;
--    * Q88   a novella, not a novel;
--    * Q92   Christopher Kyba is a researcher, not Globe at Night's
--            founder;
--    * Q94   "stagnant economic growth"; the view of the causes is some
--            historians', not a settled fact;
--    * Q97   Campbell, not Cambell;
--    * Q99   the novel is Another Country;
--    * Q102  Jamie Hewlett is a comic artist, not a musician;
--    * Q103  the green and brown hypotheses are other biologists', not the
--            Barcelona institute's;
--    * Q108  two Italian universities, not three; "vertically climbing",
--            "time-lapse";
--    * Q111  "Paterson, New Jersey, and";
--    * Q112  "capybara" takes no capital;
--    * Q113  "nineteenth-century"; quotation marks around "Blackberrying";
--    * Q114  "in Buenos Aires in 1965"; the 2019 show was an exhibition,
--            not a retrospective.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q1 · Gladwell's "Friends fallacy"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q1', 'information_and_ideas',
  'In real life, the expression on a person''s face may not perfectly reveal that person''s emotional state; on scripted television, facial expressions and a character''s emotions are, quite often, remarkably compatible. This easy correlation between a television character''s demeanor and state of mind was termed the "Friends fallacy" by author Malcolm Gladwell. According to Gladwell, characters on the popular comedy Friends and comparable sitcoms are fully transparent in their displays of shock, disgust, anger, and joy. Even watched on mute, the show''s scenes are largely understandable.',
  null,
  'According to the text, how are the characters on Friends different from real people?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 58s on average; the middle half of correct answers take 38s to 1:26.',
  '[
    {"label": "A", "body": "Characters from Friends display more dramatic and unusual facial expressions than real people actually use."},
    {"label": "B", "body": "For characters from Friends, the connection between emotion and facial expression is more straightforward than it is for real people."},
    {"label": "C", "body": "Characters from Friends interact with one another much less often than people in real life do."},
    {"label": "D", "body": "In contrast to real people, characters from Friends can understand one another perfectly even without speaking."}]'::jsonb,
  'B', 'Why B is correct: The first sentence sets up the difference. A real person''s face "may not perfectly reveal" what that person feels, while on scripted television faces and emotions are "remarkably compatible." The characters on Friends are "fully transparent," so their expressions match their feelings more directly than real people''s do.

Why the others are wrong
A: The text says that the characters'' expressions match their emotions, not that the expressions are more dramatic or unusual than real ones.
C: How often the characters interact is never discussed.
D: It is viewers who can follow the show "on mute." The text does not say that the characters understand one another without speaking.',
  'published', 'central_ideas_and_details');

-- Q2 · Marvell's hill at Bilbrough
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q2', 'information_and_ideas',
  'This text is adapted from Andrew Marvell''s 1652 poem "Upon the Hill and Grove at Billbrough."

See how the arched earth does here
Rise in a perfect hemisphere!
The stiffest compass could not strike
A line more circular and like;
Nor softest pencil draw a brow
So equal as this hill does bow.
It seems as for a model laid,
And that the world by it was made.',
  null,
  'What is the main idea of the text?',
  'medium', 'OnePrep rates this medium: 71% of its users answer it correctly, in 52s on average; the middle half of correct answers take 34s to 1:18.',
  '[
    {"label": "A", "body": "The landscape calls to mind precise forms from art and design."},
    {"label": "B", "body": "The speaker has become disenchanted with traditional ways of depicting nature."},
    {"label": "C", "body": "Nature possesses a healing power that culture lacks."},
    {"label": "D", "body": "Depicting nature is a task that the speaker finds rewarding."}]'::jsonb,
  'A', 'Why A is correct: The speaker describes the hill through the tools and shapes of drawing: it is "a perfect hemisphere," rounder than a compass could make it and more even than a pencil could draw it, like "a model" for the world. The landscape reminds the speaker of exact, designed forms.

Why the others are wrong
B: The compass and pencil are mentioned to praise the hill''s shape. The speaker voices no disappointment with older ways of showing nature.
C: Nothing in the lines concerns healing, and culture is not described as lacking anything of the kind.
D: The speaker admires the hill but does not describe the experience of depicting it or say that the work is rewarding.',
  'published', 'central_ideas_and_details');

-- Q3 · Cynthia Rudin's simple models
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q3', 'information_and_ideas',
  'Cynthia Rudin, a professor of computer science at Duke University, specializes in crafting streamlined decision making models for fields ranging from law to medicine. Simplicity is a cornerstone of Rudin''s career, though Rudin herself would admit that arriving at such simplicity can require digging through layers of complexity. To devise a usable simplified model, Rudin can consider hundreds of factors, separating many apparently superfluous ones from the few that she deems essential.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 42% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 46s to 1:43.',
  '[
    {"label": "A", "body": "Rudin finds simplified models harder to devise than complex models."},
    {"label": "B", "body": "For Rudin, simplicity and usefulness correlate in decision making models."},
    {"label": "C", "body": "Rudin''s ideas about simplicity are reshaping fields such as law and medicine."},
    {"label": "D", "body": "Ironically, Rudin''s work depends on complex information."}]'::jsonb,
  'D', 'Why D is correct: The text turns on a contrast. Rudin''s models are simple, yet reaching that simplicity "can require digging through layers of complexity," such as sorting through "hundreds of factors" to find the few that matter. It is ironic that simple results should rest on complex information, which is what this choice says.

Why the others are wrong
A: The text says that simple models take a lot of work, but it never compares that work with the effort of building complex models.
B: The text refers to "a usable simplified model," but it does not claim that simpler models are more useful. This choice also leaves out the complexity that is central to the text.
C: Rudin makes models for these fields, but nothing is said about the fields being reshaped by them.',
  'published', 'central_ideas_and_details');

-- Q4 · Villon and Tabary
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q4', 'information_and_ideas',
  'This text is adapted from Robert Louis Stevenson''s 1877 short story "A Lodging for the Night," which is set in Paris in November of 1456.

Villon and Guy Tabary were huddled together over a scrap of parchment; Villon making a ballade which he was to call the Ballade of Roast Fish, and Tabary spluttering admiration at his shoulder. The poet was a rag of a man, dark, little, and lean, with hollow cheeks and thin black locks. He carried his four-and-twenty years with feverish animation. Greed had made folds about his eyes, evil smiles had puckered his mouth.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 59% of its users answer it correctly, in 1:23 on average; the middle half of correct answers take 56s to 2:01.',
  '[
    {"label": "A", "body": "Villon has won Tabary''s approval despite Villon''s own sinister qualities."},
    {"label": "B", "body": "Tabary and Villon''s friendship is challenged by Tabary''s higher moral standards."},
    {"label": "C", "body": "Villon is in the process of implicating Tabary in a devious scheme."},
    {"label": "D", "body": "Tabary is eager to compose poetry even though he is nervous about Villon''s reaction."}]'::jsonb,
  'A', 'Why A is correct: The text does two things. It shows Tabary "spluttering admiration" as Villon writes, and it describes Villon as marked by "greed" and "evil smiles." Put together, Villon has Tabary''s approval even though there is something sinister about him.

Why the others are wrong
B: Tabary''s morals are never mentioned, and the two men are huddled together without any sign of conflict.
C: Villon looks untrustworthy, but the only thing he is doing is writing a poem. No scheme is described.
D: Villon, not Tabary, is the one composing. Tabary looks on with admiration, not nervousness.',
  'published', 'central_ideas_and_details');

-- Q5 · A 20-electron ferrocene
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q5', 'information_and_ideas',
  'If recent findings from the Okinawa Institute of Science and Technology (OIST) hold true, one of the key principles of organometallic chemistry might have just been overturned. Metal atoms within complex organic molecules were formerly believed to stabilize when any one of these atoms held 18 valence electrons in its outermost orbital shell. Now, though, an OIST research team led by Satoshi Takebayashi has found that 20 electrons can reside in this outer shell; the researchers in fact developed a ferrocene molecule with this many valence electrons for its crucial iron atom by way of demonstration.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 50% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 50s to 1:49.',
  '[
    {"label": "A", "body": "Takebayashi and colleagues have developed the first organometallic compound that stabilizes with 18 valence electrons surrounding its metal atom."},
    {"label": "B", "body": "Controversies have resulted from a recent hypothesis set forward by OIST researchers."},
    {"label": "C", "body": "Valence electrons help to stabilize an organometallic compound when there are 18 to 20 of these electrons in the outer shell of one of the compound''s metal atoms."},
    {"label": "D", "body": "Research from Takebayashi''s team calls into question a tenet of organometallic chemistry."}]'::jsonb,
  'D', 'Why D is correct: The text opens by saying that "one of the key principles of organometallic chemistry might have just been overturned." The rest explains how: the principle concerned 18 valence electrons, and Takebayashi''s team made a molecule with 20. A "tenet" is a principle, so this choice covers the whole text.

Why the others are wrong
A: Eighteen electrons was the established number. The team''s molecule is notable because it has 20.
B: The findings may overturn a principle, but the text reports no controversy or dispute about them.
C: This turns two separate cases, the older 18-electron principle and the new 20-electron molecule, into a general rule about a range. It also leaves out the challenge to accepted chemistry, which is the point of the text.',
  'published', 'central_ideas_and_details');

-- Q6 · Platyctene diversity
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q6', 'information_and_ideas',
  'Platyctenes, marine invertebrates representing a subset of ctenophores or "comb jellyfish," are believed to achieve biodiversity in the deepest reaches of ocean trenches despite the absence of a large body of corroborating evidence. In fact, some of the research most instrumental in enhancing current understanding of platyctene varieties proceeds from samples gathered in 1928; these specimens were reassessed by Nicholas Bezio and Allen G. Collins. With the assistance of three-dimensional X-ray technologies, these scientists recently compared the 1928 samples with similar specimens gathered in 2018 and 2022 and determined that the newer finds, which were at first thought to resemble a single known deep sea species, come from at least two species of platyctenes—a finding suggestive of biodiversity among these organisms that could prove greater than anticipated.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 1:39 on average; the middle half of correct answers take 1:07 to 2:20.',
  '[
    {"label": "A", "body": "Research by Bezio and Collins indicates that a complete picture of platyctene species diversity can be achieved with minimal work to find new platyctene specimens."},
    {"label": "B", "body": "By using a method reliant on three-dimensional X-ray examination, Bezio and Collins have modified a thesis about platyctene species diversity that had been promoted by other contemporary researchers."},
    {"label": "C", "body": "Achieving a more precise understanding of platyctene biodiversity will rely on development of new technologies to examine existing samples."},
    {"label": "D", "body": "Despite its reliance on decades-old specimens, research by Bezio and Collins offers clarity about the species diversity of a group of platyctenes."}]'::jsonb,
  'D', 'Why D is correct: The research draws on samples "gathered in 1928," yet it is among the work "most instrumental in enhancing current understanding" of these animals. By comparing the old samples with newer ones, Bezio and Collins found at least two species where the finds had seemed to match just one. Decades-old specimens thus helped to clarify how diverse the group is.

Why the others are wrong
A: The text says that diversity "could prove greater than anticipated," which suggests that the picture is far from complete. It never says that little new collecting is needed.
B: The X-ray method is in the text, but no thesis promoted by other contemporary researchers is mentioned.
C: Bezio and Collins used technology that already exists. The text does not say that future progress depends on inventing more.',
  'published', 'central_ideas_and_details');

-- Q7 · Agnes and Elsie's journey
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q7', 'information_and_ideas',
  'This text is adapted from Harriet Beecher Stowe''s 1862 novel Agnes of Sorrento. Agnes and Elsie are on a journey through Italy.

Our travelers started in the dewy freshness of one of those gorgeous days which seem to cast an illuminating charm over everything. Even old Elsie''s stern features relaxed somewhat under the balmy influences of sun and sky, and Agnes''s young, pale face was lit up with a brighter color than for many a day before. Their pilgrimage through this beautiful country had few incidents. They walked in the earlier and latter parts of the day, reposing a few hours at noon near some fountain or shrine by the wayside.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 56s on average; the middle half of correct answers take 37s to 1:23.',
  '[
    {"label": "A", "body": "Elsie and Agnes enjoy a peaceful and pleasing journey."},
    {"label": "B", "body": "Agnes finds her travels appealing, but Elsie dislikes the same experiences."},
    {"label": "C", "body": "The friendship between Agnes and Elsie has become strained."},
    {"label": "D", "body": "Agnes and Elsie are relieved to finish their travels."}]'::jsonb,
  'A', 'Why A is correct: The day is "gorgeous," Elsie''s face relaxes, and Agnes''s brightens, so the journey is pleasing. It also has "few incidents" and includes quiet rests at noon, so it is peaceful.

Why the others are wrong
B: Elsie enjoys the trip too: "even" her stern features "relaxed somewhat" in the fine weather.
C: The text describes the two traveling calmly together and gives no sign of tension between them.
D: The text describes the start and course of the journey, not its end, and no one longs for it to be over.',
  'published', 'central_ideas_and_details');

-- Q8 · Complexity economics
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q8', 'information_and_ideas',
  'Whereas classical economics posits the long-term goal of systems of exchange and production as the emergence of a state of equilibrium, the emergent field of complexity economics construes stability of this sort as intrinsically elusive. Metaphorically, economic life can be understood as a heterogeneous "ecosystem"—a constantly evolving realm of activity, and thus one more resistant to an abiding mode of predictable patterns of activity—under the complexity economics perspective. Such activity is by no means unnatural: in fact, the same forces of innovation and efficiency that purportedly result in versions of classical equilibrium have been cited as explaining the central processes of complexity economics.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 1:53 on average; the middle half of correct answers take 1:09 to 2:46.',
  '[
    {"label": "A", "body": "Classical economics conceives of equilibrium as the natural outcome of beneficial initiatives, while complexity economics understands productive action as likely to lead to a state of unsettled dynamism."},
    {"label": "B", "body": "Classical economics entails a version of equilibrium that emerges from the convergence of varied economic activities, while complexity economics regards the same activities as happening in incompatible realms of influence."},
    {"label": "C", "body": "Classical economics occupies a position of relatively wide acceptance, while complexity economics has only recently begun to displace classical economics as a viable explanation for the persistence of stabilized modes of activity."},
    {"label": "D", "body": "Classical economics proceeds from a highly limited concept of economic agency, while complexity economics ascribes agency to almost all participants in economic life."}]'::jsonb,
  'A', 'Why A is correct: The text contrasts two views of where economic activity leads. In classical economics, "innovation and efficiency" bring about equilibrium. In complexity economics, the same forces drive "a constantly evolving realm of activity" in which stability is "elusive." This choice states both halves: beneficial initiatives leading to equilibrium, and productive action leading to "unsettled dynamism."

Why the others are wrong
B: Complexity economics is described as seeing one evolving "ecosystem," not separate realms that are incompatible with each other.
C: The text calls complexity economics "emergent" but does not discuss how widely either view is accepted. Complexity economics also doubts lasting stability, so it would not be explaining its persistence.
D: Neither view is described in terms of who has agency in the economy.',
  'published', 'central_ideas_and_details');

-- Q9 · Sharks in Roman culture
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q9', 'information_and_ideas',
  'Mosaics and other specimens of the visual arts surviving from the Roman Empire depict sharks, thus signaling that ancient Romans were aware of and intrigued by these sea dwellers. A 2018 article by Angelo R. Mojetta, Andrea Travaglini, Umberto Scacco, and others follows this aspect of Roman consciousness of the marine megafauna in considerable detail. Here, much emphasis is placed on depictions of catsharks found in mosaics from the Roman city of Pompeii. Yet in providing a detailed overview, the authors'' analysis also considers Roman spoken and written media (such as folktales) alluding to sharks.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 49% of its users answer it correctly, in 1:26 on average; the middle half of correct answers take 59s to 2:03.',
  '[
    {"label": "A", "body": "Visual art items and folktales from ancient Rome portray sharks in comparable ways, according to the findings of one study."},
    {"label": "B", "body": "The article by Mojetta, Travaglini, Scacco, and others meticulously examines Roman depictions of sharks across various media."},
    {"label": "C", "body": "Mosaics from the city of Pompeii constitute ancient Rome''s most famous depictions of sharks."},
    {"label": "D", "body": "Mojetta, Travaglini, Scacco, and others consulted an unprecedented number of sources in composing a study of how ancient Romans responded to sharks."}]'::jsonb,
  'B', 'Why B is correct: Most of the text describes the 2018 article, which treats its subject "in considerable detail" and looks at mosaics as well as "spoken and written media (such as folktales)." "Meticulously" matches the detail, and "across various media" matches the range of sources.

Why the others are wrong
A: The article covers both art and folktales, but the text does not say whether they portray sharks in similar ways.
C: The article gives the Pompeii mosaics "much emphasis," which does not make them the most famous examples. They are also only one part of the text.
D: The study is called detailed, but the text never compares its number of sources with that of earlier work.',
  'published', 'central_ideas_and_details');

-- Q10 · Sturtevant's copies
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q10', 'information_and_ideas',
  'The career of Elaine Sturtevant can be read as a rebellion against the idea that an artist must have an obtrusive persona. She dropped her first name from her work in 1960, then around 1964 began creating precise copies of avant-garde paintings, sculptures, and assemblages—all from other artists. Male artists who specialized in pop culture appropriation—Jasper Johns, Andy Warhol, and Tom Wesselmann among them—were all subjected to the first round of Sturtevant''s copycatting. After taking about a decade off from art-making, Sturtevant returned to duplicate additional works by her contemporaries, including the wildly popular design artist Keith Haring.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 50s to 1:49.',
  '[
    {"label": "A", "body": "During the 1960s, Sturtevant''s copycat artworks were mostly unknown."},
    {"label": "B", "body": "Sturtevant became more isolated from other avant-garde artists as her career continued."},
    {"label": "C", "body": "Critics now recognize Sturtevant as more innovative and important than the artists who inspired her copycat works."},
    {"label": "D", "body": "While avoiding some forms of self-promotion, Sturtevant replicated the works of other artists."}]'::jsonb,
  'D', 'Why D is correct: The text presents Sturtevant as rebelling against the "obtrusive persona," for example by dropping her first name, and then follows her "precise copies" of other artists'' work in two periods. This choice brings together the avoidance of self-promotion and the copying.

Why the others are wrong
A: The text says what Sturtevant made in the 1960s but not how well known it was.
B: The text mentions a break from art-making, not growing isolation. After it, she went back to copying her contemporaries.
C: Critics'' opinions do not appear in the text, and Sturtevant is not ranked against the artists she copied.',
  'published', 'central_ideas_and_details');

-- Q12 · Rano Raraku's soft rock
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q12', 'information_and_ideas',
  'The famous statues on Chile''s Easter Island were carved from soft rock sourced from a dormant volcano, Rano Raraku. In effect, this volcano functioned as a quarry for Easter Island stonecarvers, who exploited the rock''s softness to carve massive human figures without the aid of metal tools. As tourism to Easter Island has increased, the softness of the statuary rock has become a liability. Visitors are prohibited from touching the 400 or so remaining Rano Raraku statues, which can be easily damaged.',
  null,
  'According to the text, what is a disadvantage of the rock from Rano Raraku?',
  'medium', 'OnePrep rates this medium: 91% of its users answer it correctly, in 46s on average; the middle half of correct answers take 32s to 1:06.',
  '[
    {"label": "A", "body": "The original sculptors could shape the rock without metal tools."},
    {"label": "B", "body": "The volcanic activity near the original quarry was a source of danger."},
    {"label": "C", "body": "The sculpted rock is now soft enough to be harmed when touched."},
    {"label": "D", "body": "New visitors to Easter Island avoid the Rano Raraku statues."}]'::jsonb,
  'C', 'Why C is correct: A "liability" is a disadvantage, and the text says that the rock''s softness "has become a liability." The last sentence explains why: visitors may not touch the statues because they "can be easily damaged."

Why the others are wrong
A: This is true according to the text, but it was an advantage. The softness let sculptors work without metal tools.
B: The volcano is described as dormant, and no danger from it is mentioned.
D: Visitors are forbidden to touch the statues. The text does not say that they stay away from them.',
  'published', 'central_ideas_and_details');

-- Q13 · Meynell's thrush
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q13', 'information_and_ideas',
  'This text is adapted from Alice Meynell''s 1917 poem "A Thrush Before Dawn." The speaker is reacting to the overheard song of a bird.

A voice peals in this end of night
A phrase of notes resembling stars,
Single and spiritual notes of light.
What call they at my window-bars?
The South, the past, the day to be,
An ancient infelicity.

Darkling, deliberate, what sings
This wonderful one, alone, at peace?
What wilder things than song, what things
Sweeter than youth, clearer than Greece,
Dearer than Italy, untold
Delight, and freshness centuries old?',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 48s to 1:45.',
  '[
    {"label": "A", "body": "The speaker is moved from elation to despair while listening to the bird''s song."},
    {"label": "B", "body": "The bird''s song vividly suggests distant places and ancient times."},
    {"label": "C", "body": "The speaker''s surroundings possess more beauty than the bird''s song does."},
    {"label": "D", "body": "The physical source of the bird''s song is a mystery to the speaker."}]'::jsonb,
  'B', 'Why B is correct: In both stanzas the song calls up faraway places and long-ago times: "The South, the past" and "an ancient infelicity" in the first, then "Greece," "Italy," and "freshness centuries old" in the second. The "notes resembling stars" show how vivid the song is to the speaker.

Why the others are wrong
A: If anything, the mood moves the other way, from "an ancient infelicity" (unhappiness) to "untold / Delight." The speaker does not end in despair.
C: The only surroundings mentioned are the night and the "window-bars," and they are not praised. The admiration is all for the song.
D: The speaker asks what the song expresses, not what is making it. The introduction and title identify the singer as a bird.',
  'published', 'central_ideas_and_details');

-- Q14 · Stowe's Aunt Esther
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q14', 'information_and_ideas',
  'This text is adapted from Harriet Beecher Stowe''s sketch "Aunt Esther''s Stories," one of the entries in Stowe''s 1867 book Queer Little People.

Aunt Esther used to be a constant attendant upon us young ones whenever we were a little ill, or any of the numerous accidents of childhood overtook us. In such seasons of adversity she always came to sit by our bedside, and take care of us. She did not, as some people do, bring a long face and a doleful whining voice into a sick-room, but was always so bright, and cheerful, and chatty, that we began to think it was almost worth while to be sick to have her about us.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 92% of its users answer it correctly, in 48s on average; the middle half of correct answers take 33s to 1:09.',
  '[
    {"label": "A", "body": "Aunt Esther uses her knowledge of medicine to motivate the children."},
    {"label": "B", "body": "Aunt Esther helps the children to work together during hard times."},
    {"label": "C", "body": "Aunt Esther brings the children happiness under unfortunate circumstances."},
    {"label": "D", "body": "Aunt Esther invents games to make the children healthier."}]'::jsonb,
  'C', 'Why C is correct: Aunt Esther visits when the children are ill or hurt, which are the "unfortunate circumstances." She is so "bright, and cheerful, and chatty" that being sick seems "almost worth while," so she brings them happiness.

Why the others are wrong
A: Aunt Esther helps through care and good cheer. No medical knowledge is mentioned.
B: The children are being looked after in bed, not working together on anything.
D: The text says that she sits and chats with the children. It says nothing about games.',
  'published', 'central_ideas_and_details');

-- Q15 · The Round Table and the Magna Carta
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q15', 'information_and_ideas',
  'Within the context of the Middle Ages in Britain, symbols that appear to promote ideals of equality and opportunity—but actually indicate a less dynamic social order—arise. One of these is the famous Round Table of the King Arthur legends: the knights of Arthur''s court sit without apparent rank. Still, most of those knights are defined as nobles. This focus on rights and opportunities within a mostly privileged context even extends to actual history with the Magna Carta, a document central to the foundations of civil society. Yet here, nobles, not the people of Britain generally, made the Magna Carta a reality.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 40% of its users answer it correctly, in 1:25 on average; the middle half of correct answers take 55s to 2:06.',
  '[
    {"label": "A", "body": "Neither the Round Table nor the Magna Carta limited the authority of powerful leaders in the Middle Ages."},
    {"label": "B", "body": "Civil society in Middle Ages Britain benefited greatly from measures such as the Magna Carta, much more so than from symbols such as the Round Table."},
    {"label": "C", "body": "The Round Table and the Magna Carta are widely accepted as proof that the Middle Ages prioritized extensive political rights."},
    {"label": "D", "body": "Symbols and events from the Middle Ages in Britain fail to promote full egalitarianism."}]'::jsonb,
  'D', 'Why D is correct: The first sentence gives the main idea: some symbols "appear to promote" equality but "actually indicate a less dynamic social order." The two examples support it. The Round Table seats mostly nobles, and nobles, not ordinary people, brought about the Magna Carta. Neither one stands for full equality, or "egalitarianism."

Why the others are wrong
A: The text is concerned with who was included, not with whether leaders'' power was limited.
B: The text does not weigh the benefits of the Magna Carta against those of the Round Table. It uses the two to make the same point.
C: This is close to the reverse of the text, which argues that the rights and opportunities involved were mostly for the privileged.',
  'published', 'central_ideas_and_details');

-- Q16 · Harvesting Amazon hardwoods
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q16', 'information_and_ideas',
  'Hardwoods derived from trees that grow in the Amazon Rainforest are much sought after due to the durability, moisture resistance, and imperviousness to burrowing insects that these woods exhibit when used in building projects. For environmentally conscious companies, sustainably harvesting these woods while meeting demands for such sought-after timber poses a dilemma. One solution is selective harvesting, a process by which relatively few trees are logged from within a large area—for instance, 20 to 200 trees within a span of almost one thousand acres, according to figures released by the company Elemental Hardwoods. Such an approach has minimal impacts on a broad stretch of the Amazon.',
  null,
  'According to the text, what is true about hardwoods from the Amazon?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 1:18 on average; the middle half of correct answers take 54s to 1:53.',
  '[
    {"label": "A", "body": "They are more vulnerable to burrowing insects than to moisture-based damage."},
    {"label": "B", "body": "Most of them are found dispersed across relatively large spans of area with relatively low degrees of species diversity."},
    {"label": "C", "body": "They can be harvested in a manner that does not undermine rainforest ecosystems in any considerable way."},
    {"label": "D", "body": "Some of them were unknown before companies such as Elemental Hardwoods began harvesting trees in a sustainable manner."}]'::jsonb,
  'C', 'Why C is correct: The text presents selective harvesting, in which only a few trees are taken from a large area, and says that it "has minimal impacts on a broad stretch of the Amazon." Minimal impact means that the forest is not harmed "in any considerable way."

Why the others are wrong
A: The woods resist both moisture and insects, and the text does not say that either is a greater threat.
B: The wide spacing in the text describes which trees are logged, not where hardwoods grow. Species diversity is not mentioned.
D: The text never says that any of these woods were newly discovered.',
  'published', 'central_ideas_and_details');

-- Q17 · Drought and the Maya
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q17', 'information_and_ideas',
  'Historians have attributed the downfall of the Mayan civilization of Central America to droughts and food shortages; now, though, interdisciplinary research complicates this thesis. Work by Scott Fedick and Louis Santiago—an archaeologist and a plant biologist, respectively—spotlights roughly 500 edible plants available to Mayans. An extreme drought would have eliminated all but 59 of these plant species, but a mild or moderate drought would have been less devastating, causing "agricultural disruption but not subsistence collapse." Full civilizational collapse, note Fedick and Santiago, could have been a matter of combined political and economic disruptions, not of drought alone.',
  null,
  'According to Fedick and Santiago, how would a moderate drought most likely affect Mayan civilization?',
  'hard', 'OnePrep rates this hard: 42% of its users answer it correctly, in 1:17 on average; the middle half of correct answers take 52s to 1:49.',
  '[
    {"label": "A", "body": "It would have eliminated all of the edible plant species available to Mayans."},
    {"label": "B", "body": "It would have harmed Mayan civilization if combined with political turmoil."},
    {"label": "C", "body": "It would not have affected the 59 plant species that would also survive an extreme drought."},
    {"label": "D", "body": "It would not have exerted a meaningful impact on Mayan economic life."}]'::jsonb,
  'B', 'Why B is correct: By itself, a moderate drought would cause "agricultural disruption but not subsistence collapse." The researchers link full collapse to "combined political and economic disruptions, not . . . drought alone." So the farming trouble from a moderate drought would do serious harm to the civilization when political turmoil was added to it.

Why the others are wrong
A: Even an extreme drought would have left 59 species, and a moderate one is described as "less devastating."
C: The text says that these species would survive an extreme drought. Surviving is not the same as being unaffected, and the text does not single them out when it discusses moderate drought.
D: "Agricultural disruption" is a meaningful effect on economic life, so the text contradicts this.',
  'published', 'central_ideas_and_details');

-- Q18 · Wright's Fallingwater
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q18', 'information_and_ideas',
  'Certain architectural historians understand Frank Lloyd Wright''s Fallingwater, a house located in rural Pennsylvania, as a paragon of stunning yet impractical structural design. Fallingwater incorporates brilliant spatial effects, in this interpretation, and is brilliantly incorporated into the landscape of rocky outcrops, old growth trees, and serene pools and cascades that (in the last case) give the house its name. Yet to reach this inimitable structure, which vividly manifests Wright''s luxury house aesthetic but was never meant to be emulated, visitors must drive more than an hour from Pittsburgh (the closest major city) or roughly five hours from Philadelphia.',
  null,
  'What does the text suggest about Wright''s intentions in creating Fallingwater?',
  'hard', 'OnePrep rates this hard: 37% of its users answer it correctly, in 1:41 on average; the middle half of correct answers take 1:09 to 2:23.',
  '[
    {"label": "A", "body": "Wright wanted to ensure that Fallingwater was incorporated into the surrounding landscape and thus revised his designs as the house itself was being built."},
    {"label": "B", "body": "Wright initially wanted to create Fallingwater because he was drawn to the challenge of centering an entire house on a group of pools and cascades."},
    {"label": "C", "body": "Wright was fundamentally uninterested in creating a structure that other architects could imitate in their own designs."},
    {"label": "D", "body": "Wright chose the location for Fallingwater primarily in order to dissuade other architects from copying his design for the house itself."}]'::jsonb,
  'C', 'Why C is correct: The question asks about intentions, and the text states one directly: the house "was never meant to be emulated." To emulate is to imitate, so Wright was not trying to make something that other architects could copy.

Why the others are wrong
A: The house does fit its landscape, but the text says nothing about Wright changing the design during construction.
B: The pools and cascades are part of the setting and give the house its name. The text does not say that they were why Wright wanted to build it.
D: The remote location and the lack of interest in imitation appear in the same sentence, but the text does not say that one was the reason for the other.',
  'published', 'central_ideas_and_details');

-- Q19 · Digital payment platforms
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q19', 'information_and_ideas',
  'Digital payment platforms comprise a large and rather contentious portion of the "fintech," or financial technology, industry. Unlike payment services associated with banks, these platforms must charge transaction fees in order to subsist. Given this reality, consumers would be expected to gravitate to the no-fee services offered by large banks, ultimately spurring the decline and disappearance of independent payment platforms. However, the situation is more complicated. Smaller platforms can endure in contexts involving transactions (for example, international payments to freelance workers) that large banks are less readily equipped to handle.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 52s to 1:46.',
  '[
    {"label": "A", "body": "Many users of digital payment platforms are freelance workers who accept international payments."},
    {"label": "B", "body": "There are some ongoing uses of digital payment platforms, even though these platforms are associated with inconveniences."},
    {"label": "C", "body": "Banks and digital payment platforms both seek to eliminate transaction fees."},
    {"label": "D", "body": "Because they continue to reduce their transaction fees, digital payment platforms are unlikely to disappear."}]'::jsonb,
  'B', 'Why B is correct: The text first gives a drawback of digital payment platforms, their transaction fees, which might be expected to drive users away. After "However," it explains that the platforms "can endure" by handling payments that large banks are less able to handle. This choice covers both the inconvenience and the continuing uses.

Why the others are wrong
A: Payments to freelance workers are one example in parentheses. The text does not say that freelancers make up many of the users.
C: The platforms "must charge transaction fees" to survive, so they are not trying to eliminate them.
D: The text never says that fees are being reduced. The platforms last because of the kinds of transactions they handle.',
  'published', 'central_ideas_and_details');

-- Q20 · What's My Line?
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q20', 'information_and_ideas',
  'The British game show What''s My Line? first aired in 1951. Its premiere occurred years before the heyday of game shows that feature randomly selected contestants pursuing monetary prizes, and its format, though competitive, is indeed quite different: a panel of four celebrities would ask questions to determine the (frequently quirky) job of a randomly selected person. Despite the absence of high-stakes, payout-driven competition, What''s My Line? commanded an audience for over a decade. It remained on the air until 1963 and then returned for a new run of episodes in 1973.',
  null,
  'According to the text, what feature of other popular game shows did What''s My Line? avoid?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 47s to 1:47.',
  '[
    {"label": "A", "body": "The presence of randomly selected participants for individual episodes"},
    {"label": "B", "body": "Adjustments to its format over the course of a relatively long run of episodes"},
    {"label": "C", "body": "Celebrity panelists and hosts to provide moments of lighthearted analysis"},
    {"label": "D", "body": "Monetary prizes determined by performance in competitive tasks"}]'::jsonb,
  'D', 'Why D is correct: The text contrasts What''s My Line? with shows whose contestants are "pursuing monetary prizes" and notes its "absence of high-stakes, payout-driven competition." The feature it did without is prize money won through competition.

Why the others are wrong
A: What''s My Line? had this feature as well: the panel tried to guess the job of "a randomly selected person."
B: The text does not discuss changes of format, either for this show or for others.
C: What''s My Line? was built around a panel of celebrities, so this is something that it used, not something that it avoided.',
  'published', 'central_ideas_and_details');

-- Q22 · Quidditch and quadball
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q22', 'information_and_ideas',
  'Quidditch, which today is played as a team sport, began as an element of the Harry Potter fantasy book series. In the novels, young wizards hold quidditch matches while riding on broomsticks. In real life, quidditch players race across fields, then score points by directing balls through oversized hoops. The appeal of quidditch, however, extends beyond Harry Potter fans. Many players are not readers of the series, and the sport changed its name—from quidditch to quadball—around 2022, perhaps better reflecting how it evolved beyond its fantasy origins.',
  null,
  'According to the text, how are quadball and quidditch related?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 53s on average; the middle half of correct answers take 35s to 1:18.',
  '[
    {"label": "A", "body": "Quidditch had its name changed to quadball around 2022."},
    {"label": "B", "body": "Quidditch and quadball both originated outside the Harry Potter series."},
    {"label": "C", "body": "Quadball appeared in the Harry Potter books, but quidditch did not."},
    {"label": "D", "body": "Quadball is a team sport, but quidditch does not involve teams."}]'::jsonb,
  'A', 'Why A is correct: The last sentence states the relationship: "the sport changed its name—from quidditch to quadball—around 2022." They are two names for the same real-life sport.

Why the others are wrong
B: Quidditch "began as an element of the Harry Potter fantasy book series," so it did not originate outside the books.
C: This is backward. Quidditch is the name in the novels, and quadball is the later name for the real-life sport.
D: The first sentence says that quidditch "is played as a team sport." Quadball is the same sport under a new name.',
  'published', 'central_ideas_and_details');

-- Q23 · China's two calendars
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q23', 'information_and_ideas',
  'Until the early 1900s, Chinese calendars were based on cycles of the Moon. These lunar calendars featured months of roughly 29 to 30 days, reflecting the length of time that the Moon requires to complete one full cycle of phases. China''s shift to a solar calendar, or one based on the Earth''s orbit of the Sun, commenced in 1912. That year, the Republic of China was founded, and the newly installed president, Sun Yat-sen, promoted a solar calendar alongside China''s traditional lunar calendar. By 1929, this dual-calendar approach was abandoned and the solar calendar was made the only accepted government and administrative calendar of China.',
  null,
  'According to the text, how did China''s usage of the lunar calendar change between 1912 and 1929?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 48s to 1:38.',
  '[
    {"label": "A", "body": "The lunar calendar remained popular in everyday life even though the Republic of China''s government came to rely on the solar calendar."},
    {"label": "B", "body": "Revisions of the lunar calendar failed to prevent its replacement by the solar calendar."},
    {"label": "C", "body": "The Republic of China abandoned its attempts to make the lunar calendar more efficient for administrative use."},
    {"label": "D", "body": "The dual-calendar approach was eventually replaced by a single-calendar approach, with the lunar calendar falling out of favor."}]'::jsonb,
  'D', 'Why D is correct: In 1912 the solar calendar was promoted "alongside China''s traditional lunar calendar," so two calendars were in use. By 1929 "this dual-calendar approach was abandoned," and only the solar calendar was accepted for official purposes. One calendar replaced two, and the lunar calendar was the one that lost its place.

Why the others are wrong
A: The text covers government and administrative use. It does not say what people did in everyday life.
B: The text never mentions any revision of the lunar calendar.
C: What was abandoned was the use of two calendars together, not a plan to improve the lunar one.',
  'published', 'central_ideas_and_details');

-- Q24 · Takanaka's surfboard guitar
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q24', 'information_and_ideas',
  'Japanese musician Masayoshi Takanaka appears in several of his press photos playing an unusual instrument: a guitar crafted from a surfboard. Although the guitar in these images is apparently functional, such an instrument could be better understood as a means of garnering attention than as a full embodiment of Takanaka''s approach to music. Takanaka did indeed rise to fame with albums that project a leisurely "beach" aura and has frequently been cited as a playfully innovative artist; even then, the surfboard guitar image can do relatively little to indicate the extent to which versatility—manifesting itself in a mixture of pop music, jazz, and techno—directs Takanaka''s songwriting and performances from roughly the 1970s to the present.',
  null,
  'What does the text suggest about the press photos that feature Takanaka playing the surfboard guitar?',
  'hard', 'OnePrep rates this hard: 69% of its users answer it correctly, in 1:25 on average; the middle half of correct answers take 59s to 2:01.',
  '[
    {"label": "A", "body": "Takanaka was most likely indifferent to details surrounding the use and distribution of the photographs."},
    {"label": "B", "body": "These images have meaningful connections to some but not all aspects of Takanaka''s music."},
    {"label": "C", "body": "Takanaka''s approach to pop music is incompatible with the use of eccentric press photos."},
    {"label": "D", "body": "The guitar that appears in the photographs was used primarily in the 1970s \"beach\" music performances early in Takanaka''s career."}]'::jsonb,
  'B', 'Why B is correct: The photos do fit part of Takanaka''s work: the "leisurely ''beach'' aura" of the albums and a reputation for playfulness. But the text says that they are not "a full embodiment" of the music and do "relatively little" to show its versatility. They connect with some aspects and not others.

Why the others are wrong
A: Takanaka''s attitude toward how the photos were used is not discussed.
C: The text says that the photos give an incomplete picture of the music, not that they clash with it. Takanaka is even called "playfully innovative."
D: The text does not say when the guitar was played in performance. It mentions the 1970s only as the start of a long career.',
  'published', 'central_ideas_and_details');

-- Q25 · The Harts' party
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q25', 'information_and_ideas',
  'The following text is from Alice Moore Dunbar-Nelson''s short story "In Our Neighborhood," an entry from the 1895 collection Violets and Other Tales.

The Harts were going to give a party. Neither Mrs. Hart, nor the Misses Hart, nor the small and busy Harts who amused themselves and the neighborhood by continually falling in the gutter on special occasions, had mentioned this fact to anyone, but all the interested denizens of that particular square could tell by the unusual air of bustle and activity which pervaded the Hart domicile. Lillian, the æsthetic, who furnished theme for many spirited discussions, leaned airily out of the window; her auburn (red) tresses carefully done in curl papers. Martha, the practical, flourished the broom and duster with unwonted activity.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 57% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 48s to 1:54.',
  '[
    {"label": "A", "body": "The Harts want to keep the party secret for a time."},
    {"label": "B", "body": "The Harts have revealed their plans through their actions."},
    {"label": "C", "body": "The Harts are in a state of disorder in advance of the party."},
    {"label": "D", "body": "The Harts hope that the neighborhood will be more accepting in the future."}]'::jsonb,
  'B', 'Why B is correct: No one in the family has "mentioned this fact to anyone," but the neighbors "could tell by the unusual air of bustle and activity." The details about Lillian''s curl papers and Martha''s cleaning are examples of that activity. The Harts'' behavior has given the party away.

Why the others are wrong
A: The Harts have not mentioned the party, but the text does not say that they are trying to hide it, and their activity is in plain view.
C: The household is busy, not disordered. Martha is cleaning, and Lillian''s hair is "carefully done."
D: The neighbors are curious about the Harts. The text says nothing about a wish for more acceptance.',
  'published', 'central_ideas_and_details');

-- Q26 · Dunbar's "Ione"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q26', 'information_and_ideas',
  'This text is adapted from Paul Laurence Dunbar''s 1895 poem "Ione."

A kingly youth; the way before him
Was thronged with victories to be won;
So joyous, too, the heavens o''er him
Were bright with an unchanging sun,—
His days with rhyme were overrun.
Toil had not taught him Nature''s prose,
Tears had not dimmed his brilliant eyes,
And sorrow had not made him wise;
His life was in the budding rose.',
  null,
  'Based on the text, how is "Nature''s prose" similar to qualities such as sorrow and wisdom?',
  'hard', 'OnePrep rates this hard: 37% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 49s to 1:44.',
  '[
    {"label": "A", "body": "It continues to elude the speaker."},
    {"label": "B", "body": "It results from the \"victories\" that the speaker mentions."},
    {"label": "C", "body": "It is unfamiliar to the \"kingly youth.\""},
    {"label": "D", "body": "It is an unavoidable outcome of growing older."}]'::jsonb,
  'C', 'Why C is correct: Three lines in a row say what the youth has not been through: toil "had not taught him Nature''s prose," tears "had not dimmed" his eyes, and sorrow "had not made him wise." Nature''s prose, sorrow, and wisdom are alike in being things that the "kingly youth" does not yet know.

Why the others are wrong
A: The lines describe the youth''s experience, not the speaker''s.
B: The "victories" are still "to be won," and the text links Nature''s prose to toil instead.
D: The text says only that the youth has not learned these things yet. It does not claim that everyone must learn them with age.',
  'published', 'central_ideas_and_details');

-- Q27 · Mary Shelley's "The Dream"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q27', 'information_and_ideas',
  'This text is adapted from Mary Shelley''s 1832 short story "The Dream." The story is set during the Renaissance and here depicts Constance, a member of an affluent French family.

Constance had left the castle to wander in the neighbouring grounds. Lofty and extensive as were the apartments of her abode, she felt pent up within their walls, beneath their fretted roofs. The spreading uplands and the antique wood, associated to her with every dear recollection of her past life, enticed her to spend hours and days beneath their leafy coverts. The motion and change eternally working, as the wind stirred among the boughs, or the journeying sun rained its beams through them, soothed and called her out of that dull sorrow which clutched her heart with so unrelenting a pang beneath her castle roof.',
  null,
  'Which choice best states the main idea of the passage?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 1:23 on average; the middle half of correct answers take 54s to 1:57.',
  '[
    {"label": "A", "body": "Constance remains isolated despite her eagerness to communicate with people who live beyond the castle grounds."},
    {"label": "B", "body": "Constance''s sense of guilt is alleviated whenever she is near the castle."},
    {"label": "C", "body": "Constance feels intense sadness but finds some solace in the presence of nature."},
    {"label": "D", "body": "Constance''s daily routine has erased memories of the happier times in her life."}]'::jsonb,
  'C', 'Why C is correct: Constance suffers from a "dull sorrow" that grips her heart with an "unrelenting" pang inside the castle. Out in the woods, the moving branches and sunlight "soothed" her and drew her out of that sorrow. The passage is about deep sadness and the comfort that nature gives.

Why the others are wrong
A: Constance goes out to be among trees and hills. The passage mentions no one whom she wishes to speak to.
B: Constance feels sorrow, not guilt, and it is worse in the castle, not better.
D: The woods are tied to "every dear recollection of her past life," so the happy memories are still with her.',
  'published', 'central_ideas_and_details');

-- Q28 · Alan Trevor and Hughie
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q28', 'information_and_ideas',
  'The following text is from Oscar Wilde''s 1887 short story "The Model Millionaire." This story is set in London; Hughie is a young man who is struggling to find a stable career and wants to marry a young woman named Laura Merton.

One morning, as he was on his way to Holland Park, where the Mertons lived, he dropped in to see a great friend of his, Alan Trevor. Trevor was a painter. Indeed, few people escape that nowadays. But he was also an artist, and artists are rather rare. Personally he was a strange rough fellow, with a freckled face and a red ragged beard. However, when he took up the brush he was a real master, and his pictures were eagerly sought after. He had been very much attracted by Hughie at first, it must be acknowledged, entirely on account of his personal charm.',
  null,
  'According to the text, what is true about Alan Trevor?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 1:35 on average; the middle half of correct answers take 1:07 to 2:13.',
  '[
    {"label": "A", "body": "His friendship with Hughie is based on an immediate affinity and continues to be intense."},
    {"label": "B", "body": "His liking for Hughie is initially satisfying but compromised by Trevor''s eventual success."},
    {"label": "C", "body": "His contact with Hughie is premised on competition yet pleasant for Trevor throughout."},
    {"label": "D", "body": "His sympathy towards Hughie is mostly unexpected on account of Hughie''s antisocial nature."}]'::jsonb,
  'A', 'Why A is correct: Two details about the friendship matter here. Trevor was "very much attracted by Hughie at first" because of his charm, which is an immediate affinity. And when the scene takes place Trevor is still "a great friend of his," so the bond remains strong.

Why the others are wrong
B: Trevor''s pictures are "eagerly sought after," but the text does not say that success harmed the friendship. The two are still great friends.
C: Nothing suggests that the two men compete. Trevor is a painter, and Hughie is looking for a career.
D: Hughie has "personal charm," which is the opposite of an antisocial nature.',
  'published', 'central_ideas_and_details');

-- Q29 · Chekhov's "Lights"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q29', 'information_and_ideas',
  'This text is adapted from Anton Chekhov''s 1888 short story "Lights," in a translation by Constance Garnett. The narrator is traveling at night and walks past a railway line that is being constructed.

All this muddle, coloured to one tint by the darkness, gave the earth a strange, wild aspect that suggested the times of chaos. There was so little order in all that lay before me that it was somehow strange in the midst of the hideously excavated, grotesque-looking earth to see the silhouettes of human beings and the slender telegraph posts. Both spoiled the ensemble of the picture, and seemed to belong to a different world. It was still, and the only sound came from the telegraph wire droning its wearisome refrain somewhere very high above our heads.',
  null,
  'According to the text, what is the narrator''s reaction to the scene that he is observing?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 37s to 1:36.',
  '[
    {"label": "A", "body": "He finds the scene otherworldly and disorderly."},
    {"label": "B", "body": "He takes comfort in the fact that other people are present."},
    {"label": "C", "body": "He is struck by the scene''s unexpected beauty."},
    {"label": "D", "body": "He struggles to comprehend the purpose of objects such as the telegraph posts."}]'::jsonb,
  'A', 'Why A is correct: The narrator calls the scene a "muddle" with "so little order," which makes it disorderly. It also has "a strange, wild aspect that suggested the times of chaos," so strange that ordinary people and posts "seemed to belong to a different world." That makes it otherworldly.

Why the others are wrong
B: The human figures seem out of place to the narrator and "spoiled" the picture. They bring no comfort.
C: Words such as "hideously" and "grotesque-looking" describe ugliness, not beauty.
D: The telegraph posts look strange in this setting, but the narrator knows what they are and even describes the sound of the wire.',
  'published', 'central_ideas_and_details');

-- Q30 · Mrs. Harcourt as hostess
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q30', 'information_and_ideas',
  'The following text is from Frances E.W. Harper''s 1888 novel Trial and Triumph.

In her white apron, faultless neck handkerchief and nicely fitting, but plain dress, Mrs. Harcourt looked the impersonation of contented happiness. Sorrow had left deep furrows upon her kindly face, but for a while the shadows seemed to have been lifted from her life and she was the pleasant hostess, forgetting her own sorrows in contributing to the enjoyment of others.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 51s on average; the middle half of correct answers take 33s to 1:18.',
  '[
    {"label": "A", "body": "Mrs. Harcourt has permanently forgotten her earlier problems."},
    {"label": "B", "body": "Mrs. Harcourt''s companions are troubled by past events."},
    {"label": "C", "body": "Mrs. Harcourt is an appealing hostess despite her sad life."},
    {"label": "D", "body": "Mrs. Harcourt''s worries are making her antisocial."}]'::jsonb,
  'C', 'Why C is correct: Mrs. Harcourt has known hardship, since sorrow has "left deep furrows" on her face. Even so, she looks happy and is "the pleasant hostess" who adds to "the enjoyment of others." This choice includes both the sadness and the welcoming manner.

Why the others are wrong
A: The shadows are lifted only "for a while," so her problems are not forgotten permanently.
B: The sorrows belong to Mrs. Harcourt. Her guests are described only as enjoying themselves.
D: She is entertaining guests and thinking of their pleasure, which is the reverse of antisocial.',
  'published', 'central_ideas_and_details');

-- Q32 · Orangutan culture
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q32', 'information_and_ideas',
  'Much as recreation and etiquette differentiate human cultures, identifiable "cultural" practices can arise among advanced primate species, such as the orangutan of southeast Asia. In 2003, Duke University researchers reported that, region by region, orangutans engaged in non-practical yet distinctive behaviors. For example, some orangutan groups engaged in a rudimentary sport called "snag riding": individual orangutans grasped dying, destabilized trunks and rode the falling trees down to the forest floor. Other orangutans stick out their lips and emit distinctive "raspberry" blowing sounds, to borrow the human expression.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 62% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 51s to 1:43.',
  '[
    {"label": "A", "body": "Orangutans have absorbed \"cultural\" practices as a result of contact with researchers."},
    {"label": "B", "body": "New research projects have refuted the belief that primates cannot develop \"cultural\" habits."},
    {"label": "C", "body": "Specific orangutan behaviors suggest parallels between orangutans and humans."},
    {"label": "D", "body": "Seemingly impractical behaviors help orangutans to form cohesive social groups."}]'::jsonb,
  'C', 'Why C is correct: The text opens with a comparison: "Much as" recreation and etiquette set human cultures apart, "cultural" practices can arise among orangutans. Snag riding, a kind of sport, and the "raspberry" sounds are the specific behaviors that support this parallel with humans.

Why the others are wrong
A: The researchers reported on these behaviors. The text does not say that the orangutans learned them from people.
B: The text presents evidence of "cultural" habits but never mentions an earlier belief that primates could not have them, so nothing is said to be refuted.
D: The behaviors are called "non-practical," and the text does not say that they bring groups closer together.',
  'published', 'central_ideas_and_details');

-- Q33 · Anne Brontë's "Memory"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q33', 'information_and_ideas',
  'This text is adapted from Anne Brontë''s 1846 poem "Memory."

Sweet Memory! ever smile on me;
Nature''s chief beauties spring from thee;
Oh, still thy tribute bring
Still make the golden crocus shine
Among the flowers the most divine,
The glory of the spring.

Still in the wallflower''s fragrance dwell;
And hover round the slight bluebell,
My childhood''s darling flower.
Smile on the little daisy still,
The buttercup''s bright goblet fill
With all thy former power.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 42% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 45s to 1:39.',
  '[
    {"label": "A", "body": "Memories of pleasant landscapes grow more vivid over time."},
    {"label": "B", "body": "Different flowers are known to symbolize specific emotions."},
    {"label": "C", "body": "Childhood reminiscences can inspire unexpected hope."},
    {"label": "D", "body": "Recollections can intensify a person''s experience of nature."}]'::jsonb,
  'D', 'Why D is correct: The speaker addresses Memory directly and says that "Nature''s chief beauties spring from thee." Memory is then asked to "make the golden crocus shine" and to fill the other flowers with its "power." In other words, remembering is what makes nature seem so beautiful to the speaker.

Why the others are wrong
A: The speaker asks Memory to keep its "former power," which suggests a wish to hold on to it. The text does not say that memories become more vivid with time.
B: Several flowers are named, but none is matched with a particular emotion.
C: Childhood is mentioned in connection with the bluebell, but the speaker does not describe feeling hope, unexpected or otherwise.',
  'published', 'central_ideas_and_details');

-- Q34 · Sinclair's The Metropolis
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q34', 'information_and_ideas',
  'The following text is from Upton Sinclair''s 1908 novel The Metropolis. Montague is a young man who has struck up a conversation with the older and more experienced Judge at a social event.

Montague explained that he had only been in New York about six hours. "Oh, I see," said the Judge. "And shall you remain long?"

"I have come to stay," was the reply.

"Well, well!" said the other, cordially. "Then we may see more of you. Are you going into business?"

"I am a lawyer," said Montague. "I expect to practise."

The Judge''s quick glance had been taking the measure of the tall, handsome man before him, with his raven-black hair and grave features. "You must give us a chance to try your mettle," he said.',
  null,
  'Based on the text, how does the Judge respond to Montague?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 49s to 1:50.',
  '[
    {"label": "A", "body": "He evaluates Montague in a precise manner, even though his dialogue with Montague is friendly."},
    {"label": "B", "body": "He encourages Montague to perform great feats, even though his reflections convey a sense of doubt."},
    {"label": "C", "body": "He asks about Montague''s plans, even though Montague''s intentions are widely known."},
    {"label": "D", "body": "He approves of Montague''s first impression of New York, even though he does not think highly of Montague''s profession."}]'::jsonb,
  'A', 'Why A is correct: The Judge speaks "cordially" and says that they "may see more of" Montague, so the conversation is friendly. At the same time, his "quick glance had been taking the measure of" Montague, which means that he is sizing up the newcomer. This choice covers both the warmth and the careful assessment.

Why the others are wrong
B: The Judge invites Montague to show what he can do, but the text gives no sign of private doubt.
C: Montague arrived about six hours ago, and the Judge has to ask about his plans. Nothing suggests that they are widely known.
D: Montague never gives an impression of New York, and the Judge shows no low opinion of lawyers.',
  'published', 'central_ideas_and_details');

-- Q35 · NASA and flying taxis
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q35', 'information_and_ideas',
  'Though the necessary technology for flying taxis may be decades away, interdisciplinary teams associated with NASA are already mapping out the logistical challenges that these vehicles could face. Central to NASA''s Advanced Air Mobility (AAM) initiative is the question of how easily flying taxis could be integrated with existing airports and airspaces. Firms that specialize in vehicle development and communications services are already involved, and experts in civil engineering could monitor noise levels and air traffic for flying taxis if the speculative work of the AAM endeavor becomes a reality.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 73% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 48s to 1:37.',
  '[
    {"label": "A", "body": "The interdisciplinary nature of the AAM initiative explains the project''s success."},
    {"label": "B", "body": "The findings of AAM researchers have helped airports to overcome logistical challenges."},
    {"label": "C", "body": "AAM engineers are developing air taxis by modifying existing technologies."},
    {"label": "D", "body": "The AAM initiative is premised on collaboration between experts in different fields."}]'::jsonb,
  'D', 'Why D is correct: The text begins with "interdisciplinary teams" and then lists who takes part: firms in vehicle development, firms in communications services, and possibly experts in civil engineering. Each detail shows people from different fields working on one shared problem.

Why the others are wrong
A: The work is still "speculative," so the text does not present the project as a success to be explained.
B: The teams are "mapping out" challenges that flying taxis could face. The text does not say that airports have already solved any.
C: The text says that the necessary technology may be decades away. It does not describe engineers adapting existing technology.',
  'published', 'central_ideas_and_details');

-- Q36 · London's "An Adventure in the Upper Sea"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q36', 'information_and_ideas',
  'This text is adapted from Jack London''s short story "An Adventure in the Upper Sea," collected in 1922. An aeronaut is a person who travels by airplane, zeppelin, or air balloon.

I am a retired captain of the upper sea. That is to say, when I was a younger man (which is not so long ago) I was an aeronaut and navigated that aerial ocean which is all around about us and above us. Naturally, it is a hazardous profession, and naturally I have had many thrilling experiences, the most thrilling, or at least the most nerve-racking, being the one I am about to relate.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 1:18.',
  '[
    {"label": "A", "body": "Unlike most upper sea captains, the narrator was afraid of taking risks."},
    {"label": "B", "body": "The speaker regrets that he has been forced to retire."},
    {"label": "C", "body": "The speaker''s memories of traveling the upper sea are unreliable."},
    {"label": "D", "body": "The speaker''s earlier adventures were exciting and dangerous."}]'::jsonb,
  'D', 'Why D is correct: The speaker looks back on a career as an aeronaut and calls it "a hazardous profession" that brought "many thrilling experiences." "Hazardous" matches dangerous, and "thrilling" matches exciting.

Why the others are wrong
A: The speaker does not mention being afraid of risks and does not compare himself with other captains.
B: The speaker says that he is retired, but not that he was forced to stop or that he regrets it.
C: Nothing in the text casts doubt on the speaker''s memory. He is about to tell one of his experiences in detail.',
  'published', 'central_ideas_and_details');

-- Q37 · Reproduction in mute swans
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q37', 'information_and_ideas',
  'Studying a mute swan (Cygnus olor) population over 36 years, Anne Charmantier, Christopher Perrins, and colleagues set out to understand reproductive tendencies from the perspective of genetics. To do so, the researchers evaluated the age of first reproduction (AFR) and the age of last reproduction (ALR) for each swan. Both AFR and ALR varied across the swans. When a swan exhibited an early AFR, the same swan also manifested an early ALR; conversely, late AFR correlated with late ALR. Charmantier, Perrins, and colleagues concluded that these patterns of ALR and AFR onset can be inherited by C. olor offspring but that laboratory analysis would usefully corroborate the completed fieldwork.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 1:52 on average; the middle half of correct answers take 1:21 to 2:33.',
  '[
    {"label": "A", "body": "Research by Charmantier, Perrins, and colleagues indicates the extent to which AFR and ALR vary as a result of genetic changes in C. olor offspring."},
    {"label": "B", "body": "AFR is predictive of patterns of ALR onset in C. olor, though a project by Charmantier, Perrins, and colleagues suggests that AFR and ALR can be predicted through genetic analysis of C. olor without comparison to a baseline AFR."},
    {"label": "C", "body": "Fieldwork by Charmantier, Perrins, and colleagues establishes genetic patterns in AFR and ALR within a C. olor cohort even in the absence of a laboratory-based investigation."},
    {"label": "D", "body": "AFR tendencies among C. olor can be discerned through a combination of fieldwork and laboratory-based examination, as genetic analysis by Charmantier, Perrins, and colleagues demonstrates."}]'::jsonb,
  'C', 'Why C is correct: The researchers studied one swan population for 36 years, found that early AFR goes with early ALR and late with late, and concluded that these patterns "can be inherited." That is a genetic pattern found through fieldwork. Laboratory analysis is described only as something that "would usefully corroborate" the work, so it has not been done yet.

Why the others are wrong
A: The text says that the patterns can be inherited. It does not say that genetic changes in offspring cause the variation or measure how much they do.
B: The first half fits the text, but the second half does not. The researchers never claim that AFR and ALR can be predicted by genetic analysis alone.
D: Only the fieldwork is "completed." The laboratory part is a suggestion for later, so the findings do not come from a combination of the two.',
  'published', 'central_ideas_and_details');

-- Q38 · El-Badry's high-velocity stars
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q38', 'information_and_ideas',
  'Compositional properties hold clues to the origins of some anomalous features of the cosmos, as astrophysicist Kareem El-Badry discerned in 2023 while examining six remarkably high-velocity stars. Moving at speeds of up to 5.1 million miles per hour, these stars could have been propelled through space by the explosion of a supernova. The stars themselves, however, emit relatively little light but are mostly intact. Composed of carbon and oxygen, rather than the hydrogen and helium that make up younger stars, these careening stars appear to be approaching the end of their lifecycle, even if their absolute final stage—a supernova eruption—is not imminent.',
  null,
  'What does the text suggest about the composition of the six stars studied by El-Badry?',
  'hard', 'OnePrep rates this hard: 74% of its users answer it correctly, in 1:28 on average; the middle half of correct answers take 1:02 to 2:04.',
  '[
    {"label": "A", "body": "Hydrogen and helium were changed to carbon and oxygen by the supernova explosion that also propelled the stars to high speeds."},
    {"label": "B", "body": "Neither mature stars nor supernovae contain hydrogen and helium."},
    {"label": "C", "body": "High-speed movement can facilitate changes in the composition of an older star."},
    {"label": "D", "body": "The presence of carbon and oxygen signifies a mature though not terminal state of development."}]'::jsonb,
  'D', 'Why D is correct: The text contrasts the carbon and oxygen in these stars with the hydrogen and helium of "younger stars," so carbon and oxygen point to age. It adds that the stars are "approaching the end of their lifecycle" but that the final stage "is not imminent." They are mature, but not yet at the end.

Why the others are wrong
A: The supernova is offered as a reason for the stars'' speed. The text does not say that it changed what they are made of.
B: The text describes these six stars and younger stars. It makes no claim about what all mature stars or supernovae contain.
C: The text links composition to age, not to speed.',
  'published', 'central_ideas_and_details');

-- Q39 · Wilde's "Ravenna"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q39', 'information_and_ideas',
  'This text is adapted from Oscar Wilde''s 1878 poem "Ravenna." The title refers to an Italian city famous as a cultural center.

The white road rang beneath my horse''s feet,
And musing on Ravenna''s ancient name,
I watched the day till, marked with wounds of flame,
The turquoise sky to burnished gold was turned.

O how my heart with boyish passion burned,
When far away across the sedge and mere
I saw that Holy City rising clear,
Crowned with her crown of towers!—On and on
I galloped, racing with the setting sun,
And ere the crimson after-glow was passed,
I stood within Ravenna''s walls at last!',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:33.',
  '[
    {"label": "A", "body": "The speaker''s journey to Ravenna has been interrupted."},
    {"label": "B", "body": "After being impressed by Ravenna from a distance, the speaker reaches the city."},
    {"label": "C", "body": "After dreaming about Ravenna, the speaker sets out to see the city in person."},
    {"label": "D", "body": "The speaker feels unable to describe Ravenna''s beauty."}]'::jsonb,
  'B', 'Why B is correct: The speaker sees Ravenna "far away across the sedge and mere" and feels his heart burn "with boyish passion." He then gallops on until he stands "within Ravenna''s walls at last." The text moves from an excited distant view to arrival.

Why the others are wrong
A: The speaker rides "on and on" and arrives before the glow of sunset fades. Nothing stops the journey.
C: The speaker is already on the road when the text begins, and by the end he has arrived. The text is not about setting out.
D: The speaker does describe the city, "rising clear" and "crowned with her crown of towers," and never says that words fail him.',
  'published', 'central_ideas_and_details');

-- Q40 · Eliot's Prufrock
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q40', 'information_and_ideas',
  'This text is adapted from T.S. Eliot''s 1915 poem "The Love Song of J. Alfred Prufrock."

And indeed there will be time
To wonder, "Do I dare?" and, "Do I dare?"
Time to turn back and descend the stair,
With a bald spot in the middle of my hair—
(They will say: "How his hair is growing thin!")
My morning coat, my collar mounting firmly to the chin,
My necktie rich and modest, but asserted by a simple pin—
(They will say: "But how his arms and legs are thin!")
Do I dare
Disturb the universe?',
  null,
  'Based on the text, how does the speaker assume other people will respond to him?',
  'hard', 'OnePrep rates this hard: 82% of its users answer it correctly, in 49s on average; the middle half of correct answers take 36s to 1:12.',
  '[
    {"label": "A", "body": "They will not notice his tasteful and elegant clothing."},
    {"label": "B", "body": "They will criticize him for being indecisive."},
    {"label": "C", "body": "They will challenge him to reflect on his role in the universe."},
    {"label": "D", "body": "They will focus on a few specific physical features."}]'::jsonb,
  'D', 'Why D is correct: The lines in parentheses are what the speaker expects others to say: that "his hair is growing thin" and that "his arms and legs are thin." Both remarks pick out particular parts of his body.

Why the others are wrong
A: The speaker describes his own clothes, but he does not say whether other people will notice them.
B: The speaker is unsure of himself when he asks "Do I dare?" The remarks he imagines are about his looks, not his hesitation.
C: The question about disturbing the universe is one that the speaker asks himself. Other people do not raise it.',
  'published', 'central_ideas_and_details');

-- Q41 · Han van Meegeren, forger
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q41', 'information_and_ideas',
  'Forgery, despite its disreputable associations, requires a high level of technical ingenuity. A practiced forger must be able to mimic the style of a verified master while applying artifices that "age" a painting, all in the service of duping an audience into thinking that a simulated Northern Renaissance canvas, for example, is genuine. One legendary forger, Han van Meegeren of the Netherlands, was a master of such unconventional talents. Though his original work was undistinguished, van Meegeren excelled in artificially aging his 1940s forgeries, complete with cracked and faded paint, to pass as 1660s originals.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 49s to 1:39.',
  '[
    {"label": "A", "body": "As a forger, van Meegeren was notorious during his lifetime."},
    {"label": "B", "body": "Forgeries of Renaissance paintings are especially difficult to craft, as the career of van Meegeren indicates."},
    {"label": "C", "body": "The work of van Meegeren demonstrates that effective forgery requires technical prowess."},
    {"label": "D", "body": "Accomplished forgers such as van Meegeren tend to produce mediocre art when working purely from imagination."}]'::jsonb,
  'C', 'Why C is correct: The first sentence makes the main claim: forgery "requires a high level of technical ingenuity." Van Meegeren is then given as an example, someone who "excelled in artificially aging" new paintings so that they looked centuries old. This choice joins the claim with the example.

Why the others are wrong
A: The text calls van Meegeren "legendary" but does not say when people learned of the forgeries.
B: A Northern Renaissance canvas is mentioned only as an example. The text does not say that such works are harder to forge than others.
D: Van Meegeren''s own work is called "undistinguished," but that is a detail about one person, not a claim about forgers in general.',
  'published', 'central_ideas_and_details');

-- Q42 · "My Bonnet of Blue"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q42', 'information_and_ideas',
  'This text is adapted from Effie Afton''s 1854 poem "My Bonnet of Blue." The speaker is a young woman who has just left a church service.

When service was over, my steps I bent
Towards home, a-nodding my head as I went
But, alas for my bonnet! there came a wind
And blew it away, for the strings were not pinned.
My bonnet of blue, my bonnet of blue,
What shifting scenes have been thine to pass through!

I raised my eyes to the calm, blue sky,
There sailed my bonnet serene and high!
O, what a feeling of hopeless woe
Stole over me then, no heart may know!
My bonnet of blue, my bonnet of blue,
As clear as the sky was thy azure hue!',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 58s on average; the middle half of correct answers take 40s to 1:25.',
  '[
    {"label": "A", "body": "The speaker''s bonnet is a source of fond memories."},
    {"label": "B", "body": "The speaker becomes distraught because she has lost her bonnet."},
    {"label": "C", "body": "The bonnet''s disappearance forces the speaker to mature."},
    {"label": "D", "body": "The bonnet leads the speaker to be more aware of her surroundings."}]'::jsonb,
  'B', 'Why B is correct: In the first stanza the wind "blew it away," so the bonnet is lost. In the second, the speaker watches it sail off and is overcome by "a feeling of hopeless woe." The text is about the loss and the distress that it causes.

Why the others are wrong
A: The speaker mentions the "shifting scenes" that the bonnet has passed through but shares no fond memories. The focus is on losing it.
C: The speaker reacts with grief. The text does not show her growing up as a result.
D: The speaker looks up at the sky to follow the bonnet. The text does not say that she becomes more observant.',
  'published', 'central_ideas_and_details');

-- Q43 · Aurochs in Beasts of the Southern Wild
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q43', 'information_and_ideas',
  'Benh Zeitlin''s film Beasts of the Southern Wild features mythical creatures known as aurochs, which resemble massive black boars. Sequences depicting these beings encourage viewers to reflect on the fragility of ecosystems and the harsh struggle for survival that can take place throughout nature. However, the status of the aurochs within the world of the film is a source of uncertainty: they could be a living species within the alternate universe of the film, or they could simply be imagined by the film''s protagonist, a six-year-old girl named Hushpuppy.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 74% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 45s to 1:37.',
  '[
    {"label": "A", "body": "Recently, critics have arrived at a consensus about the role of the aurochs in Beasts of the Southern Wild."},
    {"label": "B", "body": "Beasts of the Southern Wild features a variety of fantasy elements."},
    {"label": "C", "body": "Hushpuppy develops a more realistic view of the world in Beasts of the Southern Wild."},
    {"label": "D", "body": "Although the aurochs are central to Beasts of the Southern Wild, questions remain about the status of these creatures."}]'::jsonb,
  'D', 'Why D is correct: The text first explains why the aurochs matter: their scenes lead viewers to think about ecosystems and survival. After "However," it says that their status "is a source of uncertainty," since they may be real within the film or only imagined. This choice includes both points.

Why the others are wrong
A: The text describes uncertainty, not a consensus, and it does not mention critics.
B: The text discusses one fantasy element, the aurochs, and not a variety of them.
C: The text says that Hushpuppy may be imagining the aurochs. It does not describe any change in how she sees the world.',
  'published', 'central_ideas_and_details');

-- Q44 · Sir Leicester's letters
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q44', 'information_and_ideas',
  'The following text is from Charles Dickens''s 1853 novel Bleak House. Sir Leicester Dedlock and his wife are traveling by carriage.

Sir Leicester is generally in a complacent state, and rarely bored. When he has nothing else to do, he can always contemplate his own greatness. It is a considerable advantage to a man to have so inexhaustible a subject. After reading his letters, he leans back in his corner of the carriage and generally reviews his importance to society.

"You have an unusual amount of correspondence this morning?" says [Lady Dedlock] after a long time. She is fatigued with reading. Has almost read a page in twenty miles.

"Nothing in it, though. Nothing whatever."',
  null,
  'Based on the text, how does Sir Leicester respond to Lady Dedlock''s question about his correspondence?',
  'hard', 'OnePrep rates this hard: 59% of its users answer it correctly, in 1:34 on average; the middle half of correct answers take 1:06 to 2:12.',
  '[
    {"label": "A", "body": "He asserts that he has examined his letters attentively, even though he has made little progress reading them."},
    {"label": "B", "body": "He suggests that his letters are trifling, even though he is firmly convinced of his significance."},
    {"label": "C", "body": "He appears to neglect his wife''s inquiry, even though he is interested in her opinion."},
    {"label": "D", "body": "He attempts to summarize the news he has received, even though he does not understand what he has read."}]'::jsonb,
  'B', 'Why B is correct: Sir Leicester says that there is "nothing in it" and "nothing whatever," so he treats the letters as unimportant. Just before this, the narrator shows him contemplating "his own greatness" and "his importance to society." He plays down the letters while thinking very highly of himself.

Why the others are wrong
A: Sir Leicester has finished reading his letters. It is Lady Dedlock who has "almost read a page in twenty miles."
C: Sir Leicester answers the question directly, and the text does not say that he wants his wife''s opinion.
D: Sir Leicester gives no summary of any news. Nothing suggests that he failed to understand the letters.',
  'published', 'central_ideas_and_details');

-- Q45 · Wharton's "A Venetian Night's Entertainment"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q45', 'information_and_ideas',
  'The following text is from Edith Wharton''s 1903 short story "A Venetian Night''s Entertainment."

The servant picked up a lantern and signed to Tony to follow her. They climbed a squalid stairway of stone, felt their way along a corridor, and entered a tall vaulted room feebly lit by an oil-lamp hung from the painted ceiling. Tony discerned traces of former splendour in his surroundings, but he had no time to examine them, for a figure started up at his approach and in the dim light he recognized the girl who was the cause of all his troubles.

She sprang toward him with outstretched hands, but as he advanced her face changed and she shrank back abashed.',
  null,
  'Based on the text, how does the girl respond to Tony?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 1:18 on average; the middle half of correct answers take 53s to 1:51.',
  '[
    {"label": "A", "body": "She faces him boldly, even though she remembers that he is normally timid."},
    {"label": "B", "body": "She flees from him, even though he is determined to talk with her."},
    {"label": "C", "body": "She gazes intently at him, even though she fears alerting him to her presence."},
    {"label": "D", "body": "She gravitates to him, even though his own direct response disconcerts her."}]'::jsonb,
  'D', 'Why D is correct: The girl first "sprang toward him with outstretched hands," which shows that she is drawn to Tony. When he "advanced" in return, "her face changed and she shrank back abashed," or embarrassed. This choice covers both the eager movement and the discomfort that follows.

Why the others are wrong
A: The text does not describe Tony as timid or mention any memory of him, and the girl ends up shrinking back.
B: The girl moves toward Tony at first. She then shrinks back, but she does not run away.
C: The girl starts up and springs forward as soon as Tony arrives, so she is not trying to stay unnoticed.',
  'published', 'central_ideas_and_details');

-- Q46 · Poe's "The Purloined Letter"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q46', 'information_and_ideas',
  'The following text is from Edgar Allan Poe''s 1844 short story "The Purloined Letter." In the excerpt that follows, the narrator and his close friend Dupin are discussing a recent police search for the stolen document referenced in the title; the Prefect is a high-ranking official in the police force.

"Yes," said Dupin. "The measures adopted were not only the best of their kind, but carried out to absolute perfection. Had the letter been deposited within the range of their search, these fellows would, beyond a question, have found it."

I merely laughed, but he seemed quite serious in all that he said.

"The measures, then," he continued, "were good in their kind and well executed; their defect lay in their being inapplicable to the case and to the man. A certain set of highly ingenious resources are, with the Prefect, a sort of Procrustean bed, to which he forcibly adapts his designs."',
  null,
  'Based on the text, how does Dupin respond to the narrator''s laughter?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 1:33 on average; the middle half of correct answers take 1:04 to 2:11.',
  '[
    {"label": "A", "body": "He delivers a calm rebuke to the narrator, even though he regards the narrator''s attitude as understandable."},
    {"label": "B", "body": "He begins to criticize the Prefect, even though he is aware that the narrator admires the Prefect''s methods."},
    {"label": "C", "body": "He continues his analysis of recent events, even though the narrator may not be listening seriously."},
    {"label": "D", "body": "He advocates a new method of investigation, even though the narrator finds the same method laughable."}]'::jsonb,
  'C', 'Why C is correct: The narrator "merely laughed," which suggests that he does not take the remark seriously. Dupin, still "quite serious," simply "continued" and went on explaining what was wrong with the police search. He carries on with his analysis despite the laughter.

Why the others are wrong
A: Dupin does not scold the narrator or comment on the laughter at all.
B: Dupin does find fault with the Prefect''s approach, but nothing shows that the narrator admires the Prefect''s methods.
D: Dupin explains why the old measures did not fit the case. He does not propose a new method in this text.',
  'published', 'central_ideas_and_details');

-- Q47 · Orestes and the mourners
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q47', 'information_and_ideas',
  'This text is adapted from Aeschylus''s circa 458 BCE tragedy The Libation-Bearers, here translated from the Greek original by E.D.A. Morshead. Orestes''s father has died, and Orestes himself is in mourning.

ORESTES: What sight is yonder? what this throng
Hitherward coming, by their sable garb
Made manifest as mourners? What hath chanced?
Doth some new sorrow hap within the home?
Or rightly may I deem that they draw near
Bearing libations, such as soothe the ire
Of dead men angered, to my father''s grave?
Nay, such they are indeed; for I descry
Electra mine own sister pacing hither,
In moody grief conspicuous.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 36% of its users answer it correctly, in 1:31 on average; the middle half of correct answers take 59s to 2:11.',
  '[
    {"label": "A", "body": "The mourners at first confuse Orestes but ultimately earn his admiration."},
    {"label": "B", "body": "Orestes feels torn between joining the other mourners and remaining in a state of solitude."},
    {"label": "C", "body": "The presence of the mourners encourages Orestes to fulfill his duties to his father and to his sister."},
    {"label": "D", "body": "Orestes speculates about the purpose of a procession before arriving at a conclusive answer."}]'::jsonb,
  'D', 'Why D is correct: Orestes sees a group approaching and asks a series of questions: has there been "some new sorrow," or are the mourners bringing offerings to his father''s grave? He then settles the matter with "such they are indeed," because he recognizes his sister Electra. The speech moves from guessing to certainty.

Why the others are wrong
A: Orestes is puzzled at first, but he ends by identifying the mourners, not by admiring them.
B: Orestes does not consider whether to join the group. He only tries to work out who they are and why they have come.
C: Orestes mentions his father''s grave and his sister, but he does not speak of any duty that he now intends to carry out.',
  'published', 'central_ideas_and_details');

-- Q48 · Bierce's "The Isle of Pines"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q48', 'information_and_ideas',
  'This text is from Ambrose Bierce''s 1888 short story "The Isle of Pines."

For many years there lived near the town of Gallipolis, Ohio, an old man named Herman Deluse. Very little was known of his history, for he would neither speak of it himself nor suffer others. It was a common belief among his neighbors that he had been a pirate—if upon any better evidence than his collection of boarding pikes, cutlasses, and ancient flintlock pistols, no one knew. He lived entirely alone in a small house of four rooms, falling rapidly into decay and never repaired further than was required by the weather.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 84% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 42s to 1:29.',
  '[
    {"label": "A", "body": "Herman distrusts his neighbors due to a series of misunderstandings."},
    {"label": "B", "body": "Herman''s adventurous early life contrasts sharply with his dreary old age."},
    {"label": "C", "body": "Herman''s habits have led others to see him as a dangerous presence."},
    {"label": "D", "body": "Herman is a source of mystery and speculation due to some of his tendencies."}]'::jsonb,
  'D', 'Why D is correct: Herman refuses to talk about his history, lives "entirely alone," and keeps a collection of old weapons. As a result, "very little was known" about him, and his neighbors guess that "he had been a pirate." His habits make him a mystery that people speculate about.

Why the others are wrong
A: Herman keeps his past to himself, but the text mentions no misunderstandings with his neighbors.
B: The pirate story is only "a common belief," so the text does not establish that Herman had an adventurous early life.
C: The neighbors think that Herman was once a pirate. The text does not say that they fear him now.',
  'published', 'central_ideas_and_details');

-- Q49 · Dos Passos's Manhattan Transfer
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q49', 'information_and_ideas',
  'This text is adapted from John Dos Passos''s 1925 novel Manhattan Transfer. Here, a real estate agent based in New York City is speaking to Mr. Perry, a potential client.

"I don''t mind telling you, Mr. Perry, it''s an opportunity not to be missed. You know the old saying sir . . . opportunity knocks but once on a young man''s door. In six months I can virtually guarantee that these lots will have doubled in value. Now that we are a part of New York, the second city in the world, sir, don''t forget that . . . Why the time will come, and I firmly believe that you and I will see it, when bridge after bridge spanning the East River have made Long Island and Manhattan one, when the Borough of Queens will be as much the heart and throbbing center of the great metropolis as is Astor Place today."',
  null,
  'Based on the text, what does the real estate agent believe about New York City?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 47s to 1:37.',
  '[
    {"label": "A", "body": "Bridge building and similar projects will make New York City unrecognizable in a short time."},
    {"label": "B", "body": "Rising real estate costs will lead to fewer opportunities within a few years."},
    {"label": "C", "body": "New York City is not the only major metropolis that offers desirable conditions for investors."},
    {"label": "D", "body": "The city is likely to prosper and change during Mr. Perry''s lifetime."}]'::jsonb,
  'D', 'Why D is correct: The agent predicts that new bridges will join Long Island and Manhattan and that Queens will become a "heart and throbbing center" of the city. That is both change and prosperity. The agent also says that "you and I will see it," which places these events within Mr. Perry''s lifetime.

Why the others are wrong
A: The agent expects bridges to change the city but gives no short time limit for this, and never says that the city will be unrecognizable. The "six months" refers only to the value of the lots.
B: The agent expects the lots to gain value and presents this as a reason to buy. A shortage of later opportunities caused by rising costs is not mentioned.
C: The agent calls New York "the second city in the world" but does not discuss investing anywhere else.',
  'published', 'central_ideas_and_details');

-- Q50 · Lignin and transparent wood
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q50', 'information_and_ideas',
  'Constituting nearly 20 to 30 percent of most woods, lignin imparts a combination of suppleness and durability to tree limbs while accounting for extant trees'' characteristic brown, tan, and yellow colorations. Various research projects have successfully removed lignin from pieces of wood to achieve transparency. In 2016, Yuanyuan Li, Qiliang Fu, et al. announced the development of engineered wood that achieved light transmittance of up to 85 percent and could see future applications in solar panels. Further breakthroughs, notably those by Ruiyu Mi, Tian Li, Daniel Dalgo, et al. (2019) and by a group of researchers at the University of Maryland (2022), yielded transparent wood, with lignin removal playing a key role in the latter project.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 43% of its users answer it correctly, in 1:36 on average; the middle half of correct answers take 1:06 to 2:14.',
  '[
    {"label": "A", "body": "Transparent wood is feasible, and the removal of lignin appears to facilitate the production of wood of this sort."},
    {"label": "B", "body": "Multiple research projects have resulted in the development of transparent wood through the removal of progressively greater quantities of lignin from one project to the next."},
    {"label": "C", "body": "Removing lignin from wood results in a transparent product that may have practical uses despite a 20 to 30 percent reduction in flexibility."},
    {"label": "D", "body": "Research into lignin has changed its focus from overarching analysis of lignin''s core properties to considerations of how lignin-free wood can be produced, as seen in multiple relatively recent projects."}]'::jsonb,
  'A', 'Why A is correct: The text says that research projects "have successfully removed lignin from pieces of wood to achieve transparency" and then gives examples from 2016, 2019, and 2022. The examples show that transparent wood can be made, and the text links it to taking out lignin.

Why the others are wrong
B: Several projects are listed, but the text never compares how much lignin each one removed.
C: The figure of 20 to 30 percent is the share of lignin in most woods. The text does not measure any loss of flexibility.
D: The text describes lignin''s properties as background. It does not say that researchers used to study those properties and then changed their focus.',
  'published', 'central_ideas_and_details');

-- Q51 · Rossetti's first day
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q51', 'information_and_ideas',
  'This text is adapted from Christina Rossetti''s 1881 poem "I Wish I Could Remember That First Day."

If only I could recollect it, such
A day of days! I let it come and go
As traceless as a thaw of bygone snow;
It seemed to mean so little, meant so much;
If only now I could recall that touch,
First touch of hand in hand—Did one but know!',
  null,
  'Based on the text, how does the day recollected by the speaker resemble snow?',
  'easy', 'OnePrep rates this easy: 67% of its users answer it correctly, in 54s on average; the middle half of correct answers take 32s to 1:24.',
  '[
    {"label": "A", "body": "It proves impossible to describe except through comparison."},
    {"label": "B", "body": "It leaves a fleeting impression."},
    {"label": "C", "body": "It reduces the speaker to temporary speechlessness."},
    {"label": "D", "body": "It suggests the beauty of solitude."}]'::jsonb,
  'B', 'Why B is correct: The speaker let the day "come and go / As traceless as a thaw of bygone snow." Snow that has melted leaves nothing behind, and the speaker likewise cannot recall the day. Both make an impression that quickly disappears.

Why the others are wrong
A: The speaker uses a comparison, but the point of it is that the day left no trace, not that it cannot be described in any other way.
C: The speaker has trouble remembering, not speaking.
D: The day included a "first touch of hand in hand," so the speaker was with another person.',
  'published', 'central_ideas_and_details');

-- Q52 · McKay's "Morning Joy"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q52', 'information_and_ideas',
  'This text is adapted from Claude McKay''s 1922 poem "Morning Joy."

I drew the shades far down, crept into bed;
Hearing the cold wind moaning overhead
Through the sad pines, my soul, catching its pain,
Went sorrowing with it across the plain.
At dawn, behold! the pall of night was gone,
Save where a few shrubs melancholy, lone,
Detained a fragile shadow. Golden-lipped
The laughing grasses heaven''s sweet wine sipped.',
  null,
  'What is the main idea of the text?',
  'easy', 'OnePrep rates this easy: 57% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 42s to 1:35.',
  '[
    {"label": "A", "body": "Dreaming helps the speaker to escape from sad realities."},
    {"label": "B", "body": "Waking up is an upsetting but rewarding process for the speaker."},
    {"label": "C", "body": "The speaker''s dreams remind the speaker of events from the distant past."},
    {"label": "D", "body": "The speaker awakens feeling refreshed after a dreary night."}]'::jsonb,
  'D', 'Why D is correct: At night the wind is "moaning," the pines are "sad," and the speaker''s soul goes "sorrowing." At dawn the mood changes: "behold! the pall of night was gone," and the grasses are "laughing." The speaker greets the morning with new cheer after a gloomy night.

Why the others are wrong
A: The speaker''s night is full of sorrow, so it is no escape from sadness. Relief comes with the dawn.
B: The morning is described with delight. Nothing about waking up is upsetting.
C: The text does not mention the distant past. It describes one night and the morning after it.',
  'published', 'central_ideas_and_details');

-- Q53 · The city of Aten
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q53', 'information_and_ideas',
  'When a team of archaeologists excavated the ancient Egyptian city of Aten in 2021, they uncovered a site dated to one of Egypt''s periods of greatest prosperity. Egyptologists, however, are also convinced that the study of day-to-day life in ancient Egypt will be enriched by some of the finds at Aten. The team that uncovered Aten released a statement calling attention to "rooms filled with tools of daily life" as among the notable and well-preserved finds in the city. Ovens, pottery, and molds for making amulets have been unearthed, as have ornaments belonging to Aten''s elite.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 53s to 1:50.',
  '[
    {"label": "A", "body": "Recent archaeological finds at Aten have changed Egyptologists'' understanding of the sources of ancient Egypt''s prosperity."},
    {"label": "B", "body": "Egyptologists are particularly interested in the ornaments and other elite items uncovered at Aten."},
    {"label": "C", "body": "The tools and implements discovered at Aten can help archaeologists to understand how ancient Egyptians maintained and preserved everyday goods."},
    {"label": "D", "body": "The excavation of Aten may offer new insights about craft production and everyday activities in ancient Egypt."}]'::jsonb,
  'D', 'Why D is correct: The text says that finds at Aten will enrich "the study of day-to-day life in ancient Egypt." The examples fit this: ovens, pottery, and "tools of daily life" point to everyday activities, and molds for making amulets point to craft production.

Why the others are wrong
A: The site dates to a prosperous period, but the text does not say what caused that prosperity or that anyone''s view of it has changed.
B: Ornaments of the elite are mentioned last, as one kind of find. The emphasis is on daily life.
C: "Well-preserved" describes the condition of the finds. The text does not discuss how Egyptians looked after their goods.',
  'published', 'central_ideas_and_details');

-- Q54 · Fabergé's Imperial Easter Eggs
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q54', 'information_and_ideas',
  'The original House of Fabergé was a jewelry company founded by Gustav Fabergé in 1842 in Imperial St. Petersburg. In 1885, Russian Emperor Alexander III commissioned a jeweled egg from Fabergé as an Easter gift for his wife, Empress Maria Feodorovna. The royal family was so pleased that an additional nine eggs were produced during the reign of Alexander III; later, Alexander''s son Nicholas II had forty more of the precious eggs made. Fabergé jewelers produced two of them nearly every year, one for Nicholas'' mother and one for his wife Alexandra, ultimately creating a 50-egg grouping known as the "Imperial Easter Eggs."',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 52s on average; the middle half of correct answers take 29s to 1:21.',
  '[
    {"label": "A", "body": "Alexander III led an extravagant lifestyle, though Nicholas II was a more influential emperor."},
    {"label": "B", "body": "Russia''s royal family commissioned a distinctive set of items from the House of Fabergé."},
    {"label": "C", "body": "Fabergé jewelers collaborated with Nicholas II to produce a variety of luxury objects."},
    {"label": "D", "body": "The House of Fabergé was founded with the financial backing of the Russian royal family."}]'::jsonb,
  'B', 'Why B is correct: The text follows one group of objects from the first egg ordered by Alexander III to the forty ordered by Nicholas II. Together they form "a 50-egg grouping" with its own name. That is a distinctive set of items commissioned by the royal family.

Why the others are wrong
A: The text says only that both emperors ordered eggs. It does not discuss how Alexander III lived or compare the influence of the two rulers.
C: The text is about one type of object, jeweled eggs, not a variety. It also leaves out Alexander III, who began the tradition.
D: Gustav Fabergé founded the company in 1842, decades before the first egg was ordered. The text does not say that the royal family paid for its founding.',
  'published', 'central_ideas_and_details');

-- Q55 · Hardy's The Mayor of Casterbridge
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q55', 'information_and_ideas',
  'The following text is from Thomas Hardy''s 1886 novel The Mayor of Casterbridge. Henchard, the Mayor of the title, has just concluded a meeting with Donald Farfrae, a young advisor who wants to arrange a town celebration in Casterbridge.

When his manager had gone about the business Henchard was fired with emulation. It certainly had been very remiss of him, as Mayor, he thought, to call no meeting before this, to discuss what should be done on this holiday. But Farfrae had been so quick in his movements as to give old-fashioned people in authority no chance of the initiative. However, it was not too late; and on second thoughts he determined to take upon his own shoulders the responsibility of organizing some amusements, if the other Councilmen would leave the matter in his hands.',
  null,
  'According to the text, what is true about Farfrae?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 51s to 1:49.',
  '[
    {"label": "A", "body": "He is more forward-thinking than other town leaders."},
    {"label": "B", "body": "He proves to be less practical than Henchard."},
    {"label": "C", "body": "He obeys Henchard in order to win the mayor''s approval."},
    {"label": "D", "body": "He works secretly in order to upstage the Councilmen."}]'::jsonb,
  'A', 'Why A is correct: Farfrae was "so quick in his movements" that he gave "old-fashioned people in authority no chance of the initiative." He planned for the holiday before the town''s leaders had even called a meeting. That makes him more forward-thinking than they are.

Why the others are wrong
B: Farfrae is the one who has already begun to arrange something, while Henchard regrets having done nothing. The text does not call Farfrae impractical.
C: The plan is Farfrae''s own idea. The text does not show him following orders or trying to please the mayor.
D: Farfrae has just met with Henchard about the celebration, so the plan is no secret. No wish to upstage anyone is mentioned.',
  'published', 'central_ideas_and_details');

-- Q56 · The Barnum Effect
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q56', 'information_and_ideas',
  'Variously known as the "Barnum Effect" and the "Forer Effect," the phenomenon of individuals accepting broad, generic statements as directly applicable to their personalities, tastes, and circumstances has been meticulously documented. Granted, intuition concerning human traits played a role in the formulation of the "Effect," which derives one of its monikers from entertainer and circus owner P.T. Barnum—famous for convincing audiences that a broad showcase could have "something for everyone." Bertram Forer, though, was a psychologist who—in a memorable 1948 experiment—reported the ease with which participants believe that sweeping, interchangeable statements are in fact highly personalized character descriptions.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 54% of its users answer it correctly, in 1:47 on average; the middle half of correct answers take 1:14 to 2:31.',
  '[
    {"label": "A", "body": "Over time, increasingly fastidious documentation of tendencies involving generic statements has caused psychologists to revise their understanding of the \"Barnum Effect.\""},
    {"label": "B", "body": "As demonstrated by Forer''s research, participants aware of the phenomenon dubbed the \"Barnum Effect\" prove just as likely to relate generic statements to themselves as participants uninformed of the effect''s prevalence would."},
    {"label": "C", "body": "Forer''s research provided corroborating evidence of the so-called \"Barnum Effect,\" a predisposition to endorse generic statements."},
    {"label": "D", "body": "A tendency that has in different contexts been dubbed the \"Barnum Effect\" and the \"Forer Effect\" proves consistently detrimental to individuals."}]'::jsonb,
  'C', 'Why C is correct: The text defines the effect as accepting "broad, generic statements" as personally accurate and says that it has been "meticulously documented." It grants that intuition played a part in the idea, then turns to Forer, whose 1948 experiment showed how easily people make this mistake. His research therefore supports the existence of the effect.

Why the others are wrong
A: The text says that the effect has been carefully documented, but not that psychologists changed their understanding of it.
B: The text never compares participants who knew about the effect with participants who did not.
D: The text describes a mistaken belief but does not say that it harms the people who hold it.',
  'published', 'central_ideas_and_details');

-- Q57 · The invisible gorilla
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q57', 'information_and_ideas',
  'In 1999, researchers performed a seminal experiment in psychology and perception. Participants were given seemingly simple tasks: watch two teams, one in black shirts and one in white, play basketball and count the number of times members of the white team passed the ball. Most participants were so set on the task that they did not notice the intrusion of a person in a gorilla costume. So originated the "invisible gorilla"—a phrase that captures how keen attention can result in strange oversights, a phenomenon that original researchers Christopher Chabris and Daniel Simons further explained in the book The Invisible Gorilla.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 85% of its users answer it correctly, in 59s on average; the middle half of correct answers take 44s to 1:21.',
  '[
    {"label": "A", "body": "The \"invisible gorilla\" experiment revealed an aspect of cognition that Chabris and Simons continued to publicize."},
    {"label": "B", "body": "Chabris and Simons discovered that the \"invisible gorilla\" phenomenon emerges mostly in high-pressure situations."},
    {"label": "C", "body": "The \"invisible gorilla\" phenomenon continues to be underestimated among psychologists."},
    {"label": "D", "body": "Chabris and Simons''s \"invisible gorilla\" project diagnosed an important misinterpretation."}]'::jsonb,
  'A', 'Why A is correct: The experiment showed "how keen attention can result in strange oversights," which is an aspect of cognition. Chabris and Simons then "further explained" it in a book, so they went on bringing it to the public. This choice covers both the finding and what the researchers did with it.

Why the others are wrong
B: The participants only counted passes in a basketball game. The text calls the tasks "seemingly simple" and does not mention pressure.
C: The text calls the experiment "seminal" and does not say that psychologists underestimate its result.
D: The participants failed to notice something. They did not misinterpret what they saw.',
  'published', 'central_ideas_and_details');

-- Q58 · Dickinson's "The Lost Thought"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q58', 'information_and_ideas',
  'This text is adapted from Emily Dickinson''s 1864 poem "The Lost Thought."

I felt a clearing in my mind
As if my brain had split;
I tried to match it, seam by seam,
But could not make them fit.

The thought behind I strove to join
Unto the thought before,
But sequence ravelled out of reach
Like balls upon a floor.',
  null,
  'What is the main idea of the text?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 52s on average; the middle half of correct answers take 34s to 1:21.',
  '[
    {"label": "A", "body": "The speaker regards the breakdown of logic as fundamentally liberating."},
    {"label": "B", "body": "The speaker''s attempts to think coherently prove unsuccessful."},
    {"label": "C", "body": "The speaker arrives at self-discovery by questioning assumptions."},
    {"label": "D", "body": "The speaker''s creativity becomes counterproductive."}]'::jsonb,
  'B', 'Why B is correct: The speaker tries to match the two halves of a mind that seems to have "split" but "could not make them fit." The speaker then "strove to join" one thought to the next, but the "sequence ravelled out of reach." Both stanzas describe an effort to connect thoughts that ends in failure.

Why the others are wrong
A: The speaker struggles to repair the split, so the breakdown is not welcomed as a kind of freedom.
C: The speaker makes no discovery and questions no assumptions. The poem ends with the thoughts still out of reach.
D: The poem is about connecting thoughts in order. It does not mention creative work.',
  'published', 'central_ideas_and_details');

-- Q59 · Orwell on mixed metaphors
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q59', 'information_and_ideas',
  'Mixed metaphors involve taking two figurative images ("time flies," "faster than a bullet train") and combining them in a single, often awkward or illogical, metaphorical phrase ("time flies faster than a bullet train"). Some commentary, notably George Orwell''s analysis in the 1946 essay "Politics and the English Language," construes mixed metaphors as symptomatic of lazy thinking that can lead to social and political dysfunction. It is nonetheless possible that Orwell''s case is overstated: the mixed metaphors that appear in popular song lyrics can evoke silly mental images but hardly seem like omens of societal decline.',
  null,
  'According to the text, how does "Politics and the English Language" characterize mixed metaphors?',
  'medium', 'OnePrep rates this medium: 59% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:35.',
  '[
    {"label": "A", "body": "As most appropriate in popular song lyrics"},
    {"label": "B", "body": "As unworthy of the attention of social and political commentators"},
    {"label": "C", "body": "As potentially harmful to society at large"},
    {"label": "D", "body": "As ridiculous but ultimately nonthreatening"}]'::jsonb,
  'C', 'Why C is correct: According to the text, Orwell''s essay treats mixed metaphors as a sign of "lazy thinking that can lead to social and political dysfunction." In the essay''s view, then, they are connected with harm to society as a whole.

Why the others are wrong
A: Song lyrics are the text''s own example, used to question Orwell''s view. They are not presented as part of Orwell''s essay.
B: Orwell was commenting on society and politics and chose to discuss mixed metaphors, so the essay treats them as worth attention.
D: This is closer to the view of the text''s author, who finds some mixed metaphors "silly" but not a sign of decline. The question asks about Orwell''s essay.',
  'published', 'central_ideas_and_details');

-- Q60 · Keller's The Banner of the Upright Seven
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q60', 'information_and_ideas',
  'This text is adapted from Gottfried Keller''s 1860 novella The Banner of the Upright Seven.

Kaspar Hediger, master tailor of Zurich, had reached the age at which an industrious craftsman begins to allow himself a brief hour of rest after dinner. So it happened that one beautiful March day he was sitting not in his manual but in his mental workshop, a small, separate room which for years he had reserved for himself. He was glad that the weather was warm enough for him to occupy it again.',
  null,
  'Which choice best states the main idea of the passage?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 42s to 1:29.',
  '[
    {"label": "A", "body": "Kaspar has earned respect as a result of his recent intellectual pursuits."},
    {"label": "B", "body": "Kaspar is a dedicated worker who nonetheless values repose and reflection."},
    {"label": "C", "body": "Kaspar''s professional and intellectual efforts both flourish when the weather grows warmer."},
    {"label": "D", "body": "Kaspar''s reputation for hard work could be undermined by his new habits."}]'::jsonb,
  'B', 'Why B is correct: Kaspar is a "master tailor" and is described as "an industrious craftsman," so he works hard. He also allows himself "a brief hour of rest" and is "glad" to sit in his "mental workshop," a private room for thinking. The passage shows both sides of him.

Why the others are wrong
A: The passage does not say what other people think of Kaspar, and he has kept the room "for years," so his interest is not recent.
C: Warmer weather lets Kaspar use his room again. The passage does not say that his tailoring improves too.
D: The passage presents an hour of rest as normal for a craftsman of Kaspar''s age. Nothing suggests that it threatens his reputation.',
  'published', 'central_ideas_and_details');

-- Q61 · Hercules and Jove
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q61', 'information_and_ideas',
  'This text is adapted from the ancient Roman drama Hercules Oetaeus, traditionally attributed to Seneca. The hero Hercules is here addressing the Roman god Jove, who is also Hercules''s father.

Now let thy thunders rest; for treacherous kings
And savage tyrants are in ruin laid.
Whatever merited thy blasting darts
Have I o''erthrown and crushed. But, father, why
Is heaven still denied to me, thy son?
For surely have I ever shown myself
A worthy child of Jove, and Juno''s self,
My hard task-mistress, testifies to this,
That I am born of thee. Why dost thou still
Contrive delays? Am I thy cause of fear?',
  null,
  'What does the text suggest about Hercules''s relationship with Jove?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 45s to 1:34.',
  '[
    {"label": "A", "body": "Since contact with Jove has led to conflict, Hercules must become more independent."},
    {"label": "B", "body": "Hercules is frustrated because he feels that his deeds are sufficient to earn Jove''s approval."},
    {"label": "C", "body": "Hercules hopes that Juno will intervene with Jove to bring an end to Hercules''s own tasks."},
    {"label": "D", "body": "Due to his frustrations, Hercules sees Jove as comparable to an earthly tyrant."}]'::jsonb,
  'B', 'Why B is correct: Hercules lists what he has done: he has "o''erthrown and crushed" tyrants and has always been "a worthy child of Jove." He then asks why heaven is "still denied" to him and why Jove continues to "contrive delays." He believes that he has earned his place and is frustrated that Jove has not granted it.

Why the others are wrong
A: Hercules wants to join his father in heaven, not to become more independent of him.
C: Hercules mentions Juno only as a witness that he is Jove''s son. He does not ask her to step in.
D: The "savage tyrants" are the enemies that Hercules has defeated. He never compares Jove to them.',
  'published', 'central_ideas_and_details');

-- Q62 · Henry Louis Gates Jr. on television
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q62', 'information_and_ideas',
  'Henry Louis Gates Jr. may be best known for his writings on African-American history, yet this Harvard University professor also boasts an impressive roster of television involvements and appearances—often offshoots of his academic interests. Gates recently served as an executive producer on nonfiction series such as Africa''s Great Civilizations and Black History in Two Minutes. He also enjoyed a cameo on the television drama Watchmen, a series praised for its unconventional yet thoughtful responses to Black history.',
  null,
  'According to the text, how is Watchmen connected to Gates''s interests?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:33.',
  '[
    {"label": "A", "body": "It is one of several series to feature Gates as an executive producer."},
    {"label": "B", "body": "It addresses Gates''s specialty, Black history."},
    {"label": "C", "body": "It reproduces specific portions of Gates''s writings."},
    {"label": "D", "body": "It is the third television series to include a cameo from Gates."}]'::jsonb,
  'B', 'Why B is correct: The text says that Gates is known for "writings on African-American history" and that Watchmen was praised for its "thoughtful responses to Black history." The series deals with the subject that Gates specializes in.

Why the others are wrong
A: Gates was an executive producer on the two nonfiction series. For Watchmen, the text mentions only a cameo.
C: The text does not say that Watchmen used anything Gates wrote.
D: Watchmen is the third series named, but the text does not count Gates''s cameos. The other two series are listed for his work as a producer.',
  'published', 'central_ideas_and_details');

-- Q63 · Shakespeare's popular audience
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q63', 'information_and_ideas',
  'By a few different standards, scholars have classified Shakespeare''s plays as popular—not "elite" or restricted—entertainment as first performed in the late 1500s and early 1600s. Every week, performances at London''s theaters, Shakespeare''s among them, were attended by roughly 15,000 people, according to Douglas Trevor of the University of Iowa; the total population of London, in Shakespeare''s era, was approximately 200,000 people. This information alone would make the case for Shakespearean theater as a popular success, but close readers have further noted moments of lighthearted humor and musical spectacle that would, most likely, expand the mass appeal of Shakespeare compositions.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 46s to 1:32.',
  '[
    {"label": "A", "body": "Shakespeare''s popularity is best explained by the humorous features of his plays."},
    {"label": "B", "body": "The idea that Shakespeare had an \"elite\" audience was once popular among scholars."},
    {"label": "C", "body": "Statistics and literary traits indicate the popularity of Shakespeare''s plays."},
    {"label": "D", "body": "Trevor''s recent scholarship has increased Shakespeare''s popularity."}]'::jsonb,
  'C', 'Why C is correct: The text supports the claim that Shakespeare''s plays were "popular" entertainment in two ways. First it gives statistics: about 15,000 weekly theatergoers in a city of about 200,000. Then it points to features of the plays, "lighthearted humor and musical spectacle." This choice includes both kinds of evidence.

Why the others are wrong
A: Humor is one of two literary features mentioned, and it is added to the attendance figures. The text does not call it the best explanation.
B: The text says that scholars have classed the plays as popular, "not ''elite''." It does not say that they once believed the opposite.
D: Trevor is cited for an attendance figure from Shakespeare''s own time. The text does not say that Trevor''s work affected how popular Shakespeare is.',
  'published', 'central_ideas_and_details');

-- Q64 · The assertoric nod
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q64', 'information_and_ideas',
  'Does a nod ever signify much more than basic assent? A growing body of research, which includes two studies published in 2025 by collaborators Ruey-Jiuan (Regina) Wu and John Heritage, maintains that nods can be subtle cues to the decisive or authoritative position assumed by an interlocutor under certain circumstances. Significant, here, is the gesture known as an "assertoric nod," which Wu and Heritage have studied in dialogue-based contexts and trace to a person delivering a declaration. Coinciding with a point of emphasis in such a speaker''s assertion, an assertoric nod becomes a way of conveying confidence in the epistemic primacy, or "rightness," of a statement.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 73% of its users answer it correctly, in 1:20 on average; the middle half of correct answers take 56s to 1:55.',
  '[
    {"label": "A", "body": "Wu and Heritage''s research indicates that some nods convey authority within conversation settings."},
    {"label": "B", "body": "In contrast to other forms of nodding, assertoric nods occur within the context of dialogue and are used primarily by those who are debating an issue."},
    {"label": "C", "body": "As indicated by Wu and Heritage''s research, assertoric nods convey authority even when these nods remain unnoticed."},
    {"label": "D", "body": "Though once misunderstood, assertoric nods have now been extensively documented."}]'::jsonb,
  'A', 'Why A is correct: The text asks whether a nod can mean more than agreement and answers with research by Wu and Heritage. They find that nods can signal a "decisive or authoritative position" and that the "assertoric nod," studied in dialogue, shows confidence that a statement is right. In short, some nods convey authority in conversation.

Why the others are wrong
B: The text does not say that other nods occur outside dialogue, and it links assertoric nods to people making declarations, not mainly to people in a debate.
C: The text calls nods "subtle cues" but does not discuss what happens when nobody notices them.
D: The text does not say that assertoric nods were once misunderstood. It describes a "growing body of research," not extensive documentation of this one gesture.',
  'published', 'central_ideas_and_details');

-- Q65 · The origins of Mount Rushmore
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q65', 'information_and_ideas',
  'In the early 1920s, Doane Robinson determined that large-scale carvings would attract tourists to his home state of South Dakota. He contacted monument sculptor Gutzon Borglum, who came to South Dakota several times and, in 1925, found the sheer rock surface of Mount Rushmore to be a suitable site. Initially, Robinson wanted the sculpture to feature Western heroes like Buffalo Bill Cody; however, Borglum convinced Robinson that American presidents would have far more appeal. The Mount Rushmore attraction was born, though it was Robinson who alone would be known as "the Father of Mount Rushmore."',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 55s on average; the middle half of correct answers take 32s to 1:27.',
  '[
    {"label": "A", "body": "Mount Rushmore once featured Western heroes alongside American presidents."},
    {"label": "B", "body": "Borglum has become more famous than Robinson since the 1920s."},
    {"label": "C", "body": "The Mount Rushmore carvings led to frequent conflict between Robinson and Borglum."},
    {"label": "D", "body": "Robinson and Borglum both contributed to the Mount Rushmore project."}]'::jsonb,
  'D', 'Why D is correct: Robinson had the idea of using large carvings to attract tourists and contacted Borglum. Borglum then chose the site and persuaded Robinson to feature presidents. The text describes what each of them added to the project.

Why the others are wrong
A: Western heroes were only Robinson''s first idea. Borglum talked him out of it, so they were never carved there.
B: The text does not compare how famous the two became, and it is Robinson who is called "the Father of Mount Rushmore."
C: The two had different ideas about the subject, but Borglum "convinced" Robinson. The text does not describe frequent conflict.',
  'published', 'central_ideas_and_details');

-- Q66 · Austen's Sense and Sensibility
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q66', 'information_and_ideas',
  'The following text is from Jane Austen''s 1811 novel Sense and Sensibility.

Lady Middleton was not more than six or seven and twenty; her face was handsome, her figure tall and striking, and her address graceful. Her manners had all the elegance which her husband''s wanted. But they would have been improved by some share of his frankness and warmth; and her visit was long enough to detract something from their first admiration, by shewing that, though perfectly well-bred, she was reserved, cold, and had nothing to say for herself beyond the most common-place inquiry or remark.',
  null,
  'According to the text, what is true about Sir John Middleton?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 48s to 1:51.',
  '[
    {"label": "A", "body": "He is much more popular than Lady Middleton."},
    {"label": "B", "body": "He and his wife do not have the same virtues."},
    {"label": "C", "body": "He is on extremely poor terms with Lady Middleton."},
    {"label": "D", "body": "He has trouble winning the admiration of new acquaintances."}]'::jsonb,
  'B', 'Why B is correct: Lady Middleton''s manners have "all the elegance which her husband''s wanted," where "wanted" means "lacked." In turn, her manners need "some share of his frankness and warmth." She is elegant and he is warm and open, so each has good qualities that the other is missing.

Why the others are wrong
A: The text compares their manners. It does not say how many people like each of them.
C: The text describes how the couple differ, not how they get along with each other.
D: It is Lady Middleton who loses some of the "first admiration" during her visit. The text does not say this of Sir John.',
  'published', 'central_ideas_and_details');

-- Q67 · Crawford's "Malcolm's Katie"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q67', 'information_and_ideas',
  'This text is adapted from Isabella Valancy Crawford''s 1884 poem "Malcolm''s Katie: A Love Story."

Ah, ev''ry blossom hath a tale
With silent grace to tell,
From rose that reddens to the gale
To modest heather bell;
But O, the flow''r in ev''ry heart
That finds a sacred spot
To bloom, with azure leaves apart,
Is the "Forget-me-not!"',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 63% of its users answer it correctly, in 57s on average; the middle half of correct answers take 38s to 1:25.',
  '[
    {"label": "A", "body": "Roses, heather bells, and Forget-me-nots are found in many of the same gardens."},
    {"label": "B", "body": "Despite its popularity, the Forget-me-not is confused with lesser-known flowers."},
    {"label": "C", "body": "There are many flowers that have complicated histories, including the Forget-me-not."},
    {"label": "D", "body": "The Forget-me-not has greater emotional appeal than other flowers do."}]'::jsonb,
  'D', 'Why D is correct: The speaker grants that "ev''ry blossom hath a tale," then turns with "But O" to the one flower that "finds a sacred spot" in "ev''ry heart." That flower is the Forget-me-not, so it touches people more deeply than the rose or the heather bell.

Why the others are wrong
A: The three flowers are named to compare them. The text says nothing about where they grow.
B: The speaker sets the Forget-me-not apart from other flowers and does not mention anyone confusing them.
C: A "tale" told "with silent grace" is not a complicated history, and this choice misses the special place given to the Forget-me-not.',
  'published', 'central_ideas_and_details');

-- Q68 · Ford's The Good Soldier
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q68', 'information_and_ideas',
  'This text is from Ford Madox Ford''s 1915 novel The Good Soldier. The narrator describes his wife Florence and a few circumstances of their initial contact.

Florence''s aunts used to say that I must be the laziest man in Philadelphia. They had never been to Philadelphia and they had the New England conscience. You see, the first thing they said to me when I called in on Florence in the little ancient, colonial, wooden house beneath the high, thin-leaved elms—the first question they asked me was not how I did but what did I do. And I did nothing. I suppose I ought to have done something, but I didn''t see any call to do it.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 53% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 45s to 1:35.',
  '[
    {"label": "A", "body": "The narrator knows that other people see him as lazy."},
    {"label": "B", "body": "The narrator blames his upbringing for his bad habits."},
    {"label": "C", "body": "The narrator faults Florence''s aunts for being needlessly critical."},
    {"label": "D", "body": "The narrator hopes to improve his situation in life."}]'::jsonb,
  'A', 'Why A is correct: The narrator reports that Florence''s aunts called him "the laziest man in Philadelphia" and explains why: they asked what he did, and he "did nothing." The passage shows that he is well aware of how others view him.

Why the others are wrong
B: The narrator does not mention his upbringing or blame anything for his habits.
C: The narrator describes the aunts'' "New England conscience" but does not call them unfair. He even admits that he "ought to have done something."
D: The narrator "didn''t see any call" to do anything, so he shows no wish to change his life.',
  'published', 'central_ideas_and_details');

-- Q69 · Harte's "The Indiscretion of Elsbeth"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q69', 'information_and_ideas',
  'The following text is from Bret Harte''s short story "The Indiscretion of Elsbeth," collected in 1896. In this passage, an American tourist has lost his way while walking through a city in Germany and is trying to return to his hotel.

This [area] had something of a public look, which suggested that his intrusion might be at least a pardonable trespass, and he relied, like most strangers, on the exonerating quality of a stranger''s ignorance. The park lay in the direction he wished to go, and yet it struck him as singular that a park of such extent should be still allowed to occupy such valuable urban space. Indeed, its length seemed to be illimitable as he wandered on, until he became conscious that he must have again lost his way, and he diverged toward the only boundary, a high, thickset hedge to the right, whose line he had been following.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 43% of its users answer it correctly, in 1:26 on average; the middle half of correct answers take 1:01 to 2:00.',
  '[
    {"label": "A", "body": "The tourist has discovered a vast yet empty portion of the city."},
    {"label": "B", "body": "The city that the tourist visits is modern yet badly maintained."},
    {"label": "C", "body": "The tourist''s strategies for retracing his steps are purposeful yet illogical."},
    {"label": "D", "body": "The tourist finds a specific urban area beautiful yet menacing."}]'::jsonb,
  'A', 'Why A is correct: The tourist is struck by "a park of such extent" in the middle of a city, and its length seems "illimitable," or endless. It is open land on "valuable urban space," with a hedge as its "only boundary," and the tourist meets no one as he wanders. The passage centers on this large, empty area.

Why the others are wrong
B: The passage describes one park. It does not say that the city is modern or that anything is in poor condition.
C: Walking toward the hotel and following a hedge are sensible choices. The tourist gets lost, but nothing suggests that his choices are illogical.
D: The tourist finds the size of the park "singular," or strange. He does not describe it as beautiful or feel threatened by it.',
  'published', 'central_ideas_and_details');

-- Q70 · Gaskell's Mary Barton
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q70', 'information_and_ideas',
  'The following text is from Elizabeth Gaskell''s 1848 novel Mary Barton. In this passage, Mary and her father are responding to the death of Mary''s mother.

Between the father and the daughter there existed in full force that mysterious bond which unites those who have been loved by one who is now dead and gone. While he was harsh and silent to others, he humoured Mary with tender love; she had more of her own way than is common in any rank with girls of her age. Part of this was the necessity of the case, for, of course, all the money went through her hands, and the household arrangements were guided by her will and pleasure.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 58s on average; the middle half of correct answers take 38s to 1:26.',
  '[
    {"label": "A", "body": "Mary and her father have incompatible personalities."},
    {"label": "B", "body": "Mary feels paralyzed by a recent loss."},
    {"label": "C", "body": "Mary''s father responds to Mary with trust and affection."},
    {"label": "D", "body": "Mary is isolated from her peers."}]'::jsonb,
  'C', 'Why C is correct: The text says that Mary''s father "humoured Mary with tender love," which shows affection. He also lets "all the money" go "through her hands" and lets her direct the household, which shows trust. Both details describe how he treats her after her mother''s death.

Why the others are wrong
A: The two share a "mysterious bond," so the text shows closeness, not incompatibility.
B: Mary manages the money and the household, so the loss has not left her unable to act.
D: Mary is compared with other "girls of her age," but only to show how much freedom she has. The text does not say that she is cut off from them.',
  'published', 'central_ideas_and_details');

-- Q71 · Sigourney's "The Western Emigrant"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q71', 'information_and_ideas',
  'This text is from Lydia Huntley Sigourney''s poem "The Western Emigrant," included in an 1849 collection. The poem depicts a man who has relocated from New England to the American Midwest with his wife and children.

An axe rang sharply ''mid those forest shades
Which from creation toward the skies had tower''d
In unshorn beauty. There, with vigorous arm
Wrought a bold emigrant, and by his side
His little son, with question and response,
Beguiled the toil.
"Boy [said the emigrant] thou hast never seen
Such glorious trees. Hark, when their giant trunks
Fall, how the firm earth groans."',
  null,
  'Based on the text, how does the emigrant feel about the forest landscape around him?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 47s to 1:40.',
  '[
    {"label": "A", "body": "He is hesitant about destroying trees of great size and beauty."},
    {"label": "B", "body": "He is aware that his presence may be seen as an intrusion upon nature."},
    {"label": "C", "body": "He is convinced that his son is too young to appreciate the forest''s majesty."},
    {"label": "D", "body": "He is impressed by the trees even while he is working intensely."}]'::jsonb,
  'D', 'Why D is correct: The emigrant works "with vigorous arm," cutting down trees with an axe. At the same time he calls them "glorious trees" with "giant trunks" and tells his son to listen as they fall. He admires the forest while working hard to clear it.

Why the others are wrong
A: The emigrant swings the axe with energy and shows no hesitation about cutting down the trees.
B: The emigrant does not wonder how his presence might be judged. He speaks only of the trees and the sound that they make.
C: The emigrant says that his son has "never seen" such trees and invites the boy to listen. He is sharing the experience, not doubting that his son can enjoy it.',
  'published', 'central_ideas_and_details');

-- Q72 · Pae White's installations
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q72', 'information_and_ideas',
  'Mixed-media artist Pae White dwells comfortably at the intersection of two-dimensional and three-dimensional expression, creating works that move from smooth surfaces into dynamic space. Her 2013 installation Too Much Night, Again, for instance, is anchored by the phrases "TIGER TIME" and "UNMATTERING" on parallel gallery walls; these phrases are connected by taut black and red threads. In her 2017 installation Spacemanship, White began with different flat forms (arrows) and an expanded range of colors (technicolor blues and yellows) to achieve a similar 2D and 3D synthesis.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 78% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 46s to 1:38.',
  '[
    {"label": "A", "body": "Two of White''s recent installations effectively combine 2D and 3D techniques."},
    {"label": "B", "body": "Too Much Night, Again achieves a level of restraint that sets it apart from Spacemanship."},
    {"label": "C", "body": "In her multimedia installations, White has moved from using printed letters to using geometric shapes."},
    {"label": "D", "body": "White''s mastery of 2D artistic formats prompted her to adopt 3D techniques."}]'::jsonb,
  'A', 'Why A is correct: The text opens by placing White "at the intersection of two-dimensional and three-dimensional expression." It then gives two examples: one installation stretches threads between phrases on walls, and the other starts from flat arrows to reach "a similar 2D and 3D synthesis." Both examples support the point about combining 2D and 3D.

Why the others are wrong
B: The text says that Spacemanship uses more colors, but it never describes the earlier work as restrained. It stresses what the two works share.
C: The two installations do use letters and arrows, but the text does not say that White has given up one for the other. This choice also leaves out the 2D and 3D combination.
D: The text does not explain what led White to work in three dimensions.',
  'published', 'central_ideas_and_details');

-- Q73 · Irving's "Rip Van Winkle"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q73', 'information_and_ideas',
  'This text is adapted from Washington Irving''s 1819 short story "Rip Van Winkle." Following a meeting with the mysterious "old man of the glen," Rip Van Winkle falls asleep.

On waking, he found himself on the green knoll whence he had first seen the old man of the glen. He rubbed his eyes—it was a bright sunny morning. The birds were hopping and twittering among the bushes, and the eagle was wheeling aloft and breasting the pure mountain breeze. "Surely," thought Rip, "I have not slept here all night."',
  null,
  'According to the text, what is true about the place where Rip Van Winkle wakes up?',
  'easy', 'OnePrep rates this easy: 75% of its users answer it correctly, in 58s on average; the middle half of correct answers take 40s to 1:24.',
  '[
    {"label": "A", "body": "Eagles frequently appear in this area."},
    {"label": "B", "body": "Rip had first seen the old man of the glen from there."},
    {"label": "C", "body": "The weather has recently changed from cloudy to sunny."},
    {"label": "D", "body": "People normally avoid this place at night."}]'::jsonb,
  'B', 'Why B is correct: The first sentence says that Rip woke "on the green knoll whence he had first seen the old man of the glen." "Whence" means "from where," so he is back at the spot from which he first saw the old man.

Why the others are wrong
A: The text mentions one eagle on one morning. It does not say how often eagles appear there.
C: The morning is "bright" and "sunny," but the text does not mention any earlier clouds.
D: Rip is surprised that he may have slept there all night, but the text does not say that other people avoid the place.',
  'published', 'central_ideas_and_details');

-- Q74 · Shakespeare's "Sonnet 52"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q74', 'information_and_ideas',
  'This text is adapted from "Sonnet 52" by William Shakespeare.

So am I as the rich, whose blessed key,
Can bring him to his sweet up-locked treasure,
The which he will not every hour survey,
For blunting the fine point of seldom pleasure.
Therefore are feasts so solemn and so rare,
Since, seldom coming in that long year set,
Like stones of worth they thinly placed are.',
  null,
  'Based on the text, in what way is the "up-locked treasure" similar to a feast?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 59s on average; the middle half of correct answers take 38s to 1:28.',
  '[
    {"label": "A", "body": "It seems particularly valuable because it is rarely experienced."},
    {"label": "B", "body": "It becomes a source of obsession if viewed from a distance."},
    {"label": "C", "body": "It occasions displays of generosity."},
    {"label": "D", "body": "It can transform sorrow into mirth."}]'::jsonb,
  'A', 'Why A is correct: The rich man does not look at his treasure "every hour" because doing so would blunt "the fine point of seldom pleasure." Feasts are special for the same reason: they are "rare," "seldom coming" in the year, like thinly placed "stones of worth." Both seem more precious because they are not enjoyed often.

Why the others are wrong
B: The rich man chooses not to look at the treasure too often. The text describes restraint, not obsession.
C: The text does not show anyone giving or sharing the treasure or a feast.
D: The text speaks of pleasure but never mentions sorrow or a change from one feeling to another.',
  'published', 'central_ideas_and_details');

-- Q75 · Longfellow's "Haunted Houses"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q75', 'information_and_ideas',
  'This text is adapted from Henry Wadsworth Longfellow''s 1858 poem "Haunted Houses."

There are more guests at table than the hosts
Invited; the illuminated hall
Is thronged with quiet, inoffensive ghosts,
As silent as the pictures on the wall.

The stranger at my fireside cannot see
The forms I see, nor hear the sounds I hear;
He but perceives what is; while unto me
All that has been is visible and clear.',
  null,
  'What is the main idea of the text?',
  'easy', 'OnePrep rates this easy: 80% of its users answer it correctly, in 48s on average; the middle half of correct answers take 29s to 1:14.',
  '[
    {"label": "A", "body": "Ghosts are apparent to the speaker but not to other people."},
    {"label": "B", "body": "The presence of ghosts symbolizes the speaker''s conflicted past."},
    {"label": "C", "body": "The speaker doubts whether ghosts are real."},
    {"label": "D", "body": "Ghosts have revealed secrets to the speaker."}]'::jsonb,
  'A', 'Why A is correct: The first stanza describes a hall filled with "quiet, inoffensive ghosts." The second says that the stranger "cannot see / The forms I see," while to the speaker everything is "visible and clear." Together, the stanzas show that the speaker notices ghosts that others do not.

Why the others are wrong
B: The speaker can see "all that has been," but the text does not describe a conflict in the speaker''s own past.
C: The speaker sees the ghosts as "visible and clear" and expresses no doubt about them.
D: The ghosts are "silent as the pictures on the wall." The text does not say that they tell the speaker anything secret.',
  'published', 'central_ideas_and_details');

-- Q76 · The half-Möbius molecule
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q76', 'information_and_ideas',
  'Creating a Möbius Strip—a surface with one continuous edge—is easy. Just take an elongated, rectangular strip of paper, twist one short edge 180 degrees, and glue or tape the two short edges together. Applying the same schema to physics and chemistry is much harder, though researchers led by Igor Rončević of the University of Manchester have achieved intriguing results. Building upon past uses of Möbius molecules, which radically alter electron behavior, Rončević and colleagues have engineered a half-Möbius molecule using a less pronounced twist in molecular structure (analogous to a 90-degree angle) that results in multiple molecular variants and a greater ability to regulate electron flow.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 44s to 1:36.',
  '[
    {"label": "A", "body": "Möbius molecules can be useful in controlling the movement of electrons."},
    {"label": "B", "body": "Scientists have used the principles behind a Möbius Strip to devise Möbius molecules, as well as a half-Möbius variant."},
    {"label": "C", "body": "It is much easier to create a Möbius Strip than to create most of the molecular arrangements that interest physicists and chemists."},
    {"label": "D", "body": "After several attempts, scientists have created the first half-Möbius molecule."}]'::jsonb,
  'B', 'Why B is correct: The text explains how a Möbius Strip is made and then turns to "applying the same schema to physics and chemistry." It mentions earlier Möbius molecules and then the half-Möbius molecule made by Rončević''s team. This choice covers the whole path from the paper strip to both kinds of molecule.

Why the others are wrong
A: The effect on electrons is one detail about these molecules. This choice leaves out the Möbius Strip and the new half-Möbius molecule.
C: The text compares the strip only with applying the same twist to molecules, not with "most" arrangements that scientists study. The comparison also just introduces the main topic.
D: The text does not mention several attempts, and this choice leaves out the link to the Möbius Strip and earlier Möbius molecules.',
  'published', 'central_ideas_and_details');

-- Q77 · Cawein's "At the Lane's End"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q77', 'information_and_ideas',
  'This text is adapted from Madison Cawein''s 1903 poem "At the Lane''s End."

Could I find it—did I seek—
The old mill? Its weather-beaten
Wheel and gable by the creek?
With its warping roof; worm-eaten,
Dusty rafters worn and weak.

Where old shadows haunt old places,
Loft and hopper, stair and bin;
Ghostly with the dust that laces
Webs that usher phantoms in,
Wistful with remembered faces.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 40s to 1:34.',
  '[
    {"label": "A", "body": "The old mill was once appealing to the speaker but has become a source of sorrow."},
    {"label": "B", "body": "The speaker vividly envisions the old mill and recalls people associated with it."},
    {"label": "C", "body": "The speaker struggles to remember the features of the old mill and eventually abandons his attempts at recollection."},
    {"label": "D", "body": "An encounter with a figure from the past causes the speaker to visit the old mill."}]'::jsonb,
  'B', 'Why B is correct: The speaker pictures the mill in close detail: its "weather-beaten" wheel, "warping roof," and "dusty rafters." The text then ends with "phantoms" and "remembered faces," which are people the speaker connects with the place. This choice covers both the detailed picture and the memories.

Why the others are wrong
A: The mood is "wistful," but the text does not say that the speaker''s feelings about the mill have changed from pleasure to sorrow.
C: The speaker wonders about finding the mill, not about remembering it. The many details show that the memory is clear.
D: The speaker only imagines looking for the mill. The "phantoms" and "faces" are memories, not a person who prompts a visit.',
  'published', 'central_ideas_and_details');

-- Q78 · Chabon's historical fiction
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q78', 'information_and_ideas',
  'As a work of historical fiction, Michael Chabon''s The Amazing Adventures of Kavalier and Clay revolves around fabricated characters—within a larger narrative that meticulously chronicles the American comic book industry from the 1930s onwards. The two men designated in Chabon''s title, ingenious illustrator Joseph Kavalier and master storyteller Sammy Clay, are invented personages, though Kavalier is based partially on illustrator Jim Steranko. Other figures from the book have been plucked straight from history: Stan Lee, the longtime writer and editor of Marvel Comics, makes a cameo appearance.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 1:17 on average; the middle half of correct answers take 52s to 1:52.',
  '[
    {"label": "A", "body": "Jim Steranko was one inspiration for Chabon''s character Joseph Kavalier."},
    {"label": "B", "body": "Chabon''s text evolved from a purely fictional creation into a work that melds fiction and history."},
    {"label": "C", "body": "Chabon''s novel mixes individuals from history with characters from Chabon''s imagination."},
    {"label": "D", "body": "The innovations of the characters in Chabon''s narrative are based on stories and images from real comic books."}]'::jsonb,
  'C', 'Why C is correct: The text calls the novel "historical fiction" and describes two kinds of characters. Kavalier and Clay are "invented personages," while others, such as Stan Lee, are "plucked straight from history." The main point is that the novel brings the two kinds together.

Why the others are wrong
A: This is true according to the text, but it is a single detail about one character.
B: The text describes the finished novel. It does not say that the book began as pure fiction and changed over time.
D: The text says that one character is partly based on a real illustrator. It does not say where the characters'' creative ideas come from.',
  'published', 'central_ideas_and_details');

-- Q79 · O'Shaughnessy's "Barcarolle"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q79', 'information_and_ideas',
  'This text is adapted from Arthur O''Shaughnessy''s 1870 poem "Barcarolle."

Our heart in all our life is like the hand of one who steers
A bark upon an ocean rife with dangers and with fears;
The joys, the hopes, like waves or wings, bear up this life of ours—
Short as a song of all these things that make up all its hours.
Spread sail! for it is hope to-day that like a wind new-risen
Doth waft us on a golden wing towards a new horizon,
That is the sun before our sight, the beacon for us burning,
That is the star in all our night of watching and of yearning.',
  null,
  'Based on the text, in what way is hope like a wind?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 44s to 1:40.',
  '[
    {"label": "A", "body": "It helps people to navigate through difficult circumstances."},
    {"label": "B", "body": "It alerts the speaker to the splendor of nature."},
    {"label": "C", "body": "It distracts the speaker from troubled thoughts."},
    {"label": "D", "body": "It refreshes people before they are presented with new challenges."}]'::jsonb,
  'A', 'Why A is correct: The text compares life to sailing a "bark," or boat, on "an ocean rife with dangers and with fears." Hope is the wind that can "waft us on a golden wing towards a new horizon." Just as wind carries a boat across a dangerous sea, hope carries people forward through hard times.

Why the others are wrong
B: The ocean, sun, and star are images for life and its goals. The speaker is not describing a new awareness of nature''s beauty.
C: Hope moves people toward "a new horizon." The text does not say that it takes the speaker''s mind off troubles.
D: The dangers are already all around the boat, and hope pushes it onward. The text does not describe a rest before new challenges begin.',
  'published', 'central_ideas_and_details');

-- Q80 · Brontë's The Professor
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q80', 'information_and_ideas',
  'This text is adapted from Charlotte Brontë''s 1857 novel The Professor. The narrator has recently had a somewhat disconcerting conversation.

A ruffled mind makes a restless pillow; I slept little on the night after this interview; towards morning I began to doze, but hardly had my slumber become sleep, when I was roused from it by hearing a noise in my sitting room, to which my bed-room adjoined—a step, and a shoving of furniture; the movement lasted barely two minutes; with the closing of the door it ceased. I listened; not a mouse stirred . . . It was yet but five o''clock; neither I nor the day were wide awake; I turned, and was soon unconscious. When I did rise, about two hours later, I had forgotten the circumstance.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 49s to 1:49.',
  '[
    {"label": "A", "body": "Though at first unable to ease his thoughts, the narrator eventually falls asleep."},
    {"label": "B", "body": "Because he has become keenly aware of his surroundings, the narrator passes the night without sleeping."},
    {"label": "C", "body": "The narrator is afraid that falling asleep will lead to problems in his current situation."},
    {"label": "D", "body": "Many of the occurrences that the narrator observes in his agitated state would not normally disturb other people."}]'::jsonb,
  'A', 'Why A is correct: The narrator begins with "a ruffled mind" and a "restless pillow," and he sleeps little. A noise then wakes him, but he turns over, is "soon unconscious," and gets up "about two hours later." The text follows him from restlessness to sleep.

Why the others are wrong
B: The narrator does sleep: he dozes toward morning and then sleeps for about two more hours.
C: The narrator cannot sleep because his mind is troubled. He does not say that he is afraid of what might happen if he sleeps.
D: The narrator describes one disturbance, a noise in the next room. The text does not say how other people would react to it.',
  'published', 'central_ideas_and_details');

-- Q81 · The history of the astrolabe
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q81', 'information_and_ideas',
  'The astrolabe, a handheld device capable of calculating latitudes, is widely associated with the explorers and navigators of the Renaissance era. In truth, this instrument''s history extends beyond Europe in the 1500s and 1600s, in both time and culture. Islamic civilizations benefited from the precision of their own astrolabes from the 8th century onwards. Nor was the astrolabe the sole property of the Renaissance even in Europe; indeed, the device was used by the navigators and astronomers of the continent''s Middle Ages.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 68% of its users answer it correctly, in 56s on average; the middle half of correct answers take 39s to 1:25.',
  '[
    {"label": "A", "body": "Europeans modified the astrolabes crafted by Islamic civilizations."},
    {"label": "B", "body": "The astrolabe helped seemingly dissimilar cultures to develop comparable theories in astronomy and navigation."},
    {"label": "C", "body": "In the Renaissance, the astrolabe gained importance among navigators."},
    {"label": "D", "body": "Astrolabes were not exclusive to Renaissance Europe."}]'::jsonb,
  'D', 'Why D is correct: The text begins with the common link between the astrolabe and the Renaissance, then corrects it with "In truth." The instrument''s history goes beyond that period "in both time and culture": it was used earlier by Islamic civilizations and in Europe during the Middle Ages.

Why the others are wrong
A: The text says that both Islamic civilizations and Europeans used astrolabes. It does not say that one group changed the other''s instruments.
B: The text does not compare the theories that different cultures developed.
C: This restates the common view that the text sets out to broaden. The main point is that the astrolabe was used in other times and places too.',
  'published', 'central_ideas_and_details');

-- Q82 · Kawabata's The Sound of the Mountain
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q82', 'information_and_ideas',
  'The typical novel by Japanese author Yasunari Kawabata may not seem like a fully articulated narrative—registering instead as random snippets of experience tied together with thrilling observations. The Sound of the Mountain (1949–1954)—which some critics cite as Kawabata''s masterpiece—follows this perplexing template. In this work, an aging man named Shingo reflects on his disappointing family life, though plants such as the majestic sunflowers in Shingo''s neighborhood offer moments of solace. The mild-mannered Shingo does not, however, attain the point of crisis or change that a reader waiting for a standard climax might expect.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 83% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 48s to 1:37.',
  '[
    {"label": "A", "body": "According to literary critics, The Sound of the Mountain is the most satisfying of Kawabata''s novels."},
    {"label": "B", "body": "Kawabata confronts the theme of family in an ironic manner in The Sound of the Mountain."},
    {"label": "C", "body": "With The Sound of the Mountain, Kawabata set a template for experimental writers."},
    {"label": "D", "body": "The Sound of the Mountain exemplifies Kawabata''s unconventional approach."}]'::jsonb,
  'D', 'Why D is correct: The text first says that a typical Kawabata novel seems like "random snippets of experience" instead of a full narrative. It then says that The Sound of the Mountain "follows this perplexing template" and lacks a "standard climax." The novel is used as an example of his unusual way of writing.

Why the others are wrong
A: Only "some critics" call the novel his masterpiece, and this is a side detail. The text does not say that critics find it the most satisfying.
B: Shingo''s family life is disappointing, but the text does not describe Kawabata''s treatment of it as ironic.
C: The "template" is the pattern of Kawabata''s own novels. The text does not mention any influence on other writers.',
  'published', 'central_ideas_and_details');

-- Q83 · Twain and Warner's The Gilded Age
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q83', 'information_and_ideas',
  'This text is adapted from Mark Twain and Charles Dudley Warner''s 1873 novel The Gilded Age: A Tale of Today.

Major Lackland had once been a man of note in the State—a man of extraordinary natural ability and extraordinary learning. He had been universally trusted and honored in his day, but had finally, fallen into misfortune; while serving his third term in Congress, and while upon the point of being elevated to the Senate—which was considered the summit of earthly aggrandizement in those days—he had yielded to temptation, when in distress for money wherewith to save his estate, and sold his vote. His crime was discovered, and his fall followed instantly. Nothing could reinstate him in the confidence of the people.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 88% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:31.',
  '[
    {"label": "A", "body": "Major Lackland''s formerly outstanding reputation is ruined beyond redemption."},
    {"label": "B", "body": "Major Lackland employs his considerable political talents to gain power and to deal with misfortune."},
    {"label": "C", "body": "After falling from public favor, Major Lackland is attempting to rehabilitate his reputation."},
    {"label": "D", "body": "Although Major Lackland has unique virtues, his faults resemble those of other politicians."}]'::jsonb,
  'A', 'Why A is correct: Lackland was once "universally trusted and honored," but he sold his vote and "his fall followed instantly." The last sentence says that "nothing could reinstate him in the confidence of the people." His good name is gone for good.

Why the others are wrong
B: Lackland dealt with his money troubles by selling his vote, not by using his political talents, and it cost him his position.
C: The text says that nothing could restore the people''s trust. It does not describe any attempt by Lackland to win it back.
D: The text does not compare Lackland with other politicians.',
  'published', 'central_ideas_and_details');

-- Q84 · Glaspell's "The Preposterous Motive"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q84', 'information_and_ideas',
  'The following text is from Susan Glaspell''s 1912 short story "The Preposterous Motive." In this text, the Governor has spent a gloomy day after receiving troubling news.

Late in the afternoon a telegram reached the executive office. Styles was coming to town that night, and wanted to see the Governor at the hotel. Things always cleared when Styles came to town; and so, though still unable to foresee the outcome, he brightened at once.

Styles was a railroad man, and rich. People to whom certain things were a sealed book said that it was nice of Mr. Styles to take an interest in politics when he had so many other things on his mind, and that he must be a very public-spirited man. That he took an interest in politics, no one familiar with the affairs of the State would deny.',
  null,
  'According to the text, what is true about Styles?',
  'hard', 'OnePrep rates this hard: 55% of its users answer it correctly, in 1:17 on average; the middle half of correct answers take 52s to 1:52.',
  '[
    {"label": "A", "body": "He is a shrewd negotiator whose cleverness has made him wealthy."},
    {"label": "B", "body": "He is a powerful businessman who wants to hold political office."},
    {"label": "C", "body": "He is a thoughtful man whose loyalty to the Governor is unquestioned."},
    {"label": "D", "body": "He is an influential figure whose actions reassure the Governor."}]'::jsonb,
  'D', 'Why D is correct: The Governor "brightened at once" on learning that Styles was coming because "things always cleared when Styles came to town." Styles is also a rich "railroad man" whose interest in politics is well known in the State. He has influence, and his visits put the Governor at ease.

Why the others are wrong
A: Styles is rich, but the text does not say how he became rich or describe him as a negotiator.
B: Styles takes "an interest in politics," but the text does not say that he wants an office of his own.
C: The text does not discuss whether Styles is loyal. Calling him "public-spirited" is the opinion of people who do not know the full story.',
  'published', 'central_ideas_and_details');

-- Q85 · Royal images from Benin
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q85', 'information_and_ideas',
  'From the 1500s to the 1800s, the kingdom of Benin flourished in western Africa and produced a variety of figurines, masks, and portrait heads representing its rulers—yet the word "portrait" must be used cautiously. Benin''s artisans did not set out to exactly reproduce the physical features of Benin''s royalty. Rather, relics from Benin feature idealized versions of kings, queens, and aristocrats. Choice of material could be significant in conveying traits, values, and symbolism, with ivory often chosen to signify the purity and dignity of a specific royal subject.',
  null,
  'According to the writer of the text, why should the images of Benin''s royalty not be regarded as fully accurate portraits?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 51s on average; the middle half of correct answers take 32s to 1:21.',
  '[
    {"label": "A", "body": "The features of the portrait subjects are idealized, not reproduced exactly from the faces of the subjects."},
    {"label": "B", "body": "The royal portraits were crafted in both figurine and mask formats, not in a single standardized format."},
    {"label": "C", "body": "Benin''s artisans crafted the portraits using materials such as ivory in order to embody the virtues of the portrait subjects."},
    {"label": "D", "body": "Benin''s aristocrats, including some leaders who did not belong to Benin''s royalty, were depicted in portrait heads."}]'::jsonb,
  'A', 'Why A is correct: Right after saying that "portrait" must be used cautiously, the writer explains why: the artisans "did not set out to exactly reproduce the physical features" of royalty. Instead, they made "idealized versions." This choice restates that reason.

Why the others are wrong
B: The text mentions several formats, but it does not say that the variety made the images less accurate.
C: Ivory was chosen for its meaning, but the text gives this as a point about materials, not as the reason to be careful with the word "portrait."
D: The text says that aristocrats were shown too, but this does not explain why the images of royalty are not exact likenesses.',
  'published', 'central_ideas_and_details');

-- Q86 · Brontë's "Often rebuked, yet always back returning"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q86', 'information_and_ideas',
  'This text is adapted from Emily Brontë''s 1850 poem "Often rebuked, yet always back returning."

I''ll walk, but not in old heroic traces,
And not in paths of high morality,
And not among the half-distinguished faces,
The clouded forms of long-past history.

I''ll walk where my own nature would be leading:
It vexes me to choose another guide:
Where the gray flocks in ferny glens are feeding;
Where the wild wind blows on the mountain side.',
  null,
  'Based on the text, why is the possibility of walking in "old heroic traces" and "paths of high morality" undesirable?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 57s on average; the middle half of correct answers take 36s to 1:26.',
  '[
    {"label": "A", "body": "It clashes with the speaker''s love of simplicity."},
    {"label": "B", "body": "It does not grant the speaker independence."},
    {"label": "C", "body": "It recalls a conflict from the speaker''s past."},
    {"label": "D", "body": "It forces the speaker to contemplate the future."}]'::jsonb,
  'B', 'Why B is correct: After turning down the "old heroic traces" and "paths of high morality," the speaker says, "I''ll walk where my own nature would be leading: / It vexes me to choose another guide." Those paths were set by others, and the speaker wants to follow only personal instinct.

Why the others are wrong
A: The speaker is drawn to quiet natural scenes, but the reason given is dislike of "another guide," not a love of simple things.
C: The "long-past history" is about old heroes and faces, not a conflict in the speaker''s own life.
D: The rejected paths are linked with the past. The text does not mention thinking about the future.',
  'published', 'central_ideas_and_details');

-- Q87 · Hopper's Office in a Small City
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q87', 'information_and_ideas',
  'Edward Hopper''s paintings of solitary individuals can stir ambivalent feelings, even though these paintings mostly represent calm, orderly scenes. His 1953 canvas Office in a Small City is a case in point. Here, an office worker sits firmly behind his desk and stares out the wide window of a concrete building. Is this a man who finds a sense of serene purpose in his work? Is this, instead, a man who feels hemmed in by his surroundings and who has resigned himself to a job that is predictable and unfulfilling?',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 53s on average; the middle half of correct answers take 33s to 1:24.',
  '[
    {"label": "A", "body": "The painting Office in a Small City has the power to stir up multiple and conflicting reactions."},
    {"label": "B", "body": "Edward Hopper''s Office in a Small City represents a departure from Hopper''s earlier approach to painting."},
    {"label": "C", "body": "Important details from Office in a Small City allude to conflicts in Edward Hopper''s own life."},
    {"label": "D", "body": "Several paintings by Edward Hopper depict office work as fundamentally useless."}]'::jsonb,
  'A', 'Why A is correct: The text says that Hopper''s paintings "can stir ambivalent feelings" and calls Office in a Small City "a case in point." The two closing questions then give opposite views of the man: he may be content or he may feel trapped. The painting invites mixed reactions.

Why the others are wrong
B: The painting is given as an example of what Hopper''s work often does, not as a change from his earlier work.
C: The text does not mention Hopper''s own life.
D: The text discusses one painting of an office and leaves open whether the man finds his work meaningful.',
  'published', 'central_ideas_and_details');

-- Q88 · Le Fanu's Carmilla
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q88', 'information_and_ideas',
  'This passage is adapted from Joseph S. Le Fanu''s 1872 novella Carmilla.

It was a sweet summer evening, and my father asked me, as he sometimes did, to take a little ramble with him along that beautiful forest vista which I have mentioned as lying in front of the schloss.

"General Spielsdorf cannot come to us so soon as I had hoped," said my father, as we pursued our walk.

He was to have paid us a visit of some weeks, and we had expected his arrival next day.',
  null,
  'According to the text, what is true about the narrator?',
  'medium', 'OnePrep rates this medium: 37% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 38s to 1:33.',
  '[
    {"label": "A", "body": "During the walk with her father, she receives a disconcerting piece of information."},
    {"label": "B", "body": "She knows much about General Spielsdorf even though her contact with him has been minimal."},
    {"label": "C", "body": "She feels less excited about the prospect of seeing General Spielsdorf than her father does."},
    {"label": "D", "body": "Over time, her father has asked her to go on multiple walks along the forest vista."}]'::jsonb,
  'D', 'Why D is correct: The narrator says that her father asked her, "as he sometimes did," to walk with him along the forest vista. "Sometimes" shows that he had made the same request before, so there have been several such invitations.

Why the others are wrong
A: She learns that the General''s visit is delayed, but the text does not say that the news upsets or unsettles her.
B: She knows about the planned visit, but the text does not say how much she knows about the General or how often they have met.
C: Her father says that he "had hoped" for an earlier visit, but the text does not compare his feelings with hers.',
  'published', 'central_ideas_and_details');

-- Q89 · Debating Tetrapodophis
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q89', 'information_and_ideas',
  'Though its proportions were tiny, the prehistoric animal known as Tetrapodophis amplectus has stirred up a considerable debate among biologists, who find that this 120-million-year-old creature eludes easy classification. A well-preserved fossil of a seven-inch-long Tetrapodophis reveals a combination of snake-like and lizard-like characteristics. While researchers led by David Martill have emphasized the former, pointing to the high vertebrae count that Tetrapodophis shares with snakes, other specialists have cited the four tiny yet highly functional limbs that Tetrapodophis boasted to draw a link to lizards. Still others cite similarities between Tetrapodophis, which gravitated to aquatic habitats, and today''s water-bound, long-bodied salamanders.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 43s to 1:30.',
  '[
    {"label": "A", "body": "Recent disputes about Tetrapodophis have been resolved by a new discovery."},
    {"label": "B", "body": "Snakes are widely understood as the only direct descendants of Tetrapodophis."},
    {"label": "C", "body": "Scientists have different perspectives about Tetrapodophis and its connection to living animals."},
    {"label": "D", "body": "Researchers underestimate the similarities between fossils of snakes and fossils of lizards."}]'::jsonb,
  'C', 'Why C is correct: The text says that Tetrapodophis has caused "a considerable debate" and "eludes easy classification." It then gives three views: some researchers stress its likeness to snakes, others link it to lizards, and others compare it to salamanders. The main point is that scientists see its ties to living animals differently.

Why the others are wrong
A: The text presents the debate as still open and does not mention a discovery that settled it.
B: The link to snakes is only one of several views, and the text does not say that snakes descended from Tetrapodophis.
D: The text is about one animal with mixed features. It does not say that researchers overlook similarities between snake and lizard fossils in general.',
  'published', 'central_ideas_and_details');

-- Q90 · Conan Doyle's The Lost World
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q90', 'information_and_ideas',
  'This passage is adapted from Arthur Conan Doyle''s 1912 novel The Lost World. The narrator is on an expedition through a jungle.

We are, in truth, as far from any human aid as if we were on the Moon. If we are to win through, it is only our own qualities which can save us. I have as companions three remarkable men, men of great brain-power and of unshaken courage. There lies our one and only hope. It is only when I look upon the untroubled faces of my comrades that I see some glimmer through the darkness.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 44s on average; the middle half of correct answers take 27s to 1:12.',
  '[
    {"label": "A", "body": "The narrator is far from contact with any other people."},
    {"label": "B", "body": "Although disheartened at first, the narrator is eager to face new challenges alone."},
    {"label": "C", "body": "The narrator''s companions inspire hope and admiration in difficult circumstances."},
    {"label": "D", "body": "Some of the narrator''s companions are more remarkable than others."}]'::jsonb,
  'C', 'Why C is correct: The group is "far from any human aid," so the situation is difficult. The narrator admires the three companions as "remarkable men" of "great brain-power" and "unshaken courage" and finds hope in their "untroubled faces." This choice covers the danger, the admiration, and the hope.

Why the others are wrong
A: The narrator is far from outside help but has three companions. This choice also leaves out the hope that they bring.
B: The narrator depends on the companions and does not want to face anything alone.
D: The narrator praises all three men and does not rank them.',
  'published', 'central_ideas_and_details');

-- Q91 · Poland's Folk Stops
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q91', 'information_and_ideas',
  'Rural Poland is dotted with sturdy, simply formatted bus stops; in 2015, a project led by Barbara Gortat began transforming the surfaces of these concrete-walled, tin-roofed structures into sites for vibrant art. The Folk Stops initiative transposes images originally painted by members of the Young Poland art group onto bus stop walls. While styles vary from the realistic to the fantastical, all of these reproductions serve valuable purposes. As Gortat explained in 2020, "villages and rural areas are an artistic desert," and the program is designed "to change that."',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 71% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 44s to 1:38.',
  '[
    {"label": "A", "body": "Barbara Gortat''s recent goals are incompatible with the aims of the Young Poland art group."},
    {"label": "B", "body": "The quality of life in Polish villages improved dramatically from 2015 to 2020."},
    {"label": "C", "body": "Young Poland originated in a rural area that had fostered earlier artistic movements."},
    {"label": "D", "body": "Folk Stops has been effective in bringing visual art to rural areas of Poland."}]'::jsonb,
  'D', 'Why D is correct: The text describes how Folk Stops has turned plain rural bus stops into "sites for vibrant art" by reproducing paintings on their walls. Gortat''s words explain the goal: rural areas are "an artistic desert," and the project aims "to change that." The main idea is that the project brings art to the Polish countryside.

Why the others are wrong
A: Gortat''s project reproduces Young Poland images, so the text shows no conflict between the two.
B: The text says that art was added to bus stops. It does not claim that life in the villages improved dramatically.
C: The text does not say where Young Poland began or mention earlier movements.',
  'published', 'central_ideas_and_details');

-- Q92 · Globe at Night and light pollution
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q92', 'information_and_ideas',
  'Due to light pollution, majestic constellations and the glowing sweep of the Milky Way are increasingly indistinct to stargazers. The Globe at Night project, which tracks light pollution data, has found that the sky grows roughly 10% brighter every year. Yet Globe at Night both diagnoses light pollution and promotes more conscientious habits; after all, the project recruits non-specialists to serve as "citizen scientists" who aid in data collection. These citizen scientists can personally reduce light pollution—perhaps, according to researcher Christopher Kyba, by individually taking actions as straightforward as switching off unneeded lights.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:17 on average; the middle half of correct answers take 55s to 1:49.',
  '[
    {"label": "A", "body": "Through Globe at Night, citizen scientists can track a growing trend while adopting new habits."},
    {"label": "B", "body": "Reductions in light pollution will help the citizen scientists of Globe at Night to effectively study star and galaxy formations."},
    {"label": "C", "body": "Globe at Night prioritizes practical changes of habit over academic study."},
    {"label": "D", "body": "The data collection methods of Globe at Night can be applied to studies of everyday activities."}]'::jsonb,
  'A', 'Why A is correct: The text says that Globe at Night "both diagnoses light pollution and promotes more conscientious habits." Its citizen scientists help collect data on a sky that is getting brighter every year, and they can also cut light pollution themselves by switching off unneeded lights. This choice covers both roles.

Why the others are wrong
B: The citizen scientists collect data on light pollution. The text does not say that they study how stars and galaxies form.
C: The text says that the project does both things. It does not rank changes of habit above study.
D: Switching off lights is an example of a helpful action. The text does not suggest using the project''s methods to study everyday activities.',
  'published', 'central_ideas_and_details');

-- Q93 · Darwin's finches and the ALX1 gene
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q93', 'information_and_ideas',
  'Observations of finches residing on the Galápagos Islands played a significant role in the formation of early theories of natural selection, in part because the variability of beak structures enabled scientists to examine the transmission of beneficial traits in response to specialized environmental conditions. Still, at the time of such nineteenth-century fieldwork, methods of modern genetic analysis could not have been foreseen. Revisiting the strains of finches considered by Charles Darwin (the progenitor of natural selection as currently understood), Sangeet Lamichhaney et al. sequenced the genomes of 120 birds (spanning all finch types considered by Darwin) to trace beak structure variations to activity surrounding the ALX1 gene.',
  null,
  'Based on the text, how is the research by Lamichhaney et al. related to Darwin''s work?',
  'hard', 'OnePrep rates this hard: 21% of its users answer it correctly, in 1:39 on average; the middle half of correct answers take 1:06 to 2:24.',
  '[
    {"label": "A", "body": "Lamichhaney et al. arrived at fundamentally new information about the bird population that Darwin had considered."},
    {"label": "B", "body": "Both Darwin and Lamichhaney et al. investigated beak structures once assumed to be endemic to Galápagos Island finches."},
    {"label": "C", "body": "Lamichhaney et al. investigated the principles of natural selection in a scenario that Darwin had approached primarily from a theoretical perspective."},
    {"label": "D", "body": "Darwin''s work presents a rudimentary form of genetic analysis, which Lamichhaney et al. would eventually refine."}]'::jsonb,
  'A', 'Why A is correct: Lamichhaney et al. studied the same finch types that Darwin had considered, but they used genome sequencing, a method that "could not have been foreseen" in his time. With it they linked differences in beak structure to the ALX1 gene. That was a new kind of information about the same birds.

Why the others are wrong
B: Both looked at finches with varied beaks, but the text does not say that anyone once assumed these beak structures existed only in Galápagos finches.
C: The text connects the early work to observations and "fieldwork," so Darwin''s approach is not described as mainly theoretical.
D: The text says that modern genetic analysis "could not have been foreseen" at the time, so Darwin''s work was not an early form of it.',
  'published', 'central_ideas_and_details');

-- Q94 · Stagflation and the oil shortage
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q94', 'information_and_ideas',
  'During the late 1970s, Americans confronted a period of economic malaise now famous for "stagflation" (a term capturing "stagnant" economic growth and the runaway "inflation" of rising prices) as well as an oil shortage that resulted in hours-long lines at gas stations. Some historians have argued that these problems were coincidental but not related to the same basic cause: while choices by oil producers abroad resulted in the gas lines, stagflation was a consequence of U.S. domestic policies involving government spending.',
  null,
  'According to the historians mentioned in the text, how was the oil shortage related to stagflation?',
  'hard', 'OnePrep rates this hard: 87% of its users answer it correctly, in 59s on average; the middle half of correct answers take 42s to 1:25.',
  '[
    {"label": "A", "body": "Stagflation and the oil shortage were simultaneous but not causally related."},
    {"label": "B", "body": "The price increases associated with stagflation were aggravated by the oil shortage."},
    {"label": "C", "body": "The oil shortage made stagflation harder to combat with new policies."},
    {"label": "D", "body": "Stagflation preceded the oil shortage and had a greater impact on U.S. politics."}]'::jsonb,
  'A', 'Why A is correct: The historians in the text argue that the two problems were "coincidental but not related to the same basic cause." They trace the gas lines to oil producers abroad and stagflation to U.S. government spending. In their view, the two happened at the same time without one causing the other.

Why the others are wrong
B: This gives the oil shortage a part in rising prices, but these historians trace stagflation to domestic policies instead.
C: The text does not discuss efforts to fight stagflation or say that the oil shortage made them harder.
D: The text places both problems in the late 1970s. It does not say which came first or compare their effects on politics.',
  'published', 'central_ideas_and_details');

-- Q95 · Sugimoto's A Daughter of the Samurai
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q95', 'information_and_ideas',
  'This text is adapted from Etsuko Sugimoto''s 1925 autobiographical novel A Daughter of the Samurai. The author here describes a period when she lived with her family in Japan.

My brother''s coming introduced an entirely new and exciting element into our home. These were the letters which he occasionally received from friends in America. The letters were dull, for they told of nothing but people and business, so after the first few I lost all interest in them. But the big, odd-shaped envelopes and the short pages of thick paper covered with faint pen-writing held a wonderful fascination.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 41s on average; the middle half of correct answers take 26s to 1:01.',
  '[
    {"label": "A", "body": "The author is confused by her brother''s new activities."},
    {"label": "B", "body": "Some aspects of the letters are quite intriguing to the author."},
    {"label": "C", "body": "The brother''s friends have little in common with the brother himself."},
    {"label": "D", "body": "Letters from abroad inspire the author to travel."}]'::jsonb,
  'B', 'Why B is correct: The author finds what the letters say "dull," but the envelopes, the thick paper, and the pen-writing hold "a wonderful fascination." So some features of the letters interest her greatly even though their contents do not.

Why the others are wrong
A: The author describes her reaction to the letters. She does not say that anything her brother does confuses her.
C: The text does not compare the brother with his friends.
D: The author is fascinated by how the letters look, but she does not mention wanting to travel.',
  'published', 'central_ideas_and_details');

-- Q96 · Douglas Cardinal's organic architecture
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q96', 'information_and_ideas',
  'Arguably best known for designing the National Museum of the American Indian in Washington DC, architect Douglas Cardinal adheres to a design philosophy that can be described as "integrated" and "organic" in a few different respects. With their curvilinear forms, Cardinal''s buildings recall biological structures. Still, the "organic" aspect of Cardinal''s creativity extends to the design process as a whole, which, according to the "Design Philosophy" on the website for Cardinal''s firm, is not a matter of staid deliberation but of crafting "a living, organic being shaped in close partnership with the client and all stake-holders."',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 47s to 1:49.',
  '[
    {"label": "A", "body": "Cardinal''s approach reconciles versions of \"organic\" architecture that were once seen as antagonistic."},
    {"label": "B", "body": "The principle of \"organic\" architecture guides different elements of Cardinal''s creative process."},
    {"label": "C", "body": "Cardinal was an early proponent of the curvilinear design language of \"organic\" architecture."},
    {"label": "D", "body": "The National Museum of the American Indian inspired other architects to adopt Cardinal''s ideas about \"organic\" architecture."}]'::jsonb,
  'B', 'Why B is correct: The text says that Cardinal''s philosophy is "organic" in "a few different respects." It gives two: the curved forms of his buildings and "the design process as a whole," which he carries out in partnership with clients. The same principle shapes several parts of his work.

Why the others are wrong
A: The text describes different ways in which Cardinal''s work is organic, but it does not say that these were ever seen as opposed.
C: The text mentions curvilinear forms but does not say when Cardinal began using them compared with other architects.
D: The museum is named as his best-known work. The text does not mention its influence on other architects.',
  'published', 'central_ideas_and_details');

-- Q97 · Coelho's The Alchemist and the Hero's Journey
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q97', 'information_and_ideas',
  'Formulated by scholar Joseph Campbell but prevalent across cultures, the Hero''s Journey involves a hero leaving home, meeting mentors, facing challenges, and returning home with new wisdom. This narrative structure has guided ancient epics, not to mention more modern writings. One of the latter, Paulo Coelho''s 1988 novel The Alchemist, follows a shepherd named Santiago as he leaves his home in Spain and seeks treasure in Egypt. Guided by the wizard-like Alchemist, Santiago eventually returns to Spain as an improved version of himself.',
  null,
  'According to the text, what is the role of the Alchemist in Coelho''s novel?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 47s on average; the middle half of correct answers take 30s to 1:12.',
  '[
    {"label": "A", "body": "He offers guidance during Santiago''s Hero''s Journey."},
    {"label": "B", "body": "He sets out on his own Hero''s Journey before mentoring Santiago."},
    {"label": "C", "body": "He shows Santiago an easy way to find treasure."},
    {"label": "D", "body": "He attempts to stop Santiago from journeying to Egypt."}]'::jsonb,
  'A', 'Why A is correct: The text says that Santiago is "guided by the wizard-like Alchemist" and presents the novel as an example of the Hero''s Journey, in which a hero meets mentors. The Alchemist is the mentor who guides Santiago.

Why the others are wrong
B: The text does not describe any earlier journey made by the Alchemist.
C: The Alchemist guides Santiago, but the text does not say that he makes finding the treasure easy.
D: The Alchemist helps Santiago. The text does not say that he tries to stop the trip to Egypt.',
  'published', 'central_ideas_and_details');

-- Q98 · Kilmer's "The House with Nobody in It"
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q98', 'information_and_ideas',
  'This text is adapted from Alfred Joyce Kilmer''s 1914 poem "The House with Nobody in It."

This house on the road to Suffern needs a dozen panes of glass,
And somebody ought to weed the walk and take a scythe to the grass.
It needs new paint and shingles, and the vines should be trimmed and tied;
But what it needs the most of all is some people living inside.

If I had a lot of money and all my debts were paid
I''d put a gang of men to work with brush and saw and spade.
I''d buy that place and fix it up the way it used to be
And I''d find some people who wanted a home and give it to them free.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 83% of its users answer it correctly, in 56s on average; the middle half of correct answers take 39s to 1:21.',
  '[
    {"label": "A", "body": "The house has been grievously neglected by its current owner."},
    {"label": "B", "body": "The speaker would like to restore the house but lacks the resources to do so."},
    {"label": "C", "body": "The house was once beautiful but has fallen into decay."},
    {"label": "D", "body": "The speaker''s confidence and hard work will restore the house to its former glory."}]'::jsonb,
  'B', 'Why B is correct: The first stanza lists the repairs that the house needs. In the second, the speaker says, "If I had a lot of money and all my debts were paid," then describes buying the house and fixing it up. The "if" shows that the speaker wants to do this but cannot afford it.

Why the others are wrong
A: The house is run-down, but the text does not mention a current owner or blame one.
C: The house has declined, but this covers only part of the text. It leaves out the speaker''s wish to repair the house and lack of money.
D: The repairs are only imagined. The speaker does not have the money and does not claim that the house will be restored.',
  'published', 'central_ideas_and_details');

-- Q99 · The versatility of Yuki Katsura
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q99', 'information_and_ideas',
  'Some museums and exhibitions have attempted to place the works of Japanese artist Yuki Katsura (1913–1991) in the context of large-format abstract painting. However, this positioning does not honor the versatility behind Katsura''s body of work, which sometimes featured warped, caricatured human figures, sometimes paired text and image. Katsura produced illustrations for a Japanese printing of James Baldwin''s novel Another Country in the 1960s, embracing a small scale to embody the words of an African American author of powerful social consciousness.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 82% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 38s to 1:33.',
  '[
    {"label": "A", "body": "Katsura''s work in abstract painting guided her later work as an illustrator."},
    {"label": "B", "body": "Baldwin''s Another Country inspired a few different abstract artists, including Katsura."},
    {"label": "C", "body": "Katsura''s figural images and illustrations demonstrate her aptitude in genres other than large-scale abstraction."},
    {"label": "D", "body": "The figures in Katsura''s paintings and illustrations are best understood as caricatures."}]'::jsonb,
  'C', 'Why C is correct: The text says that placing Katsura only among large-format abstract painters "does not honor the versatility" of her work. It then points to her caricatured figures, her pairing of text and image, and her small-scale book illustrations. These show her skill beyond large abstract painting.

Why the others are wrong
A: The text does not say that her abstract painting led to or shaped her illustrations.
B: Katsura is the only artist whom the text connects with Baldwin''s novel.
D: The text says that her work "sometimes" featured caricatured figures. This is one example of her range, not the best way to understand all of her figures.',
  'published', 'central_ideas_and_details');

-- Q100 · The beginnings of Cirque du Soleil
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q100', 'information_and_ideas',
  'Revered today for incorporating acrobatics, dance, aerial feats, trapeze routines, and comedy in a unique creative synthesis, Cirque du Soleil had humble beginnings. The company originated in Baie-Saint-Paul near Quebec City in Canada in the early 1980s. A troupe of street performers, which included Guy Laliberté, won over onlookers: he and his colleagues specialized in juggling, dancing, and music. In 1984, Quebec held a 450th Anniversary Celebration of Jacques Cartier''s discovery of Canada, an occasion that Laliberté used to take Cirque du Soleil on tour, raising the troupe''s profile and thrilling audiences.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 57% of its users answer it correctly, in 50s on average; the middle half of correct answers take 28s to 1:22.',
  '[
    {"label": "A", "body": "Though controversial at first, Cirque du Soleil later built up a loyal following."},
    {"label": "B", "body": "Guy Laliberté founded Cirque du Soleil to celebrate important moments from Canada''s history."},
    {"label": "C", "body": "From the 1980s to the present, Cirque du Soleil has delighted audiences."},
    {"label": "D", "body": "Cirque du Soleil has rarely gone on tour following its successful 1984 performances."}]'::jsonb,
  'C', 'Why C is correct: The text says that Cirque du Soleil is "revered today" and that its early street performers "won over onlookers." The 1984 tour was also "thrilling audiences." From its start in the 1980s until now, the company has pleased the people who watch it.

Why the others are wrong
A: The early performers "won over onlookers." The text does not mention any controversy.
B: Laliberté used the 1984 anniversary as a chance to tour. The text does not say that the company was created to celebrate Canada''s history.
D: The text does not say how often the company toured after 1984.',
  'published', 'central_ideas_and_details');

-- Q101 · Lena Herzog's Last Whispers
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q101', 'information_and_ideas',
  'While sociologists and linguists meticulously document the disappearance of languages, artist Lena Herzog transformed this reality of modernization into the immersive multimedia installation Last Whispers. This work appeared in multiple formats, taking the form of an audio and film performance in its 2016 premiere, though Last Whispers can also be presented as a continuous film projection accompanied by audio and as a virtual reality spectacle. Regardless of its form, it serves consistent purposes: to document the languages that are endangered and to pay homage to those that have vanished over the past century.',
  null,
  'What does the text suggest about the manner in which Last Whispers has been staged?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 46s to 1:41.',
  '[
    {"label": "A", "body": "Some versions of Last Whispers have been presented without an audio component."},
    {"label": "B", "body": "Formatting Last Whispers as a virtual reality spectacle improved upon earlier versions of the installation."},
    {"label": "C", "body": "Herzog''s 2016 premiere of Last Whispers was more difficult to coordinate than subsequent versions were."},
    {"label": "D", "body": "Variations in format do not fundamentally alter the central aims of Last Whispers."}]'::jsonb,
  'D', 'Why D is correct: After listing the different formats, the text says that "regardless of its form, it serves consistent purposes": documenting endangered languages and honoring lost ones. Changing the format does not change what the work sets out to do.

Why the others are wrong
A: The text mentions audio for the premiere and for the film projection. It does not describe any version as silent.
B: The text lists virtual reality as one format and does not call it better than the others.
C: The text does not discuss how hard any version was to organize.',
  'published', 'central_ideas_and_details');

-- Q102 · Gorillaz, a virtual band
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q102', 'information_and_ideas',
  'None of the members of the four-person band Gorillaz make in-person appearances or give traditional interviews; in fact, none of them can. Created in 1998 by British musician Damon Albarn and comic artist Jamie Hewlett, Gorillaz is a "virtual band" that consists of four cartoon avatars with different musical roles, developed biographies, and distinct personalities. Technically, most of the songs attributed to Gorillaz—songs that combine elements of rap, alternative rock, and electronic dance music—originate with Albarn, and the characters with Hewlett, though music videos and album art do not feature either man. Nonetheless, the fate of Gorillaz relies heavily on aspects of Albarn and Hewlett''s partnership, which, by some accounts, involved a professional falling out and an absence of new releases between 2012 and 2016.',
  null,
  'Which choice best states the main idea of the text?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 1:29 on average; the middle half of correct answers take 1:01 to 2:05.',
  '[
    {"label": "A", "body": "Gorillaz consists of four cartoon characters who assume well-defined roles, and there are plausible resemblances between the characters in Gorillaz and the two originators of the band, Albarn and Hewlett."},
    {"label": "B", "body": "The music of Gorillaz, though guided by the use of cartoon avatars, was more heavily impacted by a temporary interruption in the partnership between Albarn and Hewlett."},
    {"label": "C", "body": "Classifiable as a \"virtual band,\" Gorillaz relies on the activities of two human creators who, as part of the band''s template, mostly refrain from promoting their own identities."},
    {"label": "D", "body": "Gorillaz began as a two-person collaboration and evolved into a \"virtual band\" starting in 1998, when Albarn and Hewlett began to obscure their identities."}]'::jsonb,
  'C', 'Why C is correct: The text calls Gorillaz a "virtual band" of four cartoon avatars, then explains that Albarn and Hewlett are the people behind it. They do not appear in the videos or album art, yet the band''s fate "relies heavily" on their partnership. This choice covers both points.

Why the others are wrong
A: The characters do have defined roles, but the text never says that they resemble Albarn or Hewlett.
B: The falling out is a detail in the last sentence. The text does not say that it affected the music more than the use of avatars did.
D: The text says that Gorillaz was created in 1998 as a virtual band. It does not describe an earlier version that changed into one.',
  'published', 'central_ideas_and_details');

-- Q103 · The white hypothesis for land fungi
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q103', 'information_and_ideas',
  'In explaining the evolution of fungi from aquatic to land-bound organisms, biologists have put forward a "green" hypothesis (that fungi evolved in dependence on land-bound plants) and a "brown" hypothesis (that fungi evolved alongside soil microbes). To these, Barcelona Institute of Science and Technology researchers Miguel A. Naranjo-Ortiz and Toni Gabaldón add a "white" hypothesis, which designates "icy environments as facilitators of the transition from water to terrestrial environments in fungi."',
  null,
  'According to the text, how is the white hypothesis different from the other two hypotheses?',
  'hard', 'OnePrep rates this hard: 67% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 50s to 1:39.',
  '[
    {"label": "A", "body": "It indicates that fungi eventually evolved alongside land-bound organisms."},
    {"label": "B", "body": "It emphasizes how lower temperatures hindered the mobility of fungi."},
    {"label": "C", "body": "It posits a parallel entailing early fungi and the microbes found in icy water."},
    {"label": "D", "body": "It highlights an environment that may have helped fungi transition from aquatic to terrestrial life."}]'::jsonb,
  'D', 'Why D is correct: The green and brown hypotheses explain the move to land through other living things: plants and soil microbes. The white hypothesis points instead to a setting, naming "icy environments as facilitators of the transition" from water to land.

Why the others are wrong
A: Evolving alongside other land organisms describes the green and brown hypotheses, not what sets the white one apart.
B: The text says that icy environments helped the transition. It says nothing about cold limiting how fungi moved.
C: Microbes belong to the brown hypothesis, and those are soil microbes. The text does not mention microbes in icy water.',
  'published', 'central_ideas_and_details');

-- Q104 · Hans Riegel and gummy bears
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q104', 'information_and_ideas',
  'The invention of today''s seemingly ubiquitous gummy bear candies involved progressive refinements of a recipe traced to German entrepreneur Hans Riegel, the candies'' originator and the founder of the Haribo candy company. Haribo had modest origins in Riegel''s 1920s stint as a maker and vendor of sugary hard candies. Though the early gummy bears that Riegel developed were, like the gummy bears of today, gelatinous and fruit-flavored, these first candies were larger and more detailed than the small, plump, schematic gummy bear candies that are in circulation now.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 63% of its users answer it correctly, in 59s on average; the middle half of correct answers take 37s to 1:29.',
  '[
    {"label": "A", "body": "Feedback from consumers led to changes in Riegel''s gummy bear recipe."},
    {"label": "B", "body": "The earliest gummy bears would be unrecognizable to present-day consumers."},
    {"label": "C", "body": "Despite Riegel''s other initiatives, popularizing gummy bears was his greatest achievement."},
    {"label": "D", "body": "Riegel''s modifications helped gummy bears evolve into their current form."}]'::jsonb,
  'D', 'Why D is correct: The first sentence says that today''s gummy bears came from "progressive refinements" of a recipe traced to Riegel. The rest follows that path, from his hard candies to his first, larger gummy bears to the small, plump ones sold now.

Why the others are wrong
A: The text describes refinements but never says that consumers asked for them.
B: The first gummy bears were larger and more detailed, but they were also gelatinous and fruit-flavored "like the gummy bears of today." That makes them recognizable.
C: The text does not rank Riegel''s achievements.',
  'published', 'central_ideas_and_details');

-- Q105 · The bursting watermelon experiment
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q105', 'information_and_ideas',
  'What can stretching rubber bands over a watermelon teach us about physics? A lot, as it turns out. Unusual though it is, the "bursting watermelon" experiment helps students to see how tensions accumulate gradually. The setup is simple: take a watermelon, put on safety goggles as a precaution, and begin stretching rubber bands around the watermelon''s midsection. Eventually, the collective force exerted by the rubber bands will cause the melon to begin exhibiting cracks and then to burst open, sometimes dramatically.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 95% of its users answer it correctly, in 41s on average; the middle half of correct answers take 27s to 1:03.',
  '[
    {"label": "A", "body": "Students find the bursting watermelon experiment amusing but pointless."},
    {"label": "B", "body": "Rubber bands cannot effectively burst open a watermelon."},
    {"label": "C", "body": "Precautions are unnecessary for the bursting watermelon experiment."},
    {"label": "D", "body": "The bursting watermelon experiment can effectively teach students about physics."}]'::jsonb,
  'D', 'Why D is correct: The text asks what the experiment can teach us about physics and answers, "A lot." It then explains that the experiment helps students see how tensions build up gradually.

Why the others are wrong
A: The text says that the experiment teaches a lot, so it is not pointless.
B: The text says the opposite: enough rubber bands will make the melon burst.
C: The setup includes safety goggles "as a precaution."',
  'published', 'central_ideas_and_details');

-- Q106 · Stephen King and Freud
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q106', 'information_and_ideas',
  'Stephen King''s bestselling novels deal with themes such as repressed fears, as do the theories of Sigmund Freud, the originator of several important theories of modern psychology. To what extent, though, did King draw directly from Freud''s thinking? Scholar Erin Mercer, in Stephen King and the Uncanny Imaginary, connects King''s treatment of disturbing events to Freud''s own thought. There is much reason to believe that such connections are not accidental: clever allusions to Freud''s ideas appear throughout King''s fiction.',
  null,
  'According to the text, what is the relationship between King''s novels and Freud''s ideas?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 55s on average; the middle half of correct answers take 37s to 1:22.',
  '[
    {"label": "A", "body": "None of Freud''s ideas exerted a meaningful influence on King''s novels."},
    {"label": "B", "body": "One of King''s novels features Freud himself as a character."},
    {"label": "C", "body": "Freud developed some of his ideas in response to King''s novels."},
    {"label": "D", "body": "King''s novels most likely refer to Freud''s ideas in intentional ways."}]'::jsonb,
  'D', 'Why D is correct: The text says there is "much reason to believe" that the connections "are not accidental," and it points to "clever allusions to Freud''s ideas" throughout King''s fiction. Connections that are probably not accidental are most likely intentional.

Why the others are wrong
A: The text argues the opposite, pointing to allusions to Freud''s ideas throughout King''s fiction.
B: The novels allude to Freud''s ideas. The text does not mention Freud as a character.
C: This reverses the relationship. The text asks how far King drew on Freud, not how far Freud drew on King.',
  'published', 'central_ideas_and_details');

-- Q107 · Bartleby, the Scrivener
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q107', 'information_and_ideas',
  'The following text is adapted from Herman Melville''s 1853 short story "Bartleby, The Scrivener." Here, the narrator is a lawyer who employs a few clerks, including Bartleby.

I abruptly called to Bartleby. In my haste and natural expectancy of instant compliance, I sat with my head bent over the original on my desk, and my right hand sideways, and somewhat nervously extended with the copy, so that, immediately upon emerging from his retreat, Bartleby might snatch it and proceed to business without the least delay.

In this very attitude did I sit when I called to him, rapidly stating what it was I wanted him to do—namely, to examine a small paper with me. Imagine my surprise, nay, my consternation, when, without moving from his privacy, Bartleby, in a singularly mild, firm voice, replied, "I would prefer not to."

I sat awhile in perfect silence, rallying my stunned faculties.',
  null,
  'Based on the text, how does Bartleby respond to the narrator''s request to examine the paper?',
  'hard', 'OnePrep rates this hard: 75% of its users answer it correctly, in 1:18 on average; the middle half of correct answers take 53s to 1:51.',
  '[
    {"label": "A", "body": "He rejects the narrator''s idea, even though the narrator himself feels a bond with Bartleby."},
    {"label": "B", "body": "He denies that he has heard the narrator, even though the narrator has endeavored to communicate clearly."},
    {"label": "C", "body": "He expresses himself assertively, even though the narrator is expecting quick compliance."},
    {"label": "D", "body": "He construes the request as difficult to fulfill, even though the narrator sees the request as straightforward."}]'::jsonb,
  'C', 'Why C is correct: Bartleby answers in a "mild, firm voice" that he "would prefer not to," which is a clear refusal. The narrator had been sitting in "natural expectancy of instant compliance," so the answer stuns him.

Why the others are wrong
A: Bartleby does refuse, but the text shows an employer expecting to be obeyed. It does not mention a bond.
B: Bartleby answers the request directly, so he does not claim that he did not hear it.
D: Bartleby says only that he would prefer not to. He never says that the task is hard.',
  'published', 'central_ideas_and_details');

-- Q108 · How pea plants reach and grasp
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q108', 'information_and_ideas',
  'By observing unassuming pea plants, researchers have charted correspondences between the grasping movements of plants and the comparable movements of some animals. A collaborative project involving the company Ab.Acus and two Italian universities documented vertically climbing pea plants using time-lapse photography. The photographs became the basis of a three-dimensional model of pea plant dynamics, which revealed "movement signatures comparable to those characterizing the reach-to-grasp movement of animals," in the words of the researchers.',
  null,
  'According to the text, why did the researchers utilize time-lapse photography?',
  'easy', 'OnePrep rates this easy: 62% of its users answer it correctly, in 56s on average; the middle half of correct answers take 36s to 1:28.',
  '[
    {"label": "A", "body": "To force the pea plants to climb vertically"},
    {"label": "B", "body": "To record the reach-to-grasp technique in animals"},
    {"label": "C", "body": "To compare different pea plant varieties"},
    {"label": "D", "body": "To construct a model of pea plant movement"}]'::jsonb,
  'D', 'Why D is correct: The text says that the photographs "became the basis of a three-dimensional model of pea plant dynamics." The photography gave the researchers what they needed to build that model.

Why the others are wrong
A: The plants were already climbing. The photography documented this and did not cause it.
B: The photographs show pea plants. Animals come in only as a comparison with the results.
C: The text does not mention different varieties of pea plant.',
  'published', 'central_ideas_and_details');

-- Q109 · The alarm in The Moonstone
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q109', 'information_and_ideas',
  'The following text is from Wilkie Collins''s 1868 novel The Moonstone. Here, the narrator recounts the events surrounding the disappearance of an exceptional diamond.

The alarm, running through the house like fire, caught the two gentlemen next.

Mr. Godfrey was the first to come out of his room. All he did when he heard what had happened was to hold up his hands in a state of bewilderment, which didn''t say much for his natural strength of mind. Mr. Franklin, whose clear head I had confidently counted on to advise us, seemed to be as helpless as his cousin when he heard the news in his turn. For a wonder, he had had a good night''s rest at last; and the unaccustomed luxury of sleep had, as he said himself, apparently stupefied him.',
  null,
  'Based on the text, how do Mr. Godfrey and Mr. Franklin respond to the alarm?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:31.',
  '[
    {"label": "A", "body": "They exhibit confusion, even though they react to the alarm at different times."},
    {"label": "B", "body": "They try to fall back asleep, even though the alarm proves impossible to ignore."},
    {"label": "C", "body": "They attempt to consult each other, even though they are in distant locations."},
    {"label": "D", "body": "They seek to alert the rest of the household, even though they are the last to hear the alarm."}]'::jsonb,
  'A', 'Why A is correct: Mr. Godfrey comes out first and holds up his hands "in a state of bewilderment." Mr. Franklin hears the news "in his turn" and seems "as helpless as his cousin," even "stupefied." Both are confused, one after the other.

Why the others are wrong
B: Mr. Franklin had slept well before the alarm. Neither man tries to go back to sleep.
C: The text does not show the two men trying to speak to each other, and both are in the same house.
D: Neither man warns anyone. The alarm is already running through the house when it reaches them.',
  'published', 'central_ideas_and_details');

-- Q110 · Belloc's Sonnet XV
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q110', 'information_and_ideas',
  'The following text is adapted from Hilaire Belloc''s 1923 poem "Sonnet XV."

Your life is like a little winter''s day
Whose sad sun rises late to set too soon;
You have just come—why will you go away,
Making an evening of what should be noon.
Your life is like a little flute complaining
A long way off, beyond the willow trees:
A long way off, and nothing left remaining
But memory of a music on the breeze.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 53s on average; the middle half of correct answers take 35s to 1:19.',
  '[
    {"label": "A", "body": "Music can make life pleasant."},
    {"label": "B", "body": "Nature offers more fulfillment than social activities offer."},
    {"label": "C", "body": "The speaker of the poem understands life as short and disheartening."},
    {"label": "D", "body": "The audience of the poem fails to comprehend the speaker''s viewpoint."}]'::jsonb,
  'C', 'Why C is correct: The speaker compares a life to a winter''s day whose "sad sun rises late to set too soon" and to a distant flute that leaves only a memory. Both images are of something brief and sad.

Why the others are wrong
A: The flute is "complaining" and fades to a memory. It stands for a life that is soon over, not for the pleasure of music.
B: The winter''s day and the willow trees are used to describe a life. The poem does not compare nature with social activities.
D: The speaker addresses someone as "you," but the text never shows whether that person understands.',
  'published', 'central_ideas_and_details');

-- Q111 · Hamilton and the S.U.M.
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q111', 'information_and_ideas',
  'As the first United States Secretary of the Treasury, Alexander Hamilton exhibited considerable foresight in promoting cooperative approaches to business. He recognized the need for the United States to attain economic independence. With this goal in mind, he led the establishment of the city of Paterson, New Jersey, and of the Society for Establishing Useful Manufactures (S.U.M.), New Jersey''s first corporation. The S.U.M. constructed a waterpower system to draw businesspeople and workers to Paterson to develop new goods and inventions.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 54s on average; the middle half of correct answers take 30s to 1:33.',
  '[
    {"label": "A", "body": "The S.U.M. has evolved considerably since its creation."},
    {"label": "B", "body": "Hamilton''s involvement with the S.U.M. led to meaningful benefits."},
    {"label": "C", "body": "Hamilton established several new institutions as Secretary of the Treasury."},
    {"label": "D", "body": "Economic independence was difficult for the early United States to achieve."}]'::jsonb,
  'B', 'Why B is correct: The text praises Hamilton''s "considerable foresight" and says that he led the founding of the S.U.M. It then describes what the S.U.M. did: it built a waterpower system to bring people to Paterson to develop new goods and inventions.

Why the others are wrong
A: The text describes the S.U.M.''s founding and early work. It does not trace how the society changed later.
C: The text focuses on one project, Paterson and the S.U.M., and on the good it did. It does not survey the institutions that Hamilton set up.
D: The text says that Hamilton saw a need for economic independence. It does not discuss how hard that was to achieve.',
  'published', 'central_ideas_and_details');

-- Q112 · Capybaras and hot springs
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q112', 'information_and_ideas',
  'Rodents such as mice and guinea pigs are common in scientific testing, yet the same cannot be said for the world''s largest rodent: the 120-pound capybara. Nonetheless, a project monitoring the therapeutic effects of hot spring bathing found a fitting test subject in these leisurely animals. Exploiting the fact that capybaras are already water-loving and would gravitate to a "hot spring in the cold winter," researchers from Japan''s Yamaguchi University investigated how hot springs facilitate skin health in capybaras and perhaps in humans.',
  null,
  'According to the text, why did the researchers choose to monitor capybaras?',
  'hard', 'OnePrep rates this hard: 75% of its users answer it correctly, in 59s on average; the middle half of correct answers take 39s to 1:29.',
  '[
    {"label": "A", "body": "Capybaras and humans are both known to ensure skin health by adopting leisurely habits."},
    {"label": "B", "body": "Capybaras already have a documented preference for soaking in hot water."},
    {"label": "C", "body": "Capybaras benefit from the features of hot spring water that are known to aid humans."},
    {"label": "D", "body": "Capybaras are slower-moving and thus easier to observe than mice and guinea pigs."}]'::jsonb,
  'B', 'Why B is correct: The text says that the researchers were "exploiting the fact that capybaras are already water-loving and would gravitate to" a hot spring in winter. An animal that already likes to soak suits a study of hot spring bathing.

Why the others are wrong
A: The text calls capybaras leisurely, but it does not link leisurely habits to healthy skin in either species.
C: How hot springs affect skin is what the researchers set out to learn. The text says only that the results may "perhaps" apply to humans.
D: The text does not compare how fast the animals move or how easy they are to observe.',
  'published', 'central_ideas_and_details');

-- Q113 · Plath's Blackberrying and the sublime
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q113', 'information_and_ideas',
  'Poetry embraced portrayals of awe-inspiring, momentous, and intimidating experiences of nature at the height of the nineteenth-century Romantic Era, only to rediscover such "sublime" experiences in a much different context—the Postmodern twentieth century. Exemplary here is Sylvia Plath''s 1962 poem "Blackberrying." Here, the text''s speaker begins by picking blackberries in a somewhat unassuming manner. Then, the poem shifts emphasis, as the speaker moves towards the sea and observes an impersonal "great space" opening in nature—exactly the sort of daunting impression that Romanticism associated with the sublime.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 47s to 1:48.',
  '[
    {"label": "A", "body": "Like Romantic Era poets, Postmodern poets such as Sylvia Plath emphasized the sublime."},
    {"label": "B", "body": "Plath''s \"Blackberrying\" enters into an intentional contrast with some Romantic Era poetry."},
    {"label": "C", "body": "A dramatic shift in tone occurs as the poem \"Blackberrying\" progresses."},
    {"label": "D", "body": "Plath''s poetry as a whole depicts everyday events as disorienting."}]'::jsonb,
  'A', 'Why A is correct: The first sentence says that poetry embraced "sublime" experiences of nature in the Romantic Era and rediscovered them in the Postmodern twentieth century. Plath''s poem is the example, and its "great space" is "exactly the sort" of impression that the Romantics called sublime.

Why the others are wrong
B: The text stresses what the poem shares with Romanticism, not a contrast between them.
C: The poem does shift, but that is a detail. The text mentions it to show how the poem reaches the sublime.
D: The text discusses one poem and makes no claim about Plath''s poetry as a whole.',
  'published', 'central_ideas_and_details');

-- Q114 · Marta Minujín's La Menesunda
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q114', 'information_and_ideas',
  'When it appeared in Buenos Aires in 1965, Marta Minujín''s installation La Menesunda welcomed its visitors into an art environment like no other then in existence. Clusters of neon light tubes, vibrantly painted walls, and entire rooms that transposed mundane settings—a bedroom, a hair salon—into gallery spaces were among La Menesunda''s components. Though memorable and site-specific, Minujín''s art environment can itself be transposed onto new galleries and translated across continents; indeed, New York''s New Museum recreated La Menesunda in its 2019 exhibition honoring the Argentinian artist.',
  null,
  'According to the text, how was the 2019 version of La Menesunda different from the original version?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 49s to 1:43.',
  '[
    {"label": "A", "body": "The New Museum''s 2019 version eliminated rooms and walls from the 1965 version."},
    {"label": "B", "body": "The 2019 version was staged in a different gallery space in a new city."},
    {"label": "C", "body": "Minujín played a minimal role in the construction of the 2019 version."},
    {"label": "D", "body": "Minujín''s allusions to life in Argentina disappeared from the 2019 version."}]'::jsonb,
  'B', 'Why B is correct: The original appeared in Buenos Aires in 1965, and the 2019 version was recreated at the New Museum in New York. The text presents this as proof that the work can be moved to "new galleries" and "across continents."

Why the others are wrong
A: The text says that the museum recreated the work. It does not say that any rooms or walls were removed.
C: The text does not say how much Minujín took part in the 2019 version.
D: The text does not say that anything was lost from the work, and it does not mention allusions to life in Argentina.',
  'published', 'central_ideas_and_details');

-- Q115 · Camille Norment's Triplight
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q115', 'information_and_ideas',
  'Iconic forms anchor Camille Norment''s art installations, which urge a new appreciation of historical locations and objects. In 2022, she transformed New York''s Dia Chelsea Gallery into a genre-bending sonic experiment, centering one exhibition space on a bell-like brass sculpture and piping in audio feedback from 1960s and 1970s broadcasts. Norment''s 2008 composition Triplight achieved a different kind of immersion with historical undertones: here, a 1955 Shure microphone—a favored device of jazz legends such as Ella Fitzgerald—was reconfigured to project pulsing bands of light onto gallery walls.',
  null,
  'According to the text, what is the role of the microphone apparatus in Triplight?',
  'hard', 'OnePrep rates this hard: 76% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 48s to 1:40.',
  '[
    {"label": "A", "body": "It alludes to an Ella Fitzgerald performance."},
    {"label": "B", "body": "It broadcasts a jazz recording."},
    {"label": "C", "body": "It emits light onto nearby surfaces."},
    {"label": "D", "body": "It recalls the shape of the Dia Chelsea sculpture."}]'::jsonb,
  'C', 'Why C is correct: The text says that the microphone "was reconfigured to project pulsing bands of light onto gallery walls." In other words, it sends light onto the surfaces around it.

Why the others are wrong
A: Fitzgerald is named as someone who favored this kind of microphone. The text does not mention a particular performance.
B: In Triplight the microphone gives off light, not sound. The broadcasts belong to the 2022 work.
D: The brass sculpture is bell-like. The text never compares its shape with the microphone''s.',
  'published', 'central_ideas_and_details');

-- Q116 · Coffee houses and ideas
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q116', 'information_and_ideas',
  'Generally, coffee houses provided freethinkers opportunities to gather together, debate recent events, and foster new ideas. This characterization held true in the Ottoman Empire, where coffee houses thrived before the seventeenth century. These venues then rose to popularity in Europe. In the eighteenth century, coffee houses gave French and English patrons opportunities to engage in lively discussions. Some of these conversations centered on major political events and innovative philosophical theories, giving rise to the vision of coffee houses as "penny universities" where visitors from all segments of society could exchange knowledge.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 41s on average; the middle half of correct answers take 26s to 1:02.',
  '[
    {"label": "A", "body": "Powerful individuals felt threatened by coffee houses."},
    {"label": "B", "body": "Most of the important philosophers in Europe visited coffee houses."},
    {"label": "C", "body": "French and English coffee houses differed radically from the coffee houses of the Ottoman Empire."},
    {"label": "D", "body": "Coffee houses effectively stimulated conversations about important ideas."}]'::jsonb,
  'D', 'Why D is correct: The first sentence says that coffee houses let people "debate recent events, and foster new ideas." The Ottoman, French, and English examples all support that point, down to the nickname "penny universities."

Why the others are wrong
A: The text does not mention powerful people or any threat to them.
B: Some conversations were about philosophical theories. The text does not say that most important philosophers were there.
C: The text says that the same description "held true" in the Ottoman Empire, so it stresses a similarity.',
  'published', 'central_ideas_and_details');

-- Q117 · The Open Boat
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q117', 'information_and_ideas',
  'This text is adapted from Stephen Crane''s 1897 short story "The Open Boat." A few men are adrift at sea in the small vessel named in the title.

It would be difficult to describe the subtle brotherhood of men that was here established on the seas. No one said that it was so. No one mentioned it. But it dwelt in the boat, and each man felt it warm him. They were a captain, an oiler, a cook, and a correspondent, and they were friends, friends in a more curiously iron-bound degree than may be common. The hurt captain, lying against the water-jar in the bow, spoke always in a low voice and calmly, but he could never command a more ready and swiftly obedient crew than the motley three of the dingey.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 84% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 38s to 1:35.',
  '[
    {"label": "A", "body": "The captain is confident that another man can lead the boat."},
    {"label": "B", "body": "The boat is surrounded by perils that can be overcome."},
    {"label": "C", "body": "The men in the boat feel a powerful bond."},
    {"label": "D", "body": "The boat''s crew pities the captain."}]'::jsonb,
  'C', 'Why C is correct: The text describes a "subtle brotherhood" that "each man felt." It calls the men friends "in a more curiously iron-bound degree than may be common," and the crew''s quick obedience to the captain shows the same bond.

Why the others are wrong
A: The captain is hurt, but he is still in command. He does not hand the boat to anyone else.
B: The text is about how the men feel toward one another. It does not describe dangers or how to overcome them.
D: The men obey the captain readily, out of friendship. The text does not say that they pity him.',
  'published', 'central_ideas_and_details');

-- Q118 · Sea star genomics
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q118', 'information_and_ideas',
  'To understand how humans evolved, scientists from the Human Genome Sequencing Center at Baylor College of Medicine have turned their attention to the genomics of sea stars. Comparing humans to these seafloor-bound invertebrates may be counterintuitive, but sea stars—which possess taste, vision, and a sense of balance—are evolutionarily closer to humans than one might expect. These evolutionary correspondences, together with the recent full sequencing of the sea star genome, promise a trove of genomic insights.',
  null,
  'According to the text, why are sea stars useful in studying the human genome?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 48s on average; the middle half of correct answers take 29s to 1:14.',
  '[
    {"label": "A", "body": "The features of sea stars puzzle researchers."},
    {"label": "B", "body": "Sea stars are often found near large human populations."},
    {"label": "C", "body": "Humans and sea stars possess some similar traits."},
    {"label": "D", "body": "The sea star genome remains incomplete."}]'::jsonb,
  'C', 'Why C is correct: The text says that sea stars have "taste, vision, and a sense of balance" and are "evolutionarily closer to humans than one might expect." It expects these correspondences to lead to genomic insights.

Why the others are wrong
A: The comparison may seem surprising, but the text does not say that researchers are puzzled by sea stars.
B: The text places sea stars on the seafloor and says nothing about living near people.
D: The text says the opposite: the sea star genome has been fully sequenced.',
  'published', 'central_ideas_and_details');

-- Q119 · Walter at the schoolhouse
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q119', 'information_and_ideas',
  'The following text is from Horatio Alger''s 1872 novel Strive and Succeed; or the Progress of Walter Conrad. Here, Allen Barclay has offered Walter a teaching position.

Allen Barclay, accompanied by Walter, approached the schoolhouse. It was a plain wooden building of two stories, painted white. Beside it was a good-sized playground, on which from a dozen to twenty boys were engaged in a game of ball. As Walter saw the ball flying across the field, impelled by a hard knock from the bat, he felt a strong impulse to join in the game. When a student at the Essex Institute he had played ball a good deal, and was considered quite a superior player. But since his departure he had not joined in a game.',
  null,
  'Which choice best states the main idea of the text?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 56s on average; the middle half of correct answers take 34s to 1:25.',
  '[
    {"label": "A", "body": "Walter decides to demonstrate his skill as an athlete."},
    {"label": "B", "body": "Walter is anxious about winning the respect of the boys playing ball."},
    {"label": "C", "body": "Walter hopes that Allen Barclay will provide useful guidance."},
    {"label": "D", "body": "Walter feels drawn to a sport familiar from his time as a student."}]'::jsonb,
  'D', 'Why D is correct: Watching the boys, Walter feels "a strong impulse to join in the game." The text then explains that he "had played ball a good deal" as a student at the Essex Institute.

Why the others are wrong
A: Walter feels an impulse to play, but the text does not show him deciding to join in or show off.
B: Walter is attracted by the game. Nothing suggests that he is worried about what the boys think.
C: Barclay walks with Walter to the school, but the text does not mention any hope for guidance.',
  'published', 'central_ideas_and_details');

-- Q120 · Monarch butterflies and milkweed
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q120', 'information_and_ideas',
  'The number of monarch butterflies has been steadily declining due to multiple factors, including a loss of natural habitat and the corresponding loss of sustenance resources. Milkweed is required by the migrating monarchs as a site to lay their eggs, since milkweed is the primary food for the caterpillars that emerge. While there are over 100 species of milkweed in North America, only one quarter of them are considered host plants for monarch butterflies.',
  null,
  'Which choice best states the main idea of the text?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 50s on average; the middle half of correct answers take 30s to 1:17.',
  '[
    {"label": "A", "body": "Monarch butterflies have been forced to find new food sources."},
    {"label": "B", "body": "The loss of milkweed is a threat to monarch butterflies."},
    {"label": "C", "body": "Several species are threatened by the disappearance of milkweed."},
    {"label": "D", "body": "Monarch butterflies are central to the health of a variety of ecosystems."}]'::jsonb,
  'B', 'Why B is correct: The text links the monarchs'' decline to the loss of habitat and of "sustenance resources." It then explains that monarchs need milkweed for laying eggs and feeding caterpillars, and that only some milkweed species will do. Losing milkweed therefore puts monarchs at risk.

Why the others are wrong
A: The text says that monarchs depend on milkweed. It does not say that they have found other food.
C: The text discusses only one threatened species, the monarch. The many species it mentions are kinds of milkweed.
D: The text explains what monarchs need, not what they do for ecosystems.',
  'published', 'central_ideas_and_details');

-- Q121 · The death of Africa's oldest baobabs
perform seed_bank_item(
  'ENG-PRACTICE-CID-Q121', 'information_and_ideas',
  'Africa''s baobab trees have soaring, hollow trunks topped by fanlike clusters of leafy branches. While these trees can reach ages over 2000 years, Adrian Patrut, Stephan Woodborne, and colleagues reported in 2018 that some of the longest enduring and most massive of these trees had died. The researchers pinpointed the thirteen oldest and the six largest known baobabs, confirming that nine trees in the former category and five in the latter could no longer be considered living trees. Yet, as of 2018, the researchers had not ascertained why exactly the demise of these trees had occurred.',
  null,
  'Based on the text, what piece of information did Patrut and colleagues confirm in 2018?',
  'medium', 'OnePrep rates this medium: 43% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 44s to 1:37.',
  '[
    {"label": "A", "body": "How several of Africa''s largest and oldest baobabs had died"},
    {"label": "B", "body": "The number of living baobabs aged 2000 years or more"},
    {"label": "C", "body": "How many of the six largest known baobabs had died"},
    {"label": "D", "body": "Whether Africa''s baobab population is likely to increase after 2018"}]'::jsonb,
  'C', 'Why C is correct: The text says that the researchers looked at the six largest known baobabs and confirmed that five of them "could no longer be considered living trees." That is how many of the six had died.

Why the others are wrong
A: "How" the trees died means the cause or manner of their deaths. The text says that the researchers "had not ascertained why exactly" the trees died.
B: The text says that baobabs can live for over 2000 years, but it does not count the living trees of that age.
D: The text reports deaths among certain trees. It makes no prediction about the whole population.',
  'published', 'central_ideas_and_details');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-CID-Q%';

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
    'ENG-PRACTICE-CID-Q1',
    'ENG-PRACTICE-CID-Q2',
    'ENG-PRACTICE-CID-Q3',
    'ENG-PRACTICE-CID-Q4',
    'ENG-PRACTICE-CID-Q5',
    'ENG-PRACTICE-CID-Q6',
    'ENG-PRACTICE-CID-Q7',
    'ENG-PRACTICE-CID-Q8',
    'ENG-PRACTICE-CID-Q9',
    'ENG-PRACTICE-CID-Q10',
    'ENG-PRACTICE-CID-Q12',
    'ENG-PRACTICE-CID-Q13',
    'ENG-PRACTICE-CID-Q14',
    'ENG-PRACTICE-CID-Q15',
    'ENG-PRACTICE-CID-Q16',
    'ENG-PRACTICE-CID-Q17',
    'ENG-PRACTICE-CID-Q18',
    'ENG-PRACTICE-CID-Q19',
    'ENG-PRACTICE-CID-Q20',
    'ENG-PRACTICE-CID-Q22',
    'ENG-PRACTICE-CID-Q23',
    'ENG-PRACTICE-CID-Q24',
    'ENG-PRACTICE-CID-Q25',
    'ENG-PRACTICE-CID-Q26',
    'ENG-PRACTICE-CID-Q27',
    'ENG-PRACTICE-CID-Q28',
    'ENG-PRACTICE-CID-Q29',
    'ENG-PRACTICE-CID-Q30',
    'ENG-PRACTICE-CID-Q32',
    'ENG-PRACTICE-CID-Q33',
    'ENG-PRACTICE-CID-Q34',
    'ENG-PRACTICE-CID-Q35',
    'ENG-PRACTICE-CID-Q36',
    'ENG-PRACTICE-CID-Q37',
    'ENG-PRACTICE-CID-Q38',
    'ENG-PRACTICE-CID-Q39',
    'ENG-PRACTICE-CID-Q40',
    'ENG-PRACTICE-CID-Q41',
    'ENG-PRACTICE-CID-Q42',
    'ENG-PRACTICE-CID-Q43',
    'ENG-PRACTICE-CID-Q44',
    'ENG-PRACTICE-CID-Q45',
    'ENG-PRACTICE-CID-Q46',
    'ENG-PRACTICE-CID-Q47',
    'ENG-PRACTICE-CID-Q48',
    'ENG-PRACTICE-CID-Q49',
    'ENG-PRACTICE-CID-Q50',
    'ENG-PRACTICE-CID-Q51',
    'ENG-PRACTICE-CID-Q52',
    'ENG-PRACTICE-CID-Q53',
    'ENG-PRACTICE-CID-Q54',
    'ENG-PRACTICE-CID-Q55',
    'ENG-PRACTICE-CID-Q56',
    'ENG-PRACTICE-CID-Q57',
    'ENG-PRACTICE-CID-Q58',
    'ENG-PRACTICE-CID-Q59',
    'ENG-PRACTICE-CID-Q60',
    'ENG-PRACTICE-CID-Q61',
    'ENG-PRACTICE-CID-Q62',
    'ENG-PRACTICE-CID-Q63',
    'ENG-PRACTICE-CID-Q64',
    'ENG-PRACTICE-CID-Q65',
    'ENG-PRACTICE-CID-Q66',
    'ENG-PRACTICE-CID-Q67',
    'ENG-PRACTICE-CID-Q68',
    'ENG-PRACTICE-CID-Q69',
    'ENG-PRACTICE-CID-Q70',
    'ENG-PRACTICE-CID-Q71',
    'ENG-PRACTICE-CID-Q72',
    'ENG-PRACTICE-CID-Q73',
    'ENG-PRACTICE-CID-Q74',
    'ENG-PRACTICE-CID-Q75',
    'ENG-PRACTICE-CID-Q76',
    'ENG-PRACTICE-CID-Q77',
    'ENG-PRACTICE-CID-Q78',
    'ENG-PRACTICE-CID-Q79',
    'ENG-PRACTICE-CID-Q80',
    'ENG-PRACTICE-CID-Q81',
    'ENG-PRACTICE-CID-Q82',
    'ENG-PRACTICE-CID-Q83',
    'ENG-PRACTICE-CID-Q84',
    'ENG-PRACTICE-CID-Q85',
    'ENG-PRACTICE-CID-Q86',
    'ENG-PRACTICE-CID-Q87',
    'ENG-PRACTICE-CID-Q88',
    'ENG-PRACTICE-CID-Q89',
    'ENG-PRACTICE-CID-Q90',
    'ENG-PRACTICE-CID-Q91',
    'ENG-PRACTICE-CID-Q92',
    'ENG-PRACTICE-CID-Q93',
    'ENG-PRACTICE-CID-Q94',
    'ENG-PRACTICE-CID-Q95',
    'ENG-PRACTICE-CID-Q96',
    'ENG-PRACTICE-CID-Q97',
    'ENG-PRACTICE-CID-Q98',
    'ENG-PRACTICE-CID-Q99',
    'ENG-PRACTICE-CID-Q100',
    'ENG-PRACTICE-CID-Q101',
    'ENG-PRACTICE-CID-Q102',
    'ENG-PRACTICE-CID-Q103',
    'ENG-PRACTICE-CID-Q104',
    'ENG-PRACTICE-CID-Q105',
    'ENG-PRACTICE-CID-Q106',
    'ENG-PRACTICE-CID-Q107',
    'ENG-PRACTICE-CID-Q108',
    'ENG-PRACTICE-CID-Q109',
    'ENG-PRACTICE-CID-Q110',
    'ENG-PRACTICE-CID-Q111',
    'ENG-PRACTICE-CID-Q112',
    'ENG-PRACTICE-CID-Q113',
    'ENG-PRACTICE-CID-Q114',
    'ENG-PRACTICE-CID-Q115',
    'ENG-PRACTICE-CID-Q116',
    'ENG-PRACTICE-CID-Q117',
    'ENG-PRACTICE-CID-Q118',
    'ENG-PRACTICE-CID-Q119',
    'ENG-PRACTICE-CID-Q120',
    'ENG-PRACTICE-CID-Q121'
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

-- All 118 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-CID-Q1',
    'ENG-PRACTICE-CID-Q2',
    'ENG-PRACTICE-CID-Q3',
    'ENG-PRACTICE-CID-Q4',
    'ENG-PRACTICE-CID-Q5',
    'ENG-PRACTICE-CID-Q6',
    'ENG-PRACTICE-CID-Q7',
    'ENG-PRACTICE-CID-Q8',
    'ENG-PRACTICE-CID-Q9',
    'ENG-PRACTICE-CID-Q10',
    'ENG-PRACTICE-CID-Q12',
    'ENG-PRACTICE-CID-Q13',
    'ENG-PRACTICE-CID-Q14',
    'ENG-PRACTICE-CID-Q15',
    'ENG-PRACTICE-CID-Q16',
    'ENG-PRACTICE-CID-Q17',
    'ENG-PRACTICE-CID-Q18',
    'ENG-PRACTICE-CID-Q19',
    'ENG-PRACTICE-CID-Q20',
    'ENG-PRACTICE-CID-Q22',
    'ENG-PRACTICE-CID-Q23',
    'ENG-PRACTICE-CID-Q24',
    'ENG-PRACTICE-CID-Q25',
    'ENG-PRACTICE-CID-Q26',
    'ENG-PRACTICE-CID-Q27',
    'ENG-PRACTICE-CID-Q28',
    'ENG-PRACTICE-CID-Q29',
    'ENG-PRACTICE-CID-Q30',
    'ENG-PRACTICE-CID-Q32',
    'ENG-PRACTICE-CID-Q33',
    'ENG-PRACTICE-CID-Q34',
    'ENG-PRACTICE-CID-Q35',
    'ENG-PRACTICE-CID-Q36',
    'ENG-PRACTICE-CID-Q37',
    'ENG-PRACTICE-CID-Q38',
    'ENG-PRACTICE-CID-Q39',
    'ENG-PRACTICE-CID-Q40',
    'ENG-PRACTICE-CID-Q41',
    'ENG-PRACTICE-CID-Q42',
    'ENG-PRACTICE-CID-Q43',
    'ENG-PRACTICE-CID-Q44',
    'ENG-PRACTICE-CID-Q45',
    'ENG-PRACTICE-CID-Q46',
    'ENG-PRACTICE-CID-Q47',
    'ENG-PRACTICE-CID-Q48',
    'ENG-PRACTICE-CID-Q49',
    'ENG-PRACTICE-CID-Q50',
    'ENG-PRACTICE-CID-Q51',
    'ENG-PRACTICE-CID-Q52',
    'ENG-PRACTICE-CID-Q53',
    'ENG-PRACTICE-CID-Q54',
    'ENG-PRACTICE-CID-Q55',
    'ENG-PRACTICE-CID-Q56',
    'ENG-PRACTICE-CID-Q57',
    'ENG-PRACTICE-CID-Q58',
    'ENG-PRACTICE-CID-Q59',
    'ENG-PRACTICE-CID-Q60',
    'ENG-PRACTICE-CID-Q61',
    'ENG-PRACTICE-CID-Q62',
    'ENG-PRACTICE-CID-Q63',
    'ENG-PRACTICE-CID-Q64',
    'ENG-PRACTICE-CID-Q65',
    'ENG-PRACTICE-CID-Q66',
    'ENG-PRACTICE-CID-Q67',
    'ENG-PRACTICE-CID-Q68',
    'ENG-PRACTICE-CID-Q69',
    'ENG-PRACTICE-CID-Q70',
    'ENG-PRACTICE-CID-Q71',
    'ENG-PRACTICE-CID-Q72',
    'ENG-PRACTICE-CID-Q73',
    'ENG-PRACTICE-CID-Q74',
    'ENG-PRACTICE-CID-Q75',
    'ENG-PRACTICE-CID-Q76',
    'ENG-PRACTICE-CID-Q77',
    'ENG-PRACTICE-CID-Q78',
    'ENG-PRACTICE-CID-Q79',
    'ENG-PRACTICE-CID-Q80',
    'ENG-PRACTICE-CID-Q81',
    'ENG-PRACTICE-CID-Q82',
    'ENG-PRACTICE-CID-Q83',
    'ENG-PRACTICE-CID-Q84',
    'ENG-PRACTICE-CID-Q85',
    'ENG-PRACTICE-CID-Q86',
    'ENG-PRACTICE-CID-Q87',
    'ENG-PRACTICE-CID-Q88',
    'ENG-PRACTICE-CID-Q89',
    'ENG-PRACTICE-CID-Q90',
    'ENG-PRACTICE-CID-Q91',
    'ENG-PRACTICE-CID-Q92',
    'ENG-PRACTICE-CID-Q93',
    'ENG-PRACTICE-CID-Q94',
    'ENG-PRACTICE-CID-Q95',
    'ENG-PRACTICE-CID-Q96',
    'ENG-PRACTICE-CID-Q97',
    'ENG-PRACTICE-CID-Q98',
    'ENG-PRACTICE-CID-Q99',
    'ENG-PRACTICE-CID-Q100',
    'ENG-PRACTICE-CID-Q101',
    'ENG-PRACTICE-CID-Q102',
    'ENG-PRACTICE-CID-Q103',
    'ENG-PRACTICE-CID-Q104',
    'ENG-PRACTICE-CID-Q105',
    'ENG-PRACTICE-CID-Q106',
    'ENG-PRACTICE-CID-Q107',
    'ENG-PRACTICE-CID-Q108',
    'ENG-PRACTICE-CID-Q109',
    'ENG-PRACTICE-CID-Q110',
    'ENG-PRACTICE-CID-Q111',
    'ENG-PRACTICE-CID-Q112',
    'ENG-PRACTICE-CID-Q113',
    'ENG-PRACTICE-CID-Q114',
    'ENG-PRACTICE-CID-Q115',
    'ENG-PRACTICE-CID-Q116',
    'ENG-PRACTICE-CID-Q117',
    'ENG-PRACTICE-CID-Q118',
    'ENG-PRACTICE-CID-Q119',
    'ENG-PRACTICE-CID-Q120',
    'ENG-PRACTICE-CID-Q121'
     ])
     and q.skill = 'central_ideas_and_details'
     and q.status = 'published';
  if n <> 118 then
    raise exception 'Central Ideas practice questions: % of 118 in the English pool', n;
  end if;
end $check$;
