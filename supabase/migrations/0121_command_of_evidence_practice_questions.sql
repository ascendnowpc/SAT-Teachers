-- ============================================================================
--  0121 — 133 Command of Evidence questions for the practice pool
--
--  The OnePrep Command of Evidence set, into the English practice pool —
--  24 easy, 61 medium, 48 hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → Information and Ideas → Command of Evidence, 197 questions,
--  sent in December 2026 and numbered as OnePrep numbers them.
--
--  WHAT IS LEFT OUT.
--    * Q11, Q21, Q31, Q41 have not been sent; Q52 is incomplete.
--    * Q139 onward have not been sent yet and go in a later migration.
--
--  WHAT GOES WHERE (as in 0113).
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
--    * Q2    "Hass", not "Haas";
--    * Q5    "largely between";
--    * Q6    "that country", not "her native country"; Border of Lights;
--    * Q9    option C "room [was] very like";
--    * Q10   Artificial Life Coach, not AI Life Coach; stray quotation
--            mark;
--    * Q12   quotation marks around the track title in option A;
--    * Q16   "pill bugs", "would be repulsed", "Nearly equal numbers";
--    * Q18   the table covers 2023-2025, and X is at 21-22;
--    * Q20   "475,000-year-old";
--    * Q22   "Mid-Atlantic";
--    * Q23   sugar-rich and sugar-based, not protein-rich and protein-
--            based;
--    * Q25   what Christminster is;
--    * Q26   one sentence reworded;
--    * Q27   option C follows Cavendish more closely;
--    * Q29   "Troodon", not "Troodons";
--    * Q30   "Agnieszka";
--    * Q32   extra slash removed;
--    * Q35, Q92, Q136 the chart alone; OnePrep adds a table of the same
--            numbers;
--    * Q35, Q109 "subarctic";
--    * Q37   Andrew Maynard is a scholar;
--    * Q38, Q54, Q64, Q90 stray and missing periods and words;
--    * Q42   "Reuben";
--    * Q44   the book is The Heir, not Challenge;
--    * Q45, Q70, Q85, Q111 brackets around words that are not the author's;
--    * Q47   the table says 11, not 1, and option B "only half of the
--            episodes";
--    * Q48   "A. Levay"; one row had been split in two;
--    * Q50   the 30 km maximum is not a fact, so it is now conditional;
--    * Q51   "macroalgae", "camtschaticus";
--    * Q56   option D "McQueen's";
--    * Q57   the passage and options say what the chart measures;
--    * Q63, Q81 "table";
--    * Q63, Q67 the unit is in the title; "fast-casual";
--    * Q68   BCE; the surname is Li;
--    * Q69   "published in 1862";
--    * Q71   "three lakes";
--    * Q73   "most likely";
--    * Q74   "known as"; the column is headed "Year";
--    * Q76   one row had been split in two;
--    * Q80   "E. coli";
--    * Q83, Q123 one paragraph had been broken in two;
--    * Q85   Remy de Gourmont; quotation marks in option A;
--    * Q86   the options follow Butler's text;
--    * Q88   an essay from a book published in 1859;
--    * Q89   "The Sea-Wolf";
--    * Q92   "amphibian species";
--    * Q94   "kelvins";
--    * Q95   "kiwis";
--    * Q96   "et al."; "coasts of France and Spain";
--    * Q101  the books are a selection;
--    * Q102  "Aboriginal", "community-by-community";
--    * Q106  Kuhn trained as a physicist;
--    * Q107  "film critic's", "Ben-Hur"; the last column is gross as a
--            percentage;
--    * Q109  "markings";
--    * Q110  "R. D. Boylan";
--    * Q115  messenger RNA, not messenger proteins, delivered to the liver;
--    * Q116  not "2024": Suez and Panama traffic was far lower that year;
--            "Strait of Malacca";
--    * Q117  an 1834 English translation; the novel is older;
--    * Q118  heights of 1,000 to 3,000 meters, not 10,000 to 30,000;
--    * Q119  published in English in 1916; "six-year-old";
--    * Q120  "merit-based";
--    * Q122  the later tennis-ball bars are drawn so that each drop is 40
--            to 50 percent, as the key says;
--    * Q123  "recently founded";
--    * Q124  "species", not "breed"; "high level of physical endurance";
--    * Q125  written in 1830 and first published in 1896;
--    * Q127  "offence", as in the book;
--    * Q128  circa 820, not circa 825;
--    * Q130  "late-stage"; the unit is in the column heading;
--    * Q131  Gordon lives in New York and is not visiting;
--    * Q133  "Groves", as in the book;
--    * Q134  "western Pacific descent"; "one of the most likely";
--    * Q135  missing period in option C.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q1 · Wives and Daughters
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q1', 'information_and_ideas',
  'Wives and Daughters is an 1866 novel by Elizabeth Gaskell. In the novel, two young women named Molly and Cynthia attend a charity ball. Gaskell''s narrator, in depicting these characters, acknowledges a historical distance between the reader and the characters themselves:',
  null,
  'Which quotation from Wives and Daughters most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 82% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 40s to 1:41.',
  '[
    {"label": "A", "body": "\"When Molly and Cynthia were young—before railroads were, and before their consequences, the excursion-trains, which take every one up to London now-a-days, there to see their fill of gay crowds and fine dresses—to go to an annual charity-ball, even though all thought of dancing had passed by years ago, and without any of the responsibilities of a chaperone, was a very allowable and favourite piece of dissipation.\""},
    {"label": "B", "body": "\"So it was, for this was to be a very good ball, people said; and a large party from the Towers was coming, and a duchess in diamonds among the number.\""},
    {"label": "C", "body": "\"Molly, too, though not so good a dancer as Cynthia, and, from her timidity, less graceful and easy, was becoming engaged pretty deeply; and, it must be confessed, she was longing to dance every dance, no matter with whom.\""},
    {"label": "D", "body": "\"Molly felt innocent enough, so she offered no justification of herself, and made no reply. Indeed she was more occupied in watching Cynthia. She could not understand the change that seemed to have come over her. She was dancing, it was true, with the same lightness and grace as before, but the smooth bounding motion, as of a feather blown onwards by the wind, was gone.\""}]'::jsonb,
  'A', 'Why A is correct: The claim is about a gap in time between the reader and the characters. This quotation sets the time "when Molly and Cynthia were young—before railroads were" against "now-a-days," when trains take everyone to London. The narrator is telling readers that the characters lived in an earlier age.

Why the others are wrong
B: This describes the guests expected at the ball. It does not compare the characters'' time with the reader''s.
C: This compares Molly with Cynthia as dancers. It does not mention any difference in time periods.
D: This describes a change that Molly notices in Cynthia during the ball, not a distance between their age and the reader''s.',
  'published', 'command_of_evidence');

-- Q2 · Avocado monoculture in Michoacán
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q2', 'information_and_ideas',
  'Most of the avocados consumed in the United States originate in Michoacán, a state situated on the southwest coast of Mexico. Though a robust avocado market is a boon to Michoacán''s largest producers, environmental history professor Viridiana Hernández Fernández notes that avocados in Michoacán are a monoculture crop (or a crop that dominates an area''s agriculture to the exclusion of other crops) and that monoculture farming introduces its own problems.',
  null,
  'Which finding, if true, would most effectively support Viridiana Hernández Fernández''s claim about avocados in Michoacán?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 48s to 1:46.',
  '[
    {"label": "A", "body": "Land that was once used for a combination of crop types is now being exclusively designated for avocado trees under the monoculture approach of Michoacán''s largest growers."},
    {"label": "B", "body": "Planting only avocado trees on a large parcel of land decreases the fertility of that land over the long term, and this approach is too resource-intensive for smaller growers."},
    {"label": "C", "body": "Recent efforts to diversify Michoacán''s agriculture have emphasized growing peaches, lemons, and other fruits that could be cultivated alongside avocados."},
    {"label": "D", "body": "The Hass avocado is the primary strain of avocado grown in Michoacán, as well as the most popular type of avocado in the United States."}]'::jsonb,
  'B', 'Why B is correct: The claim has two parts: avocados are a monoculture crop, and monoculture "introduces its own problems." This finding covers both. It describes land planted only with avocado trees and names two problems, less fertile soil and a cost in resources that smaller growers cannot meet.

Why the others are wrong
A: This shows that avocado farming is a monoculture, but it does not name any problem that results.
C: This describes efforts to grow other fruits. It does not say what harm monoculture causes.
D: This tells us which kind of avocado is grown and sold. It says nothing about problems with monoculture.',
  'published', 'command_of_evidence');

-- Q3 · Leadership in mouflon flocks
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q3', 'information_and_ideas',
  'Researchers Luis Gómez-Nava, Richard Bon, and Fernando Peruani have determined that flocks of sheep rely on leadership of a dynamic, decentralized sort. No one sheep will remain in a leadership position for long, since the alternation of "leader" and "follower" roles among individual animals allows sheep to achieve (in the researchers'' terms) a "collective intelligence" of a radical sort. Mouflons, the still-living ancestors of today''s domesticated sheep, exhibit similar collective patterns with important variations. Yet for both sheep and mouflons, seemingly inchoate hierarchies appear to ensure the survival of relatively large flocks.',
  'Mouflons, the still-living ancestors of today''s domesticated sheep, exhibit similar collective patterns with important variations.',
  'Which finding, if true, would best support the underlined claim?',
  'hard', 'OnePrep rates this hard: 81% of its users answer it correctly, in 1:17 on average; the middle half of correct answers take 53s to 1:49.',
  '[
    {"label": "A", "body": "Mouflon flocks are composed so that the \"leader\" of a given flock is impossible to discern at a glance, and flocks of sheep are comparable in composition."},
    {"label": "B", "body": "Mouflon flocks and flocks of sheep rely on longstanding knowledge of foraging sites in a manner that grants special authority to the oldest members of a given flock."},
    {"label": "C", "body": "Mouflon flocks are somewhat smaller than flocks of sheep due to the need for maneuverability in the regions favored by mouflons."},
    {"label": "D", "body": "Mouflon flocks, like flocks of sheep, exhibit frequent shifts in which individuals take on leadership roles, though the specific triggers for these shifts differ between the two species."}]'::jsonb,
  'D', 'Why D is correct: The underlined claim says that mouflons show "similar collective patterns with important variations." This finding gives a similarity, frequent changes of leader, and a variation, different triggers for those changes. Both parts of the claim are supported.

Why the others are wrong
A: This gives a likeness between the two kinds of flock but no variation.
B: This gives lasting authority to the oldest animals, which conflicts with the text''s point that no sheep leads for long. It also names no difference between the two.
C: This gives a difference in flock size but no similar pattern of group behavior.',
  'published', 'command_of_evidence');

-- Q4 · New Year's Day
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q4', 'information_and_ideas',
  'In the 1895 poem "New Year''s Day," Alice Moore Dunbar-Nelson personifies the year past and the year ahead as two monarchs. The speaker of this poem addresses the year to come in hope that it will be a source of pleasure:',
  null,
  'Which choice from "New Year''s Day" best illustrates the claim?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 49s on average; the middle half of correct answers take 33s to 1:13.',
  '[
    {"label": "A", "body": "\"The new year now is welcomed noisily / With din and song and shout and clanging bell\""},
    {"label": "B", "body": "\"And wasted moments by the hundred score / Of past years rise like spectres grim / To warn, that these days may not idly glide away.\""},
    {"label": "C", "body": "\"What dost thou hold for me? An aching heart? / Or eyes burnt blind by unshed tears? Or stabs, / More keen because unseen?\""},
    {"label": "D", "body": "\"Be thou a friend, / A tender, loving king—and let me know / The ripe, full sweetness of a happy year.\""}]'::jsonb,
  'D', 'Why D is correct: The speaker talks directly to the coming year ("Be thou a friend") and calls it a "tender, loving king," which matches the image of a monarch. The wish for "the ripe, full sweetness of a happy year" is a hope for pleasure.

Why the others are wrong
A: This describes people celebrating. The speaker does not address the new year or hope for anything from it.
B: This looks back at time wasted in past years and gives a warning, not a hope for pleasure.
C: This does address the new year, but it asks about heartache and tears. It expresses fear, not hope.',
  'published', 'command_of_evidence');

-- Q5 · Railroad track in three countries
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q5', 'information_and_ideas',
  'Industrialization in England occurred largely between 1760 and 1840, according to standard views of the timeframe for the Industrial Revolution. Beyond these decades, industrial infrastructure buildup—much of it involving railroad track expansion—in the United Kingdom at large did not halt by any means, yet other countries industrialized more extensively by the same metric, as ______',
  null,
  'Which choice most effectively uses relevant information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 56% of its users answer it correctly, in 1:34 on average; the middle half of correct answers take 1:06 to 2:13.',
  '[
    {"label": "A", "body": "Germany increased its miles of railroad track by a factor of about 91 from 1840 to 1900, while the United Kingdom expanded its railroad network by a factor of 12.4 during the same period."},
    {"label": "B", "body": "the United States in 1840 had a larger network of railroads, as measured by miles of track, than the United Kingdom did in the same year."},
    {"label": "C", "body": "the United States, the United Kingdom, and Germany all increased their miles of railroad track between 1860 and 1900."},
    {"label": "D", "body": "Germany and the United States saw consistent increases in miles of railroad track between 1840 and 1880, while the United Kingdom witnessed a brief decline in track mileage during this period."}]'::jsonb,
  'A', 'Why A is correct: The statement needs evidence that another country built more track than the United Kingdom did after 1840. Germany went from 350 to 32,000 miles, about 91 times as much. The United Kingdom went from 1,500 to 18,600 miles, 12.4 times as much. The comparison shows much greater growth in Germany over the same years.

Why the others are wrong
B: This is true, but it compares the two countries only in 1840. The statement is about growth after that year.
C: This is true, but it does not show that any country expanded more than the United Kingdom did.
D: This is false. The United Kingdom''s mileage rose from 1,500 to 10,400 to 15,500, with no decline.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q5.png');

-- Q6 · Julia Alvarez's humanitarian work
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q6', 'information_and_ideas',
  'An author whose family hails from the Dominican Republic, Julia Alvarez is perhaps best known for the novels How the Garcia Girls Lost Their Accents (1991) and In the Time of the Butterflies (1994). Both of these books reflect on the history of political turmoil in that country. While writing a paper surveying Alvarez''s life and works, a student claims that Alvarez has led significant humanitarian initiatives rather than simply writing about political change.',
  null,
  'Which finding, if true, would most directly support the student''s claim?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:34.',
  '[
    {"label": "A", "body": "Spanning twenty years of turmoil, How the Garcia Girls Lost Their Accents alludes to the tense relationship between the Dominican Republic and the adjacent nation of Haiti."},
    {"label": "B", "body": "The central characters of How the Garcia Girls Lost Their Accents—including Yolanda, a young woman who in some ways resembles Alvarez herself—flee the Dominican Republic during a time of political chaos."},
    {"label": "C", "body": "In honor of her body of work as a whole, Alvarez received the National Medal of Arts in 2013."},
    {"label": "D", "body": "Alvarez helped to found Border of Lights, an artists'' and writers'' collective that promotes more harmonious relations between Haiti and the Dominican Republic."}]'::jsonb,
  'D', 'Why D is correct: The student claims that Alvarez has led humanitarian work and has not only written about change. Helping to found a group that works for better relations between two countries is an example of that kind of leadership.

Why the others are wrong
A: This is about the subject matter of a novel. The claim is about what Alvarez has done beyond writing.
B: This describes characters and events in a novel, not Alvarez''s own humanitarian work.
C: An award for her body of work honors her writing. It does not show that she led a humanitarian project.',
  'published', 'command_of_evidence');

-- Q7 · Olga in The Three Sisters
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q7', 'information_and_ideas',
  'The Three Sisters is a 1901 play by Anton Chekhov. In the play, a schoolteacher named Olga explains that she still has exceptionally strong memories of a distant event:',
  null,
  'Which quotation from The Three Sisters most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 94% of its users answer it correctly, in 32s on average; the middle half of correct answers take 20s to 52s.',
  '[
    {"label": "A", "body": "\"I remember perfectly that it was early in May and that everything in Moscow was flowering then. It was warm too, everything was bathed in sunshine. Eleven years have gone, and I remember everything as if we rode out only yesterday.\""},
    {"label": "B", "body": "\"I''m always having headaches from having to go to the High School every day and then teach till evening. Strange thoughts come to me, as if I were already an old woman. And really, during these four years that I have been working here, I have been feeling as if every day my strength and youth have been squeezed out of me, drop by drop.\""},
    {"label": "C", "body": "\"But I''ve grown old and very thin, I suppose it''s because I get angry with the girls at school. To-day I''m free. I''m at home. I haven''t got a headache, and I feel younger than I was yesterday.\""},
    {"label": "D", "body": "\"Our sufferings will turn into joy for those who will live after us, happiness and peace will reign on earth, and people will remember with kindly words, and bless those who are living now.\""}]'::jsonb,
  'A', 'Why A is correct: Olga says that "eleven years have gone," so the event is distant. She also says that she remembers "perfectly" and "as if we rode out only yesterday," so the memory is still very strong.

Why the others are wrong
B: Olga describes how tired her teaching has made her. She does not recall a particular event from long ago.
C: This is about how Olga feels today and how she has aged, not about a strong memory.
D: This looks ahead to how people in the future will remember the present. Olga is not recalling a past event.',
  'published', 'command_of_evidence');

-- Q8 · Collective memory in caribou herds
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q8', 'information_and_ideas',
  'Herds of caribou cover distances of thousands of miles in migrating across the Arctic snows, yet memory serves this large deer species well in what could be imperiling conditions otherwise. Over the course of multiple years, caribou herds develop a collective memory of areas with high and low resource availability. For a team of ecological scientists associated with the US National Park Service, tracking 300 female caribou yielded insights about how such recall operates; researcher Eliezer Gurarie, who was associated with the project, concluded that caribou could remember and avoid "the general conditions that led to poor survival" on migration routes.',
  null,
  'Which finding, if true, would best support the conclusion by Eliezer Gurarie?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 1:15 on average; the middle half of correct answers take 51s to 1:50.',
  '[
    {"label": "A", "body": "In periods of widespread food source scarcity, the routes followed by caribou branched off in unexpected directions."},
    {"label": "B", "body": "Caribou continued to follow most of the same paths year after year, with relatively minor variations."},
    {"label": "C", "body": "All of the caribou tracked in the project remained in herds of relatively consistent size."},
    {"label": "D", "body": "Over a period of multiple years, caribou tracks ceased to appear in areas with few food sources."}]'::jsonb,
  'D', 'Why D is correct: Gurarie concluded that caribou remember and avoid conditions that led to poor survival. If tracks stop appearing in areas with little food over several years, the herds have learned where conditions are bad and are staying away from them.

Why the others are wrong
A: Unexpected routes during a shortage could be a search for food in the moment. They do not show that caribou remembered and avoided bad areas.
B: Following the same paths may involve memory, but it does not show that the herds avoided poor conditions.
C: Steady herd size does not tell us what caribou remember or which areas they avoid.',
  'published', 'command_of_evidence');

-- Q9 · Cousin Betty
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q9', 'information_and_ideas',
  'Cousin Betty is an 1846 novel by Honoré de Balzac. In the novel, Monsieur and Madame Marneffe occupy a household that is largely unappealing, though some rooms are much better maintained than others:',
  null,
  'Which quotation from Cousin Betty most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 49s on average; the middle half of correct answers take 34s to 1:12.',
  '[
    {"label": "A", "body": "\"The rooms inhabited by this couple had the illusory appearance of sham luxury seen in many Paris homes, and typical of a certain class of household.\""},
    {"label": "B", "body": "\"The dining-room, badly kept by a single servant, had the sickening aspect of a country inn; everything looked greasy and unclean.\""},
    {"label": "C", "body": "\"Monsieur''s room [was] very like a schoolboy''s, furnished with the bed and fittings remaining from his bachelor days, as shabby and worn as he was.\""},
    {"label": "D", "body": "\"Madame''s room was an exception to the squalid slovenliness that disgraced the living rooms, where the curtains were yellow with smoke and dust.\""}]'::jsonb,
  'D', 'Why D is correct: The claim has two parts: most of the home is unappealing, and some of it is better kept. This quotation shows both. The living rooms have a "squalid slovenliness," and Madame''s room is "an exception" to it.

Why the others are wrong
A: This says that the rooms have a false look of luxury. It does not contrast well-kept rooms with neglected ones.
B: This shows that one room is unappealing but does not mention any room that is better maintained.
C: This describes one more shabby room. It leaves out the part of the claim about better-kept rooms.',
  'published', 'command_of_evidence');

-- Q10 · Şerife Wong's Artificial Life Coach
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q10', 'information_and_ideas',
  'Deemed antagonistic to thoughtful aesthetics by some critics, though seen by other commentators as opening new creative possibilities, artificial intelligence (AI) could, indeed, shape artistic responses in yet another manner entirely. For Turkish-Hawaiian artist Şerife Wong, AI can be used in artistic creation in a manner that is self-aware and satirical, as evinced by her project Artificial Life Coach, which Wong describes as "designed to challenge mainstream narratives" about AI and its applicability to current societal problems.',
  null,
  'Which fact, if true, would best support Wong''s description of the Artificial Life Coach project?',
  'hard', 'OnePrep rates this hard: 52% of its users answer it correctly, in 1:42 on average; the middle half of correct answers take 1:08 to 2:24.',
  '[
    {"label": "A", "body": "The title \"life coach\" in some cases describes a valid career path but is often critiqued as involving questionable and amorphous qualifications."},
    {"label": "B", "body": "Young women in their late teens and early twenties form one of the assumed audiences of Wong''s Artificial Life Coach, and this demographic also represents a larger number of active AI users in contemporary society."},
    {"label": "C", "body": "Wong''s project is accessible in an online format, making it easily mistaken for an AI project that was created without a clear artistic intent."},
    {"label": "D", "body": "Users of the Artificial Life Coach are urged to be skeptical of the lifestyle advice dispensed by the program and, by extension, of comparable advice dispensed by larger AI programs."}]'::jsonb,
  'D', 'Why D is correct: Wong says that the project is meant "to challenge mainstream narratives" about AI and what it can do for society. A program that tells users to doubt its own advice, and the advice of larger AI programs, does exactly that.

Why the others are wrong
A: This questions life coaches as a profession. It does not challenge common ideas about AI.
B: This tells us who the audience is, not how the project challenges what people believe about AI.
C: If people mistake the project for an ordinary AI program, its challenge to mainstream ideas could be missed. This does not support Wong''s description.',
  'published', 'command_of_evidence');

-- Q12 · Solos in jazz recordings
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q12', 'information_and_ideas',
  'Now regarded as classics, jazz recordings by musicians such as Coleman Hawkins, Miles Davis, and John Coltrane drew upon the talents of soloists—including the talent of creating long, improvised sequences that could dominate an entire titled track. Surveying this information, one music critic argues that a jazz solo, rather than merely being understood as an interlude, can constitute more of a given track than any other movement within the music.',
  null,
  'Which choice most effectively uses information from the table to support the music critic''s argument?',
  'medium', 'OnePrep rates this medium: 59% of its users answer it correctly, in 1:33 on average; the middle half of correct answers take 1:03 to 2:13.',
  '[
    {"label": "A", "body": "The tenor saxophone solo in John Coltrane''s version of \"Giant Steps\" lasts for more than three minutes."},
    {"label": "B", "body": "Released in 1959, \"So What\" features a solo that is one minute and 30 seconds long."},
    {"label": "C", "body": "\"Body and Soul\" is three minutes long, and only one 30-second portion does not consist of a tenor sax solo."},
    {"label": "D", "body": "While \"Giant Steps\" features a saxophone solo, \"So What\" features a trumpet solo that lasts for less than a sixth of the entire recording."}]'::jsonb,
  'C', 'Why C is correct: The critic argues that a solo can take up more of a track than anything else in it. In the table, "Body and Soul" lasts 3:00 and its solo lasts 2:30, so only 30 seconds are not the solo. This choice gives both the length of the track and the share that the solo fills.

Why the others are wrong
A: The solo is over three minutes long, but this choice does not give the length of the whole track. Without that, we cannot tell how much of the track the solo fills.
B: This gives only the length of the solo. In a track of 9:22, a solo of 1:30 is a small part.
D: A solo that fills less than a sixth of a recording works against the critic''s argument.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q12.png');

-- Q13 · The influence of The Prince
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q13', 'information_and_ideas',
  'Over the past hundred years or so, books on leadership have constituted a popular subgenre of advice books generally. Several of these, including titles by authors Dale Carnegie, Stephen Covey, and Robert Greene, have become runaway bestsellers, though the current prominence of titles by these authors does not rule out the possibility that other books exerted a more profound influence on the genre. In fact, Machiavelli''s The Prince could possess an influence vastly exceeding that of any title produced by any of these later authors.',
  'Machiavelli''s The Prince could possess an influence vastly exceeding that of any title produced by any of these later authors.',
  'Which choice most effectively uses information from the table to support the underlined statement?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 1:28 on average; the middle half of correct answers take 1:01 to 2:03.',
  '[
    {"label": "A", "body": "The number of copies sold for The Prince is currently unknown but is definitely more than the number of copies sold for The 48 Laws of Power."},
    {"label": "B", "body": "Only four books on leadership have sold at least 2.7 million copies, and The Prince is one of these four."},
    {"label": "C", "body": "While How to Win Friends and Influence People and The 7 Habits of Highly Effective People have sold over 20 million copies each, The Prince has most likely matched the sales of The 7 Habits of Highly Effective People."},
    {"label": "D", "body": "The Prince was published centuries before Carnegie, Covey, and Greene were writing and could have plausibly sold significantly more copies than The 7 Habits of Highly Effective People."}]'::jsonb,
  'D', 'Why D is correct: The table dates The Prince to 1532, about four centuries before the next book, and lists its sales as unknown. That leaves room for it to have sold more than even the best seller in the table, The 7 Habits of Highly Effective People. The careful words "could have plausibly" match the statement''s "could possess."

Why the others are wrong
A: The table gives the sales of The Prince as unknown, so nobody can say that they are "definitely" higher.
B: The table lists only four books, not every book on leadership, and it does not show that The Prince sold 2.7 million copies.
C: The table does not suggest that the sales were equal. Matching another book would also not show an influence "vastly exceeding" it.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q13.png');

-- Q14 · Pinewood derby cars
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q14', 'information_and_ideas',
  'Pinewood derby cars move entirely by accumulating speed and momentum when released from the top of a ramp. Working together in a physics course, a group of students constructed an inclined wooden ramp and a set of pinewood derby cars of different masses, from 100 to 300 grams. These students hypothesized that a car of "medium" mass would move fastest, since cars of very high and very low masses would have trouble accumulating speed.',
  null,
  'Which finding from the students'' experiment would most directly support the hypothesis?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 46s on average; the middle half of correct answers take 32s to 1:08.',
  '[
    {"label": "A", "body": "The students used a single car for the experiment, increasing and decreasing its mass by adding small metal weights."},
    {"label": "B", "body": "A 200-gram car achieved the fastest speed in the students'' experiment."},
    {"label": "C", "body": "A 300-gram car moved much faster than the students had expected."},
    {"label": "D", "body": "The students did not vary the angle of incline for the ramp used in the experiment."}]'::jsonb,
  'B', 'Why B is correct: The cars ranged from 100 to 300 grams, so 200 grams is a medium mass. If that car was the fastest, the result is what the students predicted.

Why the others are wrong
A: This describes a way of setting up the experiment, not a result. It also conflicts with the text, which says that the students built a set of cars.
C: A 300-gram car is the heaviest, and the students expected it to have trouble. If it was much faster than expected, that would weaken the hypothesis.
D: Keeping the ramp the same makes the test fair, but it does not show which car was fastest.',
  'published', 'command_of_evidence');

-- Q15 · Three financial assets
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q15', 'information_and_ideas',
  'Assets that compound, or exhibit increases understood as year-over-year multiples by a roughly consistent ratio, can achieve remarkable long-term growth on a relatively small initial investment. Such assets may also experience greater downturns in the face of economic shocks; after all, the high performance of some compounding investment categories is offset by a high risk profile. Still, for three sample assets recently evaluated by students in a course on financial literacy, a moderate-risk asset achieved the best results over an eight-year interval—with an economic shock occurring just after the third year—because ______',
  null,
  'Which choice most effectively completes the statement with relevant information from the chart?',
  'hard', 'OnePrep rates this hard: 64% of its users answer it correctly, in 1:51 on average; the middle half of correct answers take 1:18 to 2:32.',
  '[
    {"label": "A", "body": "a high rate of compounding ultimately offset the effects of a drawback that had less severe immediate effects on lower-compounding assets."},
    {"label": "B", "body": "each asset experienced declines during periods when all assets were classified as low-risk."},
    {"label": "C", "body": "each of the three assets under consideration achieved a return of over twenty percent, despite pronounced differences in annual compounding."},
    {"label": "D", "body": "a high rate of compounding led the asset to outperform lower-compounding assets for all but one of the one-year intervals considered."}]'::jsonb,
  'A', 'Why A is correct: After year 3, the moderate-risk, high-compounding asset fell the furthest, from about 23 percent to about 6 percent. The low-risk asset fell less, and the lowest-risk asset kept rising. Even so, high compounding carried the moderate-risk asset to nearly 50 percent by year 8, the best result. That explains why it won in spite of the shock.

Why the others are wrong
B: The lowest-risk asset never declined, and the three assets were not all classified as low-risk.
C: All three did end above 20 percent, but this describes what they have in common. It does not explain why one did best.
D: The moderate-risk asset was the lowest of the three in both year 4 and year 5, so it was behind for more than one year.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q15.png');

-- Q16 · Pill bugs and acidity
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q16', 'information_and_ideas',
  'A student hypothesized that pill bugs (Armadillidium vulgare) would be repulsed by the presence of an acid in their environment. To test this hypothesis, the student set up two "choice chambers," small plastic boxes connected by a corridor that allows movement from chamber to chamber.

The student left one chamber unaffected (the control) and sprayed lemon juice (an acid) in the other chamber. Then, the student placed 20 pill bugs in each chamber.',
  null,
  'Which choice most effectively describes data from the table to support the student''s hypothesis?',
  'easy', 'OnePrep rates this easy: 76% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 51s to 1:52.',
  '[
    {"label": "A", "body": "Each chamber had the same number of pill bugs at the beginning of the experiment."},
    {"label": "B", "body": "Nearly equal numbers of pill bugs were in the two chambers at 30 minutes."},
    {"label": "C", "body": "After 120 minutes, most of the pill bugs were in the chamber that had not been sprayed with lemon juice."},
    {"label": "D", "body": "At 150 minutes, no pill bugs remained in the chamber that had been sprayed with lemon juice."}]'::jsonb,
  'C', 'Why C is correct: If acid repels pill bugs, they should move away from the lemon juice. At 120 minutes the table shows 30 pill bugs in the control chamber and only 10 in the high acidity chamber, so most had moved to the side without acid.

Why the others are wrong
A: This is true, but it describes the starting setup. It does not show how the pill bugs reacted to the acid.
B: At 30 minutes the counts were 22 and 18. Nearly equal numbers do not show a clear reaction to the acid.
D: This is false. The table shows 5 pill bugs still in the high acidity chamber at 150 minutes.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q16.png');

-- Q17 · Video-first legal marketing
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q17', 'information_and_ideas',
  'Under "video first" marketing, firms and companies prioritize dynamic recordings rather than treating such content as secondary to static text and images. Lawyers, many of whom are already natural communicators, are among the professionals who have embraced this marketing approach, though "video first" legal marketing must adhere to the same ethical guidelines that traditional ads for law firms have followed. Generally, ads for law firms must provide broad information rather than case-specific legal advice; a strategy that hinges on video content can result in unintentional confusion where these distinctions are concerned.',
  'a strategy that hinges on video content can result in unintentional confusion where these distinctions are concerned.',
  'Which fact, if true, would most directly support the underlined claim?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 1:29 on average; the middle half of correct answers take 59s to 2:10.',
  '[
    {"label": "A", "body": "Audiences who watch a video of a lawyer speaking directly to a camera often assume that the lawyer is giving authoritative guidance on particular court cases."},
    {"label": "B", "body": "Much of the content created by law firms that embrace a \"video first\" advertising approach is meant to show lawyers speaking about broad ideas or engaging in daily tasks."},
    {"label": "C", "body": "Even though video advertising content may seem to be difficult to regulate on some online platforms, most law firms seek to avoid ethical problems arising from \"video first\" advertising."},
    {"label": "D", "body": "Some of the \"video first\" advertisements created by law firms can be easily translated to other formats that do not rely on video recording."}]'::jsonb,
  'A', 'Why A is correct: "These distinctions" are between broad information and advice about a specific case. If viewers often take a lawyer''s video as guidance on particular cases, they are mixing up the two, which is the confusion that the claim describes.

Why the others are wrong
B: This says what the firms mean to show. It does not say that viewers are confused by it.
C: This says that firms try to avoid ethical problems. It does not show that video leads to confusion.
D: Turning a video ad into another format has nothing to do with whether viewers mistake general information for legal advice.',
  'published', 'command_of_evidence');

-- Q18 · Daily use of social media
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q18', 'information_and_ideas',
  'For a course paper on contemporary trends in media and marketing, a college student has researched usage trends for major social media platforms in the US, including the percentage of all US adults with some presence on the platform and the daily active usage (the percent of all users who log in at least once per day). Surveying this information, the student argues that nearly half of all users of some platforms are not daily active users.',
  null,
  'Which choice most effectively uses accurate information from the table to support the student''s argument?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 1:26 on average; the middle half of correct answers take 57s to 2:03.',
  '[
    {"label": "A", "body": "YouTube, WhatsApp, and X all have daily active usage rates that are between 45 percent and 55 percent."},
    {"label": "B", "body": "Facebook represents an anomalous case of a platform with both a high percentage of use among US adults and a high percentage of daily active users."},
    {"label": "C", "body": "YouTube has more US adult users than any other platform, but its rate of daily active usage is below 83 percent."},
    {"label": "D", "body": "A relatively small percentage of all US adults have a presence on TikTok, despite this platform''s daily active usage rate of 62 percent."}]'::jsonb,
  'A', 'Why A is correct: If nearly half of a platform''s users are not active daily, its daily active usage must be close to 50 percent. The table shows 54 for YouTube, 52 for WhatsApp, and 46 for X, all between 45 and 55 percent. That fits the argument for several platforms.

Why the others are wrong
B: Facebook''s daily rate of 70 percent means that only 30 percent of its users are not active daily, well short of half.
C: "Below 83 percent" is too vague. A rate of 80 percent would also fit, so this does not show that nearly half of users are not active daily.
D: With a daily rate of 62 percent, 38 percent of TikTok''s users are not active daily. The choice also focuses on how many adults use TikTok, which is not the argument.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q18.png');

-- Q19 · A Little Cloud
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q19', 'information_and_ideas',
  '"A Little Cloud" is a 1914 short story by James Joyce. In the story, an aspiring poet nicknamed Little Chandler reunites with his friend, the well-traveled writer Ignatius Gallaher. As a result of this meeting, Chandler yearns to follow Gallaher''s adventurous lifestyle:',
  null,
  'Which quotation from "A Little Cloud" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 40s to 1:30.',
  '[
    {"label": "A", "body": "\"He turned to the right towards Capel Street. Ignatius Gallaher on the London Press! Who would have thought it possible eight years before? Still, now that he reviewed the past, Little Chandler could remember many signs of future greatness in his friend.\""},
    {"label": "B", "body": "\"There were so many different moods and impressions that he wished to express in verse. He felt them within him. He tried to weigh his soul to see if it was a poet''s soul.\""},
    {"label": "C", "body": "\"He was beginning to feel somewhat disillusioned. Gallaher''s accent and way of expressing himself did not please him. There was something vulgar in his friend which he had not observed before. But perhaps it was only the result of living in London amid the bustle and competition of the Press.\""},
    {"label": "D", "body": "\"A dull resentment against his life awoke within him. Could he not escape from his little house? Was it too late for him to try to live bravely like Gallaher? Could he go to London?\""}]'::jsonb,
  'D', 'Why D is correct: The claim is that Chandler longs to live as Gallaher does. Here he resents his own life and asks whether he could still "try to live bravely like Gallaher" and "go to London." Those questions show the wish directly.

Why the others are wrong
A: Chandler admires Gallaher''s success here, but he does not say that he wants to live the same way.
B: This is about Chandler''s hope of being a poet. It does not mention Gallaher or an adventurous life.
C: Chandler is put off by Gallaher in this quotation, which is the opposite of longing to follow his example.',
  'published', 'command_of_evidence');

-- Q20 · The logs of Kalambo Falls
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q20', 'information_and_ideas',
  'Described by archaeologist Larry Barham as representing a "disruptive discovery," two logs discovered in the African nation of Zambia might furnish new insights for those who seek to understand the origins of carpentry, building craft, and architecture as we know these traits of human activity. Here, though, there is a twist: the two logs evince signs of having been intentionally crafted to serve a purpose (perhaps, as hinted by Barham and others, a fishing platform), yet some of the researchers who unearthed these 475,000-year-old logs speculate that this prehistoric structure could illustrate carpentry abilities among an intelligent hominid species related to humans rather than among early humans themselves.',
  null,
  'Which fact, if true, would best support the speculation of the researchers?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 1:31 on average; the middle half of correct answers take 1:03 to 2:07.',
  '[
    {"label": "A", "body": "Logs that were crafted much more recently than 475,000 years ago have also been found in Zambia."},
    {"label": "B", "body": "Humans spread throughout Africa only 300,000 years ago and only began building permanent structures shortly after this dispersal began."},
    {"label": "C", "body": "Species known to be human ancestors could be found in Africa as recently as 20,000 years ago."},
    {"label": "D", "body": "Some hominid species exhibited rudimentary tool usage more than 475,000 years ago."}]'::jsonb,
  'B', 'Why B is correct: The researchers suspect that a related species, not humans, shaped the logs 475,000 years ago. If humans spread through Africa and started building only about 300,000 years ago, they came far too late to have made the structure. That leaves another hominid species as the likely builder.

Why the others are wrong
A: Later logs could have been made by anyone. They do not tell us who shaped the much older ones.
C: Knowing that human ancestors were still in Africa 20,000 years ago does not show who was building there 475,000 years ago.
D: This is tempting because it shows that other hominids had some skill. Simple tool use is not carpentry, though, and this fact does not rule out early humans as the builders.',
  'published', 'command_of_evidence');

-- Q22 · Polychaetes and crustaceans in the Gulf of Mexico
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q22', 'information_and_ideas',
  'While scientists Mark A. Shields and Raimundo Blanco-Perez recently provided new figures on the population density of polychaetes (marine worms) in the deep underwater mountain range known as the Mid-Atlantic Ridge, the distribution of these organisms in the much shallower Gulf of Mexico has been well documented for some time. Much the same can be said for crustaceans (marine arthropods with segmented exoskeletons), which when compared to polychaetes in the Gulf of Mexico''s abyssal plain exhibit ______',
  null,
  'Which choice best completes the statement with accurate information from the graph?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 1:41 on average; the middle half of correct answers take 1:10 to 2:20.',
  '[
    {"label": "A", "body": "lower population density, though the population density of crustaceans on the upper slope is greater than the population density of polychaetes in the abyssal plain."},
    {"label": "B", "body": "lower population density, though the population density of crustaceans on the upper slope is greater than the population density of polychaetes on the upper slope."},
    {"label": "C", "body": "greater population density, though the population density of crustaceans on the upper slope is greater than the population density of polychaetes in the abyssal plain."},
    {"label": "D", "body": "greater population density, though the population density of polychaetes on the upper slope is greater than the population density of crustaceans in the abyssal plain."}]'::jsonb,
  'A', 'Why A is correct: In the abyssal plain, the crustacean bar (about 20 per square meter) is shorter than the polychaete bar (about 55), so crustaceans have the lower density there. The crustacean bar for the upper slope (about 155) is taller than the polychaete bar for the abyssal plain, so the second half is accurate too.

Why the others are wrong
B: The first half is right, but the second is not. On the upper slope, crustaceans (about 155) are far less dense than polychaetes (about 470).
C: The second half is right, but the first is not. Crustaceans have a lower density than polychaetes in the abyssal plain.
D: The second half is right, but the first reverses the two abyssal plain bars.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q22.png');

-- Q23 · Ants and the aphids they farm
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q23', 'information_and_ideas',
  'Ants and aphids enter into a mutualistic relationship that initially appears to be beneficial primarily to ants: aphids, which normally represent the smaller of the two insect types, have been found to be raised in pen-like enclosures by ants for the sake of a sugar-rich substance secreted by the aphids and consumed by ants for sustenance. However, Aniek Ivens and Daniel Kronauer claimed, in research published in 2022, that this "herding" or "farming" arrangement imparts benefits to the aphids as well.',
  null,
  'Which fact about ants and aphids, if true, would best support the claim by Ivens and Kronauer?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 48s to 1:42.',
  '[
    {"label": "A", "body": "The \"herding\" scenario involving ants and aphids has not been observed between ants and any other insect species."},
    {"label": "B", "body": "The aphids \"farmed\" by ants consume nearby leaves rather than sugar-based substances."},
    {"label": "C", "body": "A mutualistic relationship might cause both organisms involved in a relationship of this sort to make use of a formerly neglected resource in their environment."},
    {"label": "D", "body": "Aphids that leave the ant-supervised enclosures are highly vulnerable to predation."}]'::jsonb,
  'D', 'Why D is correct: The claim is that aphids gain something from being kept by ants. If aphids that leave the enclosures are easily eaten by predators, then staying inside protects them. Protection is a clear benefit.

Why the others are wrong
A: Whether ants herd other insects does not tell us what the aphids gain.
B: This is about what aphids eat. It does not say that living with ants helps them get food or anything else.
C: This is a general statement about what "might" happen in such relationships. It does not name a benefit that aphids receive from ants.',
  'published', 'command_of_evidence');

-- Q24 · Yoko Ono and traditional painting
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q24', 'information_and_ideas',
  'Japanese-American artist Yoko Ono is well known for avoiding traditional forms of artistic creation, such as oil painting, and for embracing the unconventional idea that performances and events can themselves count as artworks. In a paper for an art history course, a student claims that Ono''s work nonetheless calls to mind conventional forms of paintings, even while avoiding the materials and methods of traditional painted canvases.',
  null,
  'Which piece of information, if true, would most directly support the student''s claim?',
  'medium', 'OnePrep rates this medium: 50% of its users answer it correctly, in 1:31 on average; the middle half of correct answers take 59s to 2:13.',
  '[
    {"label": "A", "body": "Various Ono exhibits have invited visitors to take on interactive roles, from mending broken pottery to painting gallery walls in lush blue hues, as essential aspects of the totalizing \"art\" that Ono promotes."},
    {"label": "B", "body": "In elevating everyday objects such as apples, ladders, and staircases to the status of sculpture, Ono, a conceptual artist, is indebted to the experiments of \"anti-art\" painters and sculptors from the 1910s and 1920s."},
    {"label": "C", "body": "Ono''s Sky TV consists of a television playing (in one version) an image of pink clouds against a lavender sky, an image highly reminiscent of the sunset skies painted by 19th-century artists such as Claude Monet."},
    {"label": "D", "body": "Ono has rarely produced actual sketches or paintings, yet institutions like the Museum of Modern Art (which arguably specializes in these media) have energetically promoted Ono''s work."}]'::jsonb,
  'C', 'Why C is correct: The claim has two parts: Ono''s work recalls conventional paintings, and it does so without using a painter''s materials. Sky TV uses a television instead of paint and canvas, yet its image is "highly reminiscent" of skies painted by artists such as Monet. Both parts are supported.

Why the others are wrong
A: Visitors painting the gallery walls take part in an event. This does not make the work resemble a traditional painting.
B: This links Ono''s work to "anti-art" sculpture made from everyday objects, not to conventional painting.
D: A museum''s support for Ono does not show that the works themselves bring paintings to mind.',
  'published', 'command_of_evidence');

-- Q25 · Jude the Obscure
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q25', 'information_and_ideas',
  'Jude the Obscure is an 1895 novel by Thomas Hardy. In the novel, Jude aspires to leave his small rural hometown and study in the revered university city of Christminster. He becomes confident in his ability to achieve this goal, as his reflections indicate:',
  null,
  'Which quotation from Jude the Obscure most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 57s on average; the middle half of correct answers take 37s to 1:25.',
  '[
    {"label": "A", "body": "\"He was in an enthusiastic mood. He seemed to see his way to living comfortably in Christminster in the course of a year or two, and knocking at the doors of one of those strongholds of learning of which he had dreamed so much.\""},
    {"label": "B", "body": "\"Now and then as he went along he turned to face the peeps of country on either side of him. But he hardly saw them; the act was an automatic repetition of what he had been accustomed to do when less occupied; and the one matter which really engaged him was the mental estimate of his progress thus far.\""},
    {"label": "C", "body": "\"Jude Fawley was pausing in his bedroom with the sloping ceiling, looking at the books on the table, and then at the black mark on the plaster above them, made by the smoke of his lamp in past months.\""},
    {"label": "D", "body": "\"He had anticipated much pleasure in this afternoon''s reading, under the quiet roof of his great-aunt''s house as formerly, where he now slept only two nights a week. But a new thing, a great hitch, had happened yesterday in the gliding and noiseless current of his life.\""}]'::jsonb,
  'A', 'Why A is correct: Jude is "in an enthusiastic mood" and can "see his way" to living in Christminster within "a year or two" and entering one of its "strongholds of learning." He believes that the goal is within reach, which is the confidence that the claim describes.

Why the others are wrong
B: Jude is thinking about "his progress thus far," but the quotation does not say what he concludes or that he feels sure of reaching Christminster.
C: This shows signs of long hours of study. It does not mention Jude''s goal or how confident he is.
D: This describes something new that has interrupted Jude''s reading. It suggests an obstacle, not confidence.',
  'published', 'command_of_evidence');

-- Q26 · Oxygen for space missions
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q26', 'information_and_ideas',
  'Engineers have arrived at estimates of the oxygen requirements for various manned space missions, some of which use vehicles or stations that are already in service (the International Space Station and SpaceX Dragon), others of which were designed for later stages of space exploration (Orion Artemis III and the Lunar Gateway). Of these missions, the one that would require the greatest mass of oxygen is the ______',
  null,
  'Which choice most effectively completes the statement with relevant information from the table?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 42s on average; the middle half of correct answers take 30s to 1:01.',
  '[
    {"label": "A", "body": "365-day mission at the International Space Station."},
    {"label": "B", "body": "10-day SpaceX Dragon mission."},
    {"label": "C", "body": "30-day Orion Artemis III mission."},
    {"label": "D", "body": "365-day mission involving the Lunar Gateway."}]'::jsonb,
  'A', 'Why A is correct: The column for total mission oxygen gives about 2,146 kilograms for the International Space Station. The next highest figure is about 1,226 kilograms, so the space station mission needs the most.

Why the others are wrong
B: The Dragon mission needs 33.6 kilograms, the smallest amount in the table.
C: The Orion Artemis III mission needs 100.8 kilograms, far less than the space station mission.
D: The Lunar Gateway mission also lasts 365 days, but it has a crew of 4 instead of 7 and needs about 1,226 kilograms.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q26.png');

-- Q27 · The Blazing World
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q27', 'information_and_ideas',
  'The Blazing World is a 1666 work of utopian fiction by Margaret Cavendish. In the text, a woman travels to a fantastical country where she is promoted to the position of Empress and takes an active role in promoting new policies:',
  null,
  'Which quotation from The Blazing World most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 83% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 44s to 1:30.',
  '[
    {"label": "A", "body": "\"Entered through the Gate, the Palace it self appear''d in its middle like the Isle of a Church, a mile and a half long, and half a mile broad; the roof of it was all Arched and rested upon Pillars, so artificially placed that a stranger would lose himself therein without a Guide.\""},
    {"label": "B", "body": "\"The Empress, having received information of what concerned both Church and State, passed some time in viewing the Imperial Palace, where she admired much the skill and ingenuity of the Architects.\""},
    {"label": "C", "body": "\"The Empress asked, Why they Arched their Roofs, and made so many Pillars? They replied, That Arches and Pillars did not only grace a Building very much and caused it to appear Magnificent, but made it also firm and lasting.\""},
    {"label": "D", "body": "\"The Empress was very well satisfied with their answers, and after some time, she thought that her new founded societies of the Virtuosos had made good progress in the several Employments she had put them upon.\""}]'::jsonb,
  'D', 'Why D is correct: The claim says that the Empress actively brings in new policies. This quotation mentions "her new founded societies" and "the several Employments she had put them upon." She has set up new groups, given them work, and is judging their progress.

Why the others are wrong
A: This describes the size and design of the palace. The Empress does not appear in it.
B: The Empress receives information and admires the building here. She does not start anything new.
C: The Empress asks about the architecture and hears an answer. Asking a question is not promoting a policy.',
  'published', 'command_of_evidence');

-- Q28 · Marlow in Heart of Darkness
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q28', 'information_and_ideas',
  'Heart of Darkness is an 1899 novel by Joseph Conrad. In the novel, a first-person narrator gathers with several of his friends. All of these characters have worked as sailors, yet one, Marlow, has an adventurous mentality that sets him apart from the others:',
  null,
  'Which quotation from Heart of Darkness most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 40s to 1:29.',
  '[
    {"label": "A", "body": "\"Between us there was, as I have already said somewhere, the bond of the sea. Besides holding our hearts together through long periods of separation, it had the effect of making us tolerant of each other''s yarns—and even convictions.\""},
    {"label": "B", "body": "\"Marlow sat cross-legged right aft, leaning against the mizzen-mast. He had sunken cheeks, a yellow complexion, a straight back, an ascetic aspect, and, with his arms dropped, the palms of hands outwards, resembled an idol.\""},
    {"label": "C", "body": "\"[Marlow] was the only man of us who still ''followed the sea.'' The worst that could be said of him was that he did not represent his class. He was a seaman, but he was a wanderer, too, while most seamen lead, if one may so express it, a sedentary life. Their minds are of the stay-at-home order.\""},
    {"label": "D", "body": "\"To [Marlow] the meaning of an episode was not inside like a kernel but outside, enveloping the tale which brought it out only as a glow brings out a haze, in the likeness of one of these misty halos that sometimes are made visible by the spectral illumination of moonshine. His remark did not seem at all surprising. It was just like Marlow.\""}]'::jsonb,
  'C', 'Why C is correct: This quotation calls Marlow "a wanderer" and contrasts him with most sailors, whose minds are "of the stay-at-home order." It shows both his love of adventure and how it sets him apart from the rest.

Why the others are wrong
A: This is about the bond that the friends share. It does not set Marlow apart.
B: This describes how Marlow looks and sits, not an adventurous way of thinking.
D: This does show something unusual about Marlow, but it concerns how he understands and tells stories, not a taste for adventure.',
  'published', 'command_of_evidence');

-- Q29 · Running speeds of dinosaurs
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q29', 'information_and_ideas',
  'Paleontologists have arrived at estimates of the maximum running speeds attained by various carnivorous dinosaurs. The modeling used to attain these speeds has resulted in high and low estimates, though one student in a university seminar observes that the models establish the maximum speeds within relatively small ranges for some species.',
  null,
  'Which choice best describes statistics from the table that support the student''s observation?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 1:35 on average; the middle half of correct answers take 1:07 to 2:13.',
  '[
    {"label": "A", "body": "The high and low estimates for Compsognathus exhibit a difference of approximately five miles per hour (with estimates for Troodon having a difference of about 11), as do the high and low estimates for multiple other species."},
    {"label": "B", "body": "The high and low estimates for Allosaurus are both lower than the low estimate observed for any other dinosaur species."},
    {"label": "C", "body": "The high estimate for Troodon represents approximately the same rate in miles per hour as the high estimate for Compsognathus."},
    {"label": "D", "body": "The low estimate for each species is above 15 miles per hour, and the high estimate for each species is below 45 miles per hour."}]'::jsonb,
  'A', 'Why A is correct: The observation is that some species have a small gap between their low and high estimates. In the table the gap is 5 for Compsognathus (36 to 41), 5 for Velociraptor (22 to 27), and 4 for Allosaurus (18 to 22). Troodon, at 11, is the exception, which fits the words "for some species."

Why the others are wrong
B: This compares one species with the others, not the gap between a species'' own estimates. It is also inaccurate, since the high estimate for Allosaurus equals the low estimate for Velociraptor.
C: The high estimates of 40 and 41 are close, but this compares two species. It says nothing about the range for either one.
D: This is true, but it describes the whole table. A span from 15 to 45 does not show that any single species has a small range.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q29.png');

-- Q30 · Aging and the sense of smell
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q30', 'information_and_ideas',
  'Agnieszka Sabiniewicz, Malaika Krause, and Thomas Hummel investigated the relationship between aging and sensitivity to various odors, publishing their findings in 2025. These researchers concluded that the sensitivity of the human olfactory system (which detects smells) appears to decline as humans age.',
  null,
  'Which choice most effectively uses data from the table to support the researchers'' conclusion?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 55s on average; the middle half of correct answers take 38s to 1:20.',
  '[
    {"label": "A", "body": "In every age group, the percentage of men reporting an impaired sense of smell was higher than the percentage of women."},
    {"label": "B", "body": "Under half of the men below the age of 80 reported an impaired sense of smell."},
    {"label": "C", "body": "A large percentage of the women ages 80 to 97 reported an impaired sense of smell."},
    {"label": "D", "body": "The percentage of participants reporting an impaired sense of smell increased from younger to older groups for both men and women."}]'::jsonb,
  'D', 'Why D is correct: The conclusion is that the sense of smell declines with age. In the table, impairment rises with every older group: from 4 to 59 percent for women and from 9 to 69 percent for men. This choice describes that rise for both.

Why the others are wrong
A: This is true, but it compares men with women. The conclusion is about age.
B: This gives one fact about men under 80. It does not show a change as people get older.
C: This describes only the oldest group of women. Without a younger group to compare, it does not show a decline with age.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q30.png');

-- Q32 · Aurora Leigh
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q32', 'information_and_ideas',
  'Aurora Leigh is an 1856 poem by Elizabeth Barrett Browning. In the text, Aurora Leigh serves as the narrator. At one point, she emphasizes her enthusiasm for poetry but admits that her own powers as a poet had at times been deficient:',
  null,
  'Which quotation from Aurora Leigh most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 77% of its users answer it correctly, in 53s on average; the middle half of correct answers take 35s to 1:17.',
  '[
    {"label": "A", "body": "\"Ay, and while your common men / Build pyramids, gauge railroads, reign, reap, dine, / And dust the flaunty carpets of the world / For kings to walk on, or our senators, / The poet suddenly will catch them up / With his voice like a thunder\""},
    {"label": "B", "body": "\"My own best poets, am I one with you, / That thus I love you.\""},
    {"label": "C", "body": "\"In those days, though, I never analysed / Myself even. All analysis comes late.\""},
    {"label": "D", "body": "\"And so, like most young poets, in a flush / Of individual life, I poured myself / Along the veins of others, and achieved / Mere lifeless imitations of live verse.\""}]'::jsonb,
  'D', 'Why D is correct: Aurora says that she "poured" herself into poetry "in a flush / Of individual life," which shows her enthusiasm. She then admits that she "achieved / Mere lifeless imitations of live verse," so her own poems fell short. Both parts of the claim are here.

Why the others are wrong
A: This praises the power of poets in general. Aurora does not admit any weakness in her own work.
B: This shows love for other poets and asks whether she is one of them. It does not admit that her poems were lacking.
C: Aurora says that she did not analyze herself, but she does not mention poetry or how well she wrote.',
  'published', 'command_of_evidence');

-- Q33 · How to Observe: Morals and Manners
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q33', 'information_and_ideas',
  'How to Observe: Morals and Manners is an 1838 book by Harriet Martineau. In her text, Martineau depicts her historical era as a time of exceptional progress, noting that international connections have facilitated advances in individual societies:',
  null,
  'Which quotation from How to Observe: Morals and Manners most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 52% of its users answer it correctly, in 1:17 on average; the middle half of correct answers take 50s to 1:52.',
  '[
    {"label": "A", "body": "\"Charity is everywhere. The human heart is always tender, always touched by visible suffering, under one form or another. The form which this charity takes is the great question.\""},
    {"label": "B", "body": "\"Useful arts and inventions spread so rapidly in these days of improving communication, that they are no longer the decisive marks of enlightenment in a people that they were when each nation had the benefit of its own discoveries, and little more.\""},
    {"label": "C", "body": "\"The need of mutual aid, the habit of co-operation caused by interest in social objects, has a good effect upon men''s feelings and manners towards each other; and out of this grows the mutual regard which naturally strengthens into the fraternal spirit.\""},
    {"label": "D", "body": "\"This is as far as any nation has as yet attained—to a warmer than common sympathy among its own members, and compassion for distant sufferers. When the time comes for nations to care for one another, and co-operate as individuals, such a people will be the first to hold out the right hand.\""}]'::jsonb,
  'B', 'Why B is correct: Martineau says that inventions "spread so rapidly in these days of improving communication." She contrasts this with the past, when "each nation had the benefit of its own discoveries, and little more." Her own time is one of progress, and nations now gain from one another''s advances.

Why the others are wrong
A: This says that charity is found everywhere and always. It does not describe her era as special or mention links between nations.
C: This is about people within a society helping one another, not about international connections.
D: This does mention nations working together, but as something still to come ("When the time comes"). The claim is about progress already happening.',
  'published', 'command_of_evidence');

-- Q34 · Grass spiders and noise
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q34', 'information_and_ideas',
  'Pennsylvania grass spiders adjust the structures of the webs that they build depending on the volume of nearby sounds. A given web can be engineered to either dampen or amplify the noise that reaches the spider responsible for the web''s construction. In a study of spiders from different settings (high-noise urban and low-noise rural), biologist Brandi Pessman concluded that Pennsylvania grass spiders originating in different areas will have contrasting responses to ongoing loud noise.',
  null,
  'Which finding about Pennsylvania grass spiders, if true, would best support Pessman''s conclusion?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:38.',
  '[
    {"label": "A", "body": "Spiders from urban areas built sound-dampening webs, but spiders from rural areas built sound-amplifying webs."},
    {"label": "B", "body": "Pennsylvania grass spiders create funnel-shaped webs, and a spider will be alert to small vibrations at different locations on its web."},
    {"label": "C", "body": "The rural environments where the spiders are found do not normally involve the high noise levels associated with urban environments for the same species."},
    {"label": "D", "body": "A spider can selectively modify parts of its web after most of the web has been constructed."}]'::jsonb,
  'A', 'Why A is correct: Pessman concluded that spiders from different areas respond to loud noise in contrasting ways. Urban spiders building webs that reduce sound, while rural spiders build webs that increase it, is a direct contrast between the two groups.

Why the others are wrong
B: This describes the webs of the species as a whole. It does not compare spiders from different areas.
C: This compares noise levels in the two settings, not how the spiders respond to noise.
D: This says that spiders can change their webs. It does not show a difference between urban and rural spiders.',
  'published', 'command_of_evidence');

-- Q35 · Carbon storage by forest type
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q35', 'information_and_ideas',
  'Forests may be broadly classified as tropical (hot climates), temperate (warm to moderate climates), and boreal (chillier to subarctic climates). All of these forest types can be instrumental in removing carbon from the environment, though carbon storage becomes most dependent on the belowground biomass of forest trees in relatively cold climates.',
  'carbon storage becomes most dependent on the belowground biomass of forest trees in relatively cold climates.',
  'Which choice most effectively uses information from the graph to support the underlined statement?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 1:24 on average; the middle half of correct answers take 57s to 2:03.',
  '[
    {"label": "A", "body": "Temperate forests store 150 tons of carbon per hectare in belowground biomass, significantly more carbon per hectare than boreal forests store in aboveground biomass."},
    {"label": "B", "body": "Boreal forests store more tons of carbon per hectare than is stored by either tropical or temperate forests, with the vast majority stored in belowground biomass."},
    {"label": "C", "body": "Tropical forests store relatively little carbon per hectare compared to both boreal forests and temperate forests."},
    {"label": "D", "body": "In boreal forests, there is a larger quantity of belowground biomass than exists in tropical forests."}]'::jsonb,
  'B', 'Why B is correct: Boreal forests grow in the coldest climates of the three. Their belowground bar (about 350) is far taller than their aboveground bar (about 40), so nearly all of their carbon is stored below ground. That is what the underlined statement says about cold climates.

Why the others are wrong
A: The numbers are right, but this compares belowground storage in one forest type with aboveground storage in another. It does not show that cold forests depend most on belowground biomass.
C: This compares total storage only. It says nothing about how much of the carbon is below ground.
D: This is true, but it compares only the belowground amounts. It does not show that boreal forests store most of their carbon there.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q35.png');

-- Q36 · Fly ash and oil spills
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q36', 'information_and_ideas',
  'Under most circumstances, fly ash would be considered a waste product and an environmental hazard. Fly ash itself results from burning coal in power plants, where this powdery substance accumulates in gas-bearing tubes called flues (the name "fly ash" being a slight distortion of "flue ash"). While fly ash must be disposed of and can contaminate groundwater, this substance holds surprisingly great promise for cleaning up oil spills. Researchers Sudipta Seal and Larry Hench have observed that fly ash can undergo a series of chemical modifications that transform it into a semi-solid substance and give it absorbent properties ideal for absorbing crude oil that has been released into the ocean.',
  null,
  'Which piece of information, if true, would best support Seal and Hench''s observation about fly ash?',
  'hard', 'OnePrep rates this hard: 83% of its users answer it correctly, in 1:22 on average; the middle half of correct answers take 1:00 to 1:53.',
  '[
    {"label": "A", "body": "Fly ash particles that have recently been removed from a heated flue are more likely to absorb water than they are to absorb oil."},
    {"label": "B", "body": "Particles with large pores are ideal for absorbing crude oil, but untreated fly ash particles have relatively small pores."},
    {"label": "C", "body": "Raw fly ash particles can be chemically reconfigured to float on salt water and to retain crude oil from the water''s surface."},
    {"label": "D", "body": "Fly ash was proposed as a means of absorbing oil as a result of oil spills at sea, but there have been few studies of the ability of fly ash to remove oil from the surface of lakes and ponds."}]'::jsonb,
  'C', 'Why C is correct: Seal and Hench say that chemical changes can make fly ash good at absorbing crude oil in the ocean. Choice C says that chemically changed fly ash floats on salt water and holds crude oil, which matches each part of the observation.

Why the others are wrong
A: This is about unmodified fly ash, and it says that the ash prefers water to oil. That does not help the observation.
B: This says that untreated fly ash is poorly suited to oil. It does not say that chemical treatment fixes the problem.
D: This tells us how the idea arose and what has not been studied. It gives no evidence that modified fly ash absorbs oil.',
  'published', 'command_of_evidence');

-- Q37 · The original Luddites
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q37', 'information_and_ideas',
  'Originally, "Luddites" were industrial workers who resisted the popularization of factory technologies in Britain during the 1800s. The word "Luddite" is most often employed as an insult today—one leveled at those who resist the adoption of new technologies. Scholar Andrew Maynard, however, claims that the term possesses a complex history and that the 19th-century Luddites themselves were not completely averse to the use of technology.',
  null,
  'Which finding, if true, would most directly support Maynard''s claim?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 59s on average; the middle half of correct answers take 38s to 1:28.',
  '[
    {"label": "A", "body": "On the whole, Luddites were skilled textile factory workers and were skeptical of the benefits of new technologies, not entirely opposed to technological change."},
    {"label": "B", "body": "The original Luddites derived the name of their group from a figure known as Ned Ludd or King Ludd, though it is likely that Ludd himself was imaginary."},
    {"label": "C", "body": "The \"Luddite\" designation was meant to establish solidarity within a group that felt threatened by the power of factory owners."},
    {"label": "D", "body": "Luddites preferred to destroy industrial machinery without directly arguing with employers, even though rumors of confrontational methods circulated."}]'::jsonb,
  'A', 'Why A is correct: Maynard claims that the Luddites were not completely against technology. Choice A says the same thing: they doubted the benefits of new machines but were "not entirely opposed" to change.

Why the others are wrong
B: This explains where the name came from. It does not tell us what the Luddites thought of technology.
C: This is about solidarity against factory owners, not about the Luddites'' attitude to technology.
D: Destroying machines makes the Luddites look more hostile to technology, not less.',
  'published', 'command_of_evidence');

-- Q38 · Varsity and intramural sports
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q38', 'information_and_ideas',
  'Colleges and universities normally recruit varsity sports teams, which compete within leagues consisting of multiple schools. Institutions with sufficient athletic facilities also host intramural sports teams that remain on campus and welcome easygoing participation from across the student body. At one large university, the number of varsity athletes (male and female teams combined) outnumbered the intramural participants for ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 90% of its users answer it correctly, in 37s on average; the middle half of correct answers take 24s to 54s.',
  '[
    {"label": "A", "body": "lacrosse."},
    {"label": "B", "body": "tennis."},
    {"label": "C", "body": "basketball."},
    {"label": "D", "body": "squash."}]'::jsonb,
  'A', 'Why A is correct: Lacrosse is the only sport in the table with more varsity athletes (73) than intramural participants (30).

Why the others are wrong
B: Tennis had 24 varsity athletes and 414 intramural participants, so intramural players were the larger group.
C: Basketball had 30 varsity athletes and 522 intramural participants, so intramural players were the larger group.
D: Squash had 33 varsity athletes and 105 intramural participants, so intramural players were the larger group.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q38.png');

-- Q39 · Wages in Renaissance Italy
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q39', 'information_and_ideas',
  'As Italian city-states flourished in the Renaissance of the fourteenth to seventeenth centuries, urban workers participated in an economy based on wages (rather than direct exchanges of goods or privileges) as the primary means of compensation for work. This "money economy" resulted in multiple economic classes, but these groups could not be distinguished based on wages alone, since ______',
  null,
  'Which completion of the text is best supported by information in the table?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 1:31 on average; the middle half of correct answers take 1:00 to 2:09.',
  '[
    {"label": "A", "body": "members of the professional class normally earned more than the highest paid elite artisans did."},
    {"label": "B", "body": "a silk weaver, one type of skilled artisan, could earn up to 120 florins per year."},
    {"label": "C", "body": "an elite artisan such as a master mason would typically earn less than an elite professional such as a cathedral architect, although elite professionals experienced greater variability in yearly income."},
    {"label": "D", "body": "both a skilled artisan and an elite professional could earn a yearly income of 120 florins."}]'::jsonb,
  'D', 'Why D is correct: The blank must explain why wages alone could not tell the classes apart. A silk weaver (skilled artisan) earned about 120 florins, and 120 also falls within the cathedral architect''s range of about 100 to 400 (elite professional). Two different classes could have the same income.

Why the others are wrong
A: The table does not show this. Medici bank staff earned at most 150 florins, while a master mason earned 150 to 200. It would also separate the classes by wage.
B: This describes one job in one class. It does not show that two classes overlapped.
C: This stresses a difference in pay between two classes, which would help to tell them apart.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q39.png');

-- Q40 · Lowercase music
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q40', 'information_and_ideas',
  'Lowercase, a genre of experimental music, seeks to reinvent listeners'' relationship to seemingly mundane and inconspicuous sounds. Noises resulting from the operations of machinery, from electrical discharge, and from physical movements (breathing, shuffling, and scraping) all become important components of Lowercase compositions. Reviewing this information, a student in a music theory class develops the thesis that many listeners, in the absence of context, find music by Lowercase artists difficult to discern from low-volume noise that is not musical in intent.',
  null,
  'Which quotation from a music critic best supports the student''s thesis?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 1:18 on average; the middle half of correct answers take 56s to 1:51.',
  '[
    {"label": "A", "body": "\"Pioneered by experimental musician Steve Roden, Lowercase remains relatively amorphous as an artistic movement, even though Lowercase music has been in circulation and has resulted in a group album—itself titled Lowercase.\""},
    {"label": "B", "body": "\"Arguably, some of the entries in Lowercase music succeed more readily than others in implying that unstructured noise finally has aesthetic appeal.\""},
    {"label": "C", "body": "\"When exposed, at random, to audio tracks from the 2025 anthology album Lowercase, even those people versed in experimental music are liable to misidentify the various tracks as ambient noise.\""},
    {"label": "D", "body": "\"It is understandable that Lowercase would gain popularity not so much because it is an artistic movement but because some of the works of its practitioners resemble the repetitive, soothing ambient sounds that modern listeners find appealing.\""}]'::jsonb,
  'C', 'Why C is correct: The thesis is that listeners without context cannot easily tell Lowercase music from ordinary noise. In choice C, people hear tracks "at random" (no context) and mistake them for ambient noise. Even experts do so, which makes the support stronger.

Why the others are wrong
A: This is about the history of the movement. It says nothing about what listeners hear.
B: This is about whether noise can be beautiful, not about whether listeners confuse the music with noise.
D: This says that some works resemble ambient sounds and that people like them. It does not say that listeners fail to recognize them as music.',
  'published', 'command_of_evidence');

-- Q42 · How shipworms digest wood
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q42', 'information_and_ideas',
  'Known largely for their destructive effect on wooden docks, piers, and sailing ships, shipworms digest wood much as termites do—though how this digestion proceeded, for shipworms at least, has long remained mysterious. Termites rely on gut microbes to break down tough wood fibers; now, following their close analysis of shipworm digestion, researchers from the University of Massachusetts Amherst claim that shipworms use a similar mechanism to process ingested fragments of wood.',
  null,
  'Which finding, if true, would most effectively support the University of Massachusetts researchers'' claim?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 49s to 1:38.',
  '[
    {"label": "A", "body": "Termites and shipworms are the only animals that can ingest and process lignin, a complex polymer that imparts toughness to wood and plant fibers."},
    {"label": "B", "body": "Reuben Shipway of the University of Massachusetts describes shipworms as \"ecosystem engineers,\" or animals capable of changing their surrounding environment and its ecological balance; the same description is applicable to termites."},
    {"label": "C", "body": "Termites rely on a delicate balance of intestinal microbes to digest wood particles, and shipworms likewise possess intestinal microorganisms that can break down wood fibers."},
    {"label": "D", "body": "Shipworms digest wood particles using a specialized organ called a typhlosole, which does not have a clear equivalent among termites."}]'::jsonb,
  'C', 'Why C is correct: The claim is that shipworms digest wood the way termites do, with the help of gut microbes. Choice C says that shipworms also have intestinal microorganisms that break down wood fibers.

Why the others are wrong
A: This says that both animals can process lignin. It does not say how they do it, so it does not point to microbes.
B: This compares the effects of the two animals on their environment, not their digestion.
D: This points to a difference between shipworms and termites, which works against the claim.',
  'published', 'command_of_evidence');

-- Q43 · Ethan Frome and nature
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q43', 'information_and_ideas',
  'Ethan Frome is a 1911 short novel by Edith Wharton. In the novel, Ethan develops a deep affection for Mattie Silver, a young woman who assists him on his farm. Ethan''s observations of nature suggest his intense response to Mattie, as when Wharton writes,',
  null,
  'Which quotation from Ethan Frome most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 45s to 1:43.',
  '[
    {"label": "A", "body": "\"The winter morning was as clear as crystal. The sunrise burned red in a pure sky, the shadows on the rim of the wood-lot were darkly blue, and beyond the white and scintillating fields patches of far-off forest hung like smoke.\""},
    {"label": "B", "body": "\"[Ethan] fell asleep, and when he woke the chill of the winter dawn was in the room. He felt cold and stiff and hungry, and ashamed of being hungry. He rubbed his eyes and went to the window.\""},
    {"label": "C", "body": "\"There was hardly a branch against the sky or a tangle of brambles on the bank in which some bright shred of memory was not caught. Once, in the stillness, the call of a bird in a mountain ash was so like her laughter that [Ethan''s] heart tightened and then grew large.\""},
    {"label": "D", "body": "\"It seemed to Ethan that his heart was bound with cords which an unseen hand was tightening with every tick of the clock. Twice he opened his lips to speak to Mattie and found no breath.\""}]'::jsonb,
  'C', 'Why C is correct: The claim needs two things: Ethan observing nature, and a strong response to Mattie. In choice C, a bird''s call in a tree sounds so much like "her laughter" that his heart tightens and grows large.

Why the others are wrong
A: This describes a winter morning, but Mattie and Ethan''s feelings do not appear.
B: This is about Ethan being cold, hungry, and ashamed. It has no link to Mattie.
D: This shows a strong response to Mattie, but there is no observation of nature.',
  'published', 'command_of_evidence');

-- Q44 · Nutley and the sale in The Heir
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q44', 'information_and_ideas',
  'The Heir is a 1922 novel by Vita Sackville-West. In the novel, Nutley has arranged the sale of a house and its surrounding lands; he finds the proceedings pleasing even when his involvement is not directly necessary: ______',
  null,
  'Which quotation from The Heir most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 81% of its users answer it correctly, in 49s on average; the middle half of correct answers take 33s to 1:15.',
  '[
    {"label": "A", "body": "\"It was, [Nutley] thought, a stroke of genius to hold the sale in the house itself—to display the furniture in its own surroundings, instead of in the dreary frame of an auction room.\""},
    {"label": "B", "body": "\"People began to filter in. They wandered about, looking at things and consulting their catalogues.\""},
    {"label": "C", "body": "\"Nutley might as well have returned to his office since here there was no longer anything for him to do, but he lingered, with the satisfaction of an impresario.\""},
    {"label": "D", "body": "\"If the weather held for another two days, it would improve the attendance at the sale. London people would come (Nutley had the sudden idea of running a special). Even now, picnic parties were dotted about.\""}]'::jsonb,
  'C', 'Why C is correct: Choice C shows both parts of the claim. There was "no longer anything for him to do," so he was not needed, but he stayed "with the satisfaction of an impresario," so he was pleased.

Why the others are wrong
A: Nutley is pleased with his plan here, but nothing shows that his involvement is unnecessary.
B: This describes the visitors. It says nothing about Nutley.
D: Nutley is still making plans for the sale here, so he is involved.',
  'published', 'command_of_evidence');

-- Q45 · Frost's grindstone
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q45', 'information_and_ideas',
  '"The Grindstone" is a 1922 poem by Robert Frost. In the text, the speaker admits that, in contemplating a grindstone, he has chosen a topic that seems irrelevant to his own life:',
  null,
  'Which quotation from "The Grindstone" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 67% of its users answer it correctly, in 48s on average; the middle half of correct answers take 30s to 1:17.',
  '[
    {"label": "A", "body": "\"Having a wheel and four legs of its own / Has never availed the cumbersome grindstone / To get it anywhere that I can see.\""},
    {"label": "B", "body": "\"[A]nyway, its standing in the yard / Under a ruinous live apple tree / Has nothing any more to do with me.\""},
    {"label": "C", "body": "\"I wondered what machine of ages gone / This represented an improvement on. / For all I knew it may have sharpened spears / And arrowheads itself.\""},
    {"label": "D", "body": "\"Not for myself was I so much concerned. / Oh, no!—although, of course, I could have found / A better way to pass the afternoon / Than grinding discord out of a grindstone.\""}]'::jsonb,
  'B', 'Why B is correct: The claim is that the grindstone seems irrelevant to the speaker''s life. In choice B he says that it "Has nothing any more to do with me."

Why the others are wrong
A: This says that the grindstone never moves. It does not say how it relates to the speaker''s life.
C: The speaker wonders about the history of the machine. He does not call it irrelevant to himself.
D: The speaker says that he could have spent an afternoon better. He is describing time he spent using the grindstone, not a lack of connection to it.',
  'published', 'command_of_evidence');

-- Q46 · Swift's narrator admits a flaw
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q46', 'information_and_ideas',
  'A Tale of a Tub is a 1704 satire by Jonathan Swift. In the text, the narrator acknowledges that some of his writing is flawed, despite his best efforts to write well: ______',
  null,
  'Which quotation from A Tale of a Tub most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 90% of its users answer it correctly, in 47s on average; the middle half of correct answers take 29s to 1:12.',
  '[
    {"label": "A", "body": "\"I have throughout this treatise closely followed the most applauded originals.\""},
    {"label": "B", "body": "\"Though I have been hitherto as cautious as I could, upon all occasions, most nicely to follow the rules and methods of writing laid down by the example of our illustrious moderns, yet has the unhappy shortness of my memory led me into an error, from which I must immediately extricate myself.\""},
    {"label": "C", "body": "\"I have now with much pains and study conducted the reader to a period where he must expect to hear of great revolutions.\""},
    {"label": "D", "body": "\"I hold myself obliged to give as much light as possible into the beauties and excellences of what I am writing, because it is become the fashion and humour most applauded among the first authors of this polite and learned age, when they would correct the ill nature of critical or inform the ignorance of courteous readers.\""}]'::jsonb,
  'B', 'Why B is correct: Choice B has both parts of the claim. The narrator has been "as cautious as I could" in following the rules of good writing, yet his memory has "led me into an error."

Why the others are wrong
A: The narrator says that he has followed good models. He admits no flaw.
C: The narrator mentions his hard work, but he admits no flaw.
D: The narrator wants to point out the "beauties and excellences" of his writing, which is the opposite of admitting a flaw.',
  'published', 'command_of_evidence');

-- Q47 · Steve Urkel on Family Matters
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q47', 'information_and_ideas',
  'When it premiered, the television comedy Family Matters worked as an ensemble series, depicting the misadventures of the members of the fictional Winslow family. That was the plan: low ratings almost led to the cancellation of the series during its first season. Yet, in the character of Steve Urkel—a quirky yet confident teenage neighbor of the Winslows—the series found its savior. Urkel''s winning personality and outlandish physical comedy proved so popular that Urkel was quickly elevated from a minor presence to the show''s central character.',
  'Urkel was quickly elevated from a minor presence to the show''s central character.',
  'Which choice most effectively uses information from the table to support the underlined statement?',
  'medium', 'OnePrep rates this medium: 90% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 43s to 1:26.',
  '[
    {"label": "A", "body": "While the number of episodes of Family Matters fluctuated considerably from season to season, Urkel appeared in roughly the same number of episodes per season starting in the show''s second season."},
    {"label": "B", "body": "After appearing in only half of the episodes during the first season of Family Matters, Urkel appeared in every episode that aired over the next three seasons."},
    {"label": "C", "body": "Urkel appeared in all of the episodes in the second and third seasons of Family Matters; the show''s fourth season had slightly fewer episodes than either of these two seasons."},
    {"label": "D", "body": "Urkel appeared in very few episodes in the second season of Family Matters, but he appeared in all of the episodes for the two subsequent seasons."}]'::jsonb,
  'B', 'Why B is correct: The statement describes a quick rise from a small role to a central one. Choice B shows that change with correct numbers: 11 of 22 episodes in the first season, then every episode in the second, third, and fourth seasons.

Why the others are wrong
A: This starts with the second season, so it leaves out Urkel''s rise. The number of episodes also did not change much (22 to 25).
C: The numbers are right, but there is no first season here, so there is no rise to see.
D: This is not accurate. Urkel appeared in all 25 episodes of the second season.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q47.png');

-- Q48 · The Lemming Cycle
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q48', 'information_and_ideas',
  'Lemmings (small Arctic rodents) experience a recurring pattern of population growth and decline known as the "Lemming Cycle," a phenomenon that Elizabeth A. Levay, Helen Nasser, and colleagues claim is only partially attributable to environmental factors. Despite the massive fluctuations in lemming numbers during a single Cycle, individual Lemming Cycles are of roughly the same duration. A representative Cycle could last ______',
  null,
  'Which completion of the text is best supported by information in the table?',
  'medium', 'OnePrep rates this medium: 44% of its users answer it correctly, in 1:33 on average; the middle half of correct answers take 1:02 to 2:15.',
  '[
    {"label": "A", "body": "more than four years, with a lemming population density of 10 to 50 lemmings per hectare expected for at least two of those years."},
    {"label": "B", "body": "between three and five years, as lemming population densities range from virtually nonexistent to 500 lemmings per hectare."},
    {"label": "C", "body": "one to two years, with external factors playing a larger role in decreasing lemming population density than in driving population density increases."},
    {"label": "D", "body": "a minimum of one year, though longer Cycles could lead to population densities of more than 500 lemmings per hectare."}]'::jsonb,
  'B', 'Why B is correct: Add the phases: 1 year (increase), 1 year (peak), less than 1 year (decline), and 1 to 2 years (crash). The total is a little over 3 years at the least and just under 5 at the most. Density runs from less than 1 per hectare in the crash to 500 at the peak.

Why the others are wrong
A: The increase phase, with 10 to 50 lemmings per hectare, lasts one year, not two.
C: One to two years is the length of the crash phase alone, not of the whole Cycle.
D: One year is the length of a single phase. The table also gives 500 as the top of the range, not more.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q48.png');

-- Q49 · Atomic and ionic radii
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q49', 'information_and_ideas',
  'To form a charged particle, or ion, an atom of a given element will either gain an electron (forming a negatively charged anion) or lose an electron (forming a positively charged cation). The second of these processes normally results in a decrease in atomic radius, as made evident by the fact that ______',
  null,
  'Which choice most effectively uses relevant information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 49% of its users answer it correctly, in 1:39 on average; the middle half of correct answers take 1:05 to 2:21.',
  '[
    {"label": "A", "body": "fluorine and chlorine both form anions with nearly double the atomic radius associated with each atom."},
    {"label": "B", "body": "the ionic radius for lithium is significantly smaller than the atomic radius for either potassium or fluorine."},
    {"label": "C", "body": "the ionic radius of lithium is half the atomic radius for this element, while sodium and potassium exhibit substantial radius decreases when forming ions."},
    {"label": "D", "body": "potassium has a relatively large atomic radius that undergoes a considerable change in size when an atom of this element forms an ion."}]'::jsonb,
  'C', 'Why C is correct: "The second of these processes" is losing an electron to form a cation. Lithium, sodium, and potassium all form cations, and each gets smaller: 152 to 76, 186 to 102, and 227 to 138 picometers.

Why the others are wrong
A: Fluorine and chlorine gain electrons and form anions. That is the first process, and their radii increase.
B: This compares one element''s ion with other elements'' atoms, so it does not show what happens when an atom loses an electron. It is also wrong about fluorine, whose atomic radius (71) is smaller than 76.
D: This mentions only "a considerable change in size." It does not say that the radius decreased, and it covers just one element.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q49.png');

-- Q50 · The Inca road messaging system
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q50', 'information_and_ideas',
  'To convey messages across vast distances, ancient civilizations constructed long roads that could be traveled by messengers (either on horse or on foot) who would relay news from one to the next. If each runner covered at most 30 kilometers in a day, the available evidence would suggest that the Inca Empire''s Qhapaq Ñan road messaging system was reliant on ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 53% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 42s to 1:45.',
  '[
    {"label": "A", "body": "groups of runners numbering eight or more and coordinating their efforts to transmit messages."},
    {"label": "B", "body": "individual runners who would cover the entirety of the road network over the course of several runs."},
    {"label": "C", "body": "messengers individually capable of covering 80 kilometers when in a single group."},
    {"label": "D", "body": "runners assigned individual ranges each consisting of 240 kilometers of the road."}]'::jsonb,
  'A', 'Why A is correct: The table says that messages on the Inca road could travel about 240 kilometers in a day. If one runner covers at most 30 kilometers, it takes at least 240 ÷ 30 = 8 runners, passing the message along, to go that far.

Why the others are wrong
B: The network was 40,000 kilometers long. At 30 kilometers a day, one runner could not cover it in several runs.
C: The 80-kilometer figure belongs to Roman messengers, and it is more than the 30 kilometers that one runner covers.
D: A single runner covering 30 kilometers a day could not handle 240 kilometers in a day.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q50.png');

-- Q51 · Food needs of crab species
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q51', 'information_and_ideas',
  'Crab species can have very different required daily food intake, as explained in part by considerable contrasts in mass and body size. Two crab species that could survive on the same daily kilocalorie intake, though, are the ______',
  null,
  'Which choice most effectively completes the statement with relevant information from the table?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 43s to 1:38.',
  '[
    {"label": "A", "body": "coconut crab and Japanese spider crab."},
    {"label": "B", "body": "coconut crab and Alaskan king crab."},
    {"label": "C", "body": "Alaskan king crab and Dungeness crab."},
    {"label": "D", "body": "Tasmanian giant crab and Dungeness crab."}]'::jsonb,
  'B', 'Why B is correct: Two species can live on the same intake if their ranges overlap. The coconut crab needs 15–25 kilocalories a day and the Alaskan king crab needs 10–18, so an intake of 15 to 18 would suit both.

Why the others are wrong
A: The coconut crab needs at most 25 kilocalories, but the Japanese spider crab needs at least 30.
C: The Dungeness crab needs at most 8 kilocalories, but the Alaskan king crab needs at least 10.
D: The Dungeness crab needs at most 8 kilocalories, but the Tasmanian giant crab needs at least 20.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q51.png');

-- Q53 · London's Frost Fairs
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q53', 'information_and_ideas',
  'During the period of low global temperatures known as the Little Ice Age (approximately 1300 to 1850 CE), residents of London organized "Frost Fairs" that put the central river of this city, the Thames, to innovative uses. Feasting, games, and sales all took place on the iced-over river, and a spectacle meant to demonstrate the strength of the ice itself occurred in ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 55s on average; the middle half of correct answers take 37s to 1:22.',
  '[
    {"label": "A", "body": "1608, the year of the first Frost Fair on record."},
    {"label": "B", "body": "1683, when printing presses were moved onto the ice as part of a Frost Fair."},
    {"label": "C", "body": "1739, the year of a Frost Fair that lasted nine weeks."},
    {"label": "D", "body": "1814, when the last of the Frost Fairs took place."}]'::jsonb,
  'D', 'Why D is correct: The sentence needs the year of a spectacle that showed how strong the ice was. The table says that in 1814, at the final Frost Fair, an elephant was led across the ice "to prove its strength."

Why the others are wrong
A: The table lists football games for 1608, not a test of the ice.
B: The presses were moved onto the ice to sell souvenir cards, not to show its strength.
C: The table lists an ox roast for 1739. It does not say that this was meant to show the strength of the ice.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q53.png');

-- Q54 · Water retention and growth in succulents
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q54', 'information_and_ideas',
  'Known to grow at slow rates, the plants grouped as "succulents" also exhibit high rates of water retention, in some cases rising as high as 90 to 95 percent of all water absorbed. Given these facts, a student hypothesized that succulents with higher rates of water retention will typically exhibit lower growth rates, with the converse (lower rates of water retention, higher growth rates) holding true for other succulents.',
  null,
  'Which choice most effectively uses information from the graph to support the student''s hypothesis?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 1:21 on average; the middle half of correct answers take 57s to 1:53.',
  '[
    {"label": "A", "body": "Compared to Species A, Species C had a higher growth rate and a lower rate of water retention."},
    {"label": "B", "body": "Species B had a growth rate of over 40 percent, but Species A had a growth rate of under 20 percent."},
    {"label": "C", "body": "Species C had a higher rate of water retention than Species B and a lower rate of water retention than Species A."},
    {"label": "D", "body": "None of the three succulent species had a water retention rate under 80 percent or a growth rate above 50 percent."}]'::jsonb,
  'A', 'Why A is correct: The hypothesis links two measurements: when water retention is lower, growth is higher. Choice A compares two species on both. Species C retains less water than Species A (about 92 percent against 97) and grows faster (about 26 percent against 18).

Why the others are wrong
B: This gives growth rates only, so it cannot show a link with water retention.
C: This gives water retention rates only, so it cannot show a link with growth.
D: This gives limits for all three species together. It does not show that one rate falls as the other rises.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q54.png');

-- Q55 · Water treatment chemicals
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q55', 'information_and_ideas',
  'Treating water to make it safe for everyday consumption requires any of a few different substances for the effective removal of contaminants. Some of these substances can serve roughly the same purpose: for instance, ______',
  null,
  'Which choice most effectively uses relevant and accurate information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 81% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 39s to 1:28.',
  '[
    {"label": "A", "body": "the combined global production of ammonia and chlorine, in millions of metric tons, is nearly equivalent to the total global production of sulfuric acid."},
    {"label": "B", "body": "ammonia and chlorine combine in a process known as chloramination."},
    {"label": "C", "body": "sulfuric acid can be useful in adjusting the pH of water, while chlorine can oxidize organic contaminants."},
    {"label": "D", "body": "chlorine and sodium hypochlorite can both aid in the disinfection of water."}]'::jsonb,
  'D', 'Why D is correct: The sentence needs an example of two substances with the same purpose. The table lists chlorine as the primary disinfectant and sodium hypochlorite as an alternative to chlorine for disinfection.

Why the others are wrong
A: This is about how much of each substance is produced, not about its purpose.
B: This says that two substances are used together in one process, not that either one could do the same job.
C: This gives two substances with different purposes.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q55.png');

-- Q56 · Widows and other films of its time
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q56', 'information_and_ideas',
  'For a class on contemporary cinema, a student is writing an analysis of the film Widows, a 2018 crime drama directed by Steve McQueen. The student''s central argument is that Widows, though the work of a talented director, resembles other films that were released at roughly the same time.',
  null,
  'Which quotation from a film critic would be most relevant to the student''s central claim?',
  'easy', 'OnePrep rates this easy: 60% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 41s to 1:29.',
  '[
    {"label": "A", "body": "\"Watching Widows, with its multilayered plot, is more like reading an intricate crime novel than like watching a movie.\""},
    {"label": "B", "body": "\"In its combination of suspense and social conscience, Widows resembles the ruminative crime dramas of an earlier generation.\""},
    {"label": "C", "body": "\"Within one year, two heist thrillers—Steve McQueen''s Widows and Gary Ross''s Ocean''s Eight—hit theaters. Both featured all-star casts, but only McQueen''s was imbued with genius.\""},
    {"label": "D", "body": "\"Widows was a refreshing corrective to the crime genre''s tendency to assign its starring roles to men: McQueen''s female characters command both screentime and psychological interest.\""}]'::jsonb,
  'C', 'Why C is correct: The argument has two parts: McQueen is talented, and Widows resembles films from about the same time. Choice C covers both. It pairs Widows with another heist thriller of the same year that also had an all-star cast, and it credits McQueen''s film with "genius."

Why the others are wrong
A: This compares Widows to a novel, not to other films.
B: This compares Widows to films of "an earlier generation," not to films of the same time.
D: This says that Widows differs from other crime films, which works against the claim.',
  'published', 'command_of_evidence');

-- Q57 · Testing two antibiotics
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q57', 'information_and_ideas',
  'To determine the extent to which a given treatment inhibits the growth of bacteria, biomedical researchers resort to a test known as the disk diffusion method. A small disk laced with an antibacterial compound will be placed on a base of nutrient agar, a growth medium for a bacterial strain that will then be cultivated in the same dish. The potency of the antibacterial compound is determined by the zone of inhibition (or area where bacteria fail to propagate) around the disk, and the radius of this zone can signal the efficacy of an antibiotic, as in one recent experiment indicating ______',
  null,
  'Which choice most effectively uses data from the graph to complete the statement?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 2:00 on average; the middle half of correct answers take 1:22 to 2:48.',
  '[
    {"label": "A", "body": "higher vulnerability to penicillin than to ciprofloxacin in the more resistant strain of bacteria."},
    {"label": "B", "body": "a greater absolute difference between two strains of bacteria in resistance to penicillin than in resistance to ciprofloxacin."},
    {"label": "C", "body": "similar levels of resistance to penicillin and to ciprofloxacin in both strains of bacteria."},
    {"label": "D", "body": "complete resistance to penicillin in one strain of bacteria, despite the absence of such resistance to ciprofloxacin in either strain."}]'::jsonb,
  'B', 'Why B is correct: A larger zone means that the antibiotic works better against that strain. For penicillin, the two strains differ by 20 millimeters (26 against 6). For ciprofloxacin, they differ by only 4 (22 against 18). The gap between the strains is much larger for penicillin.

Why the others are wrong
A: Strain B is the more resistant strain, and its zone is smaller for penicillin (6) than for ciprofloxacin (18). It is less vulnerable to penicillin, not more.
C: Strain B reacts very differently to the two antibiotics (6 against 18), so its resistance to them is not similar.
D: Strain B still has a 6-millimeter zone around the penicillin disk. Complete resistance would mean no zone at all.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q57.png');

-- Q58 · Vivian's surroundings in The Crux
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q58', 'information_and_ideas',
  'The Crux is a 1911 novel by Charlotte Perkins Gilman. In the novel, a young woman named Vivian contemplates scenery that she knows well; observing these surroundings makes Vivian feel dissatisfied:',
  null,
  'Which quotation from The Crux most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 1:21.',
  '[
    {"label": "A", "body": "\"When Vivian reached her own gate she leaned her arms upon it and looked first one way and then the other, down the long, still street. The country was in sight at both ends—the low, monotonous, wooded hills that shut them in. It was all familiar, wearingly familiar.\""},
    {"label": "B", "body": "\"Vivian set her lips patiently. She had long since learned how widely she differed from both father and mother, and preferred silence to dispute.\""},
    {"label": "C", "body": "\"Here was [Vivian''s] mother, busy, responsible, serving creamed codfish and hot biscuit; her father, eating wheezily, and finding fault with the biscuit, also with the codfish; her grandmother, bright-eyed, thin-lipped and silent. Vivian got on well with her grandmother, though neither of them talked much.\""},
    {"label": "D", "body": "\"All her life Vivian had longed for more loving, both to give and take; but no one ever imagined it of her, she was so quiet and repressed in manner.\""}]'::jsonb,
  'A', 'Why A is correct: In choice A, Vivian looks at the street and the hills, which she knows well. The words "monotonous," "shut them in," and "wearingly familiar" show that the view leaves her dissatisfied.

Why the others are wrong
B: This is about Vivian''s differences with her parents, not about scenery.
C: This describes Vivian''s family at a meal, not scenery, and it does not say that she is dissatisfied.
D: Vivian is dissatisfied here, but with a lack of love. She is not looking at any scenery.',
  'published', 'command_of_evidence');

-- Q59 · Planets around white dwarfs
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q59', 'information_and_ideas',
  'When a typical star reaches the final stage of its lifecycle, it collapses to a relatively cold, relatively dim star type known as a "white dwarf." Previously, researchers had assumed white dwarfs would emit too little heat and light to foster life on orbiting planets. A computer simulation by astrophysicist Aomawa Shields and colleagues, though, led to a contrary conclusion: the emitted heat and light of white dwarfs may reach just the right levels to facilitate life.',
  null,
  'Which finding, if true, would most directly support the conclusion reached through Shields and colleagues'' simulation?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 57s on average; the middle half of correct answers take 38s to 1:25.',
  '[
    {"label": "A", "body": "By most estimates, the Milky Way galaxy contains 10 billion white dwarfs."},
    {"label": "B", "body": "The stars that collapse to form white dwarfs are much larger and brighter than the Sun currently is."},
    {"label": "C", "body": "Rocky planets with surface temperatures comparable to temperatures on Earth have been detected orbiting white dwarfs."},
    {"label": "D", "body": "White dwarf stars consist of dense matter that contracts further over time."}]'::jsonb,
  'C', 'Why C is correct: The conclusion is that white dwarfs may give off the right amount of heat and light for life. Finding planets around them with surface temperatures like Earth''s would show that white dwarfs can warm a planet enough.

Why the others are wrong
A: This tells us how many white dwarfs there are, not whether they can support life.
B: This is about the stars before they became white dwarfs.
D: This is about what white dwarfs are made of, not about the heat and light they give off.',
  'published', 'command_of_evidence');

-- Q60 · Debt to GDP ratios
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q60', 'information_and_ideas',
  'A country''s debt to GDP (gross domestic product) ratio can be understood as signaling that country''s ability to pay back its debts; higher ratios indicate higher risks of defaulting on debt obligations and thus triggering repercussions such as an economic recession or widespread unemployment. For this reason, countries typically seek to cultivate low debt to GDP ratios, with 60% as an ideal level for a democratic country. At recent rates of change, however, this benchmark will continue to elude even those nations that are making progress towards reducing their debt to GDP ratios, with ______',
  null,
  'Which choice most effectively completes the statement using relevant information from the table?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 1:49 on average; the middle half of correct answers take 1:16 to 2:30.',
  '[
    {"label": "A", "body": "the possibility that the ratios for the United States and Italy will be nearly identical at some point in the near future."},
    {"label": "B", "body": "the likelihood that Canada''s and France''s ratios will continue to increase incrementally, yielding a slightly higher ratio for France."},
    {"label": "C", "body": "Japan''s current rate of decrease unable to bring the country''s ratio below 100% at any point in the next two decades."},
    {"label": "D", "body": "Italy''s likelihood of lowering its ratio outstripping the prospects of other democracies in achieving lower ratios of their own."}]'::jsonb,
  'C', 'Why C is correct: The sentence needs a country that is reducing its ratio but will still miss the 60% goal. Japan''s ratio is 237% and falls by 3 points a year. After 20 years it would be about 177%, still far above both 100% and 60%.

Why the others are wrong
A: This compares two countries with each other. It does not show a country that is making progress but missing the 60% goal.
B: Canada''s and France''s ratios are rising, so these countries are not making progress.
D: This is about Italy doing better than others. It does not show that the 60% goal stays out of reach.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q60.png');

-- Q61 · Washington on optimism and pessimism
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q61', 'information_and_ideas',
  'Character Building is a 1902 book by Booker T. Washington. In the book, Washington argues that neither pure optimism nor pure pessimism can lead to meaningful achievement. Those who hope to make meaningful contributions to society must instead balance positive and negative mindsets:',
  null,
  'Which quotation from Character Building most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 91% of its users answer it correctly, in 47s on average; the middle half of correct answers take 28s to 1:17.',
  '[
    {"label": "A", "body": "\"I think I am right in saying that the persons who accomplish most in this world, those to whom on account of their helpfulness the world looks most for service—those who are most useful in every way—are those who are constantly seeing and appreciating the bright side as well as the dark side of life.\""},
    {"label": "B", "body": "\"It is comparatively easy to perform almost any kind of work, but the value of any work is in having it performed so that the desired results may be most speedily reached, and in having the means with which the worker labours arranged so as to meet certain ends.\""},
    {"label": "C", "body": "\"You ought to realize that your actions will not affect yourselves alone. In this age it is almost impossible for a man to live for himself alone. On every side our lives touch those of others; their lives touch ours. Even if it were possible to live otherwise, few would wish to.\""},
    {"label": "D", "body": "\"A narrow life, a selfish life, is almost sure to be not only unprofitable but unhappy. The happy people and the successful people are those who go out of their way to reach and influence for good as many persons as they can.\""}]'::jsonb,
  'A', 'Why A is correct: Choice A says that the people who "accomplish most" and are most useful see "the bright side as well as the dark side of life." That is the balance of positive and negative mindsets in the claim.

Why the others are wrong
B: This is about doing work efficiently, not about optimism or pessimism.
C: This is about how our lives affect other people, not about balancing two mindsets.
D: This is about helping others instead of being selfish. It does not mention a balance of positive and negative thinking.',
  'published', 'command_of_evidence');

-- Q62 · Liu Venti and Pau Tsu in San Francisco
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q62', 'information_and_ideas',
  '"Children of Peace" is a 1912 short story by Sui Sin Far. In the story, Liu Venti and Pau Tsu are a young husband and wife who have relocated from China to the United States, a life change that the two immigrants see as both challenging and fulfilling:',
  null,
  'Which quotation from "Children of Peace" most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 39s to 1:26.',
  '[
    {"label": "A", "body": "\"[Liu Venti and Pau Tsu] sat beneath the shade of a cluster of tall young pines forming a perfect bower of greenness and coolness on the slope of Strawberry hill. Their eyes were looking ocean-wards, following a ship nearing the misty horizon. Very serious were their faces and voices.\""},
    {"label": "B", "body": "\"That ship, sailing from west to east, carried from each a message to his and her kin—a message which humbly but firmly set forth that [Liu Venti and Pau Tsu] were resolved to act upon their belief and to establish a home in the new country.\""},
    {"label": "C", "body": "\"The last little scholar of Pau Tsu''s free class for children was pattering out of the front door when Liu Venti softly entered the schoolroom. Pau Tsu was leaning against her desk, looking rather weary. She did not hear her husband''s footstep, and when he approached her and placed his hand upon her shoulder she gave a nervous start.\""},
    {"label": "D", "body": "\"It was seven years since Liu Venti and Pau Tsu had begun their work in San Francisco''s Chinatown; seven years of struggle and hardship, working and waiting, living, learning, fighting, failing, loving—and conquering.\""}]'::jsonb,
  'D', 'Why D is correct: The claim says that their new life is both challenging and fulfilling. Choice D gives both sides: "struggle and hardship" and "failing," but also "loving—and conquering."

Why the others are wrong
A: The couple look serious as they watch a ship. Nothing shows that their new life is hard or rewarding.
B: This tells us that they decided to stay. It does not describe what their life is like.
C: Pau Tsu looks weary, which hints at difficulty, but nothing shows fulfillment.',
  'published', 'command_of_evidence');

-- Q63 · Coral bleaching in three regions
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q63', 'information_and_ideas',
  'Global heat stress events cause ocean temperatures to rise, leading coral to exhibit bleaching (a loss of beneficial symbiotic algae that results in a whitish color). This state renders coral reefs vulnerable to massive area loss. While indeed concerned about coral bleaching patterns, ecologists who have observed global heat stress events of the past few years have concluded that the severity of bleaching differs from region to region even during a single global event.',
  null,
  'Which choice most effectively uses data from the table to support the ecologists'' conclusion?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 45s to 1:55.',
  '[
    {"label": "A", "body": "Compared to reefs in Southeast Asia and in the Caribbean, the Great Barrier Reef exhibited a lower bleaching percentage in 1998 and a higher bleaching percentage in 2016."},
    {"label": "B", "body": "The Great Barrier Reef, reefs in Southeast Asia, and reefs in the Caribbean all experienced greater percentages of coral bleaching in 2016 than in 1998."},
    {"label": "C", "body": "The Great Barrier Reef exhibited a slightly higher percentage of coral bleaching than did reefs in Southeast Asia or the Caribbean in 1998."},
    {"label": "D", "body": "Like other reef systems, reefs in Southeast Asia exhibited a percentage of coral bleaching greater than 20 percent in 1998 and greater than 50 percent in 2016."}]'::jsonb,
  'A', 'Why A is correct: The conclusion is that bleaching differs between regions during the same event. Choice A compares the regions within each event: the Great Barrier Reef had the lowest percentage in 1998 (25) and the highest in 2016 (90).

Why the others are wrong
B: This compares one event with another. It does not show a difference between regions during a single event.
C: This is not accurate. The Great Barrier Reef had the lowest percentage in 1998, not the highest.
D: This says what the regions have in common, not how they differ.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q63.png');

-- Q64 · Clothing in ancient Asia
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q64', 'information_and_ideas',
  'Garments that survive from various ancient civilizations consist of a primary fabric base decorated with various materials, from ornaments to specialized dyes. For example, clothing makers from China''s Han Dynasty used a primary base of ______',
  null,
  'Which choice most effectively completes the example with relevant information from the table?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 36s on average; the middle half of correct answers take 24s to 58s.',
  '[
    {"label": "A", "body": "silk fibers, along with bast fiber decorations."},
    {"label": "B", "body": "copper wires, with decorations made from either silk or gold leaf."},
    {"label": "C", "body": "silk fibers with gold leaf decorations."},
    {"label": "D", "body": "dyed cotton, which would then be decorated with bast fibers."}]'::jsonb,
  'C', 'Why C is correct: In the row for Han Dynasty China, the primary fiber base is silk, and the decorative materials include gold leaf.

Why the others are wrong
A: Silk is right, but bast fibers are listed as a primary fiber for Kofun Period Japan, not as a decoration in China.
B: This reverses the columns. Copper wires were a decoration, and silk was the base.
D: Cotton is the base listed for the Indus Valley, and bast fibers are listed for Japan.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q64.png');

-- Q65 · Confirmed and candidate exoplanets
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q65', 'information_and_ideas',
  'Exoplanets, or planetary bodies orbiting stars other than our Sun, currently fall into a few categories. Many exoplanets have been initially detected by indirect means (signals as they transit in front of their parent stars) that have then been verified, though others that have been "detected" indirectly and could represent false signals are classified as TESS candidates. Currently, there are more confirmed Neptune-like exoplanets than confirmed gas giant exoplanets, though this situation would change if ______',
  null,
  'Which choice most effectively uses accurate information from the chart to complete the statement?',
  'hard', 'OnePrep rates this hard: 76% of its users answer it correctly, in 1:41 on average; the middle half of correct answers take 1:12 to 2:20.',
  '[
    {"label": "A", "body": "roughly 500 of the TESS candidate gas giant exoplanets and none of the TESS candidate Neptune-like exoplanets are later classified as confirmed exoplanets."},
    {"label": "B", "body": "some of the confirmed Earth-like exoplanets are later reclassified as either gas giants or Neptune-like exoplanets."},
    {"label": "C", "body": "the number of TESS candidate gas giant exoplanets continues to exceed the number of TESS candidate Neptune-like exoplanets, as well as the number of TESS candidate super-Earth exoplanets."},
    {"label": "D", "body": "no further TESS candidates are detected in either the Neptune-like category or the super-Earth category."}]'::jsonb,
  'A', 'Why A is correct: The chart shows about 1,950 confirmed gas giants and about 2,150 confirmed Neptune-like planets. Adding roughly 500 gas giants would bring them to about 2,450. If no Neptune-like candidates were confirmed, gas giants would then be the larger confirmed group.

Why the others are wrong
B: This does not say how many planets would move to each group, so it does not show that gas giants would pull ahead.
C: This is not accurate. The chart shows far fewer gas giant candidates than Neptune-like candidates.
D: Finding no new candidates would not change the number of confirmed planets in either group.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q65.png');

-- Q66 · Edmonia Lewis's sculptures
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q66', 'information_and_ideas',
  'Born in 1844, Edmonia Lewis was a sculptor of Black and Native American descent. One art historian claims that Lewis''s mature works from the 1860s and 1870s simultaneously exhibit mastery of prominent sculptural techniques and depict subjects that other sculptors of her generation typically overlooked.',
  null,
  'Which finding, if true, would most directly support the art historian''s claim?',
  'hard', 'OnePrep rates this hard: 62% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 50s to 1:46.',
  '[
    {"label": "A", "body": "When Lewis worked in marble, she took control of all stages of the creative process, from creating prototypes to carving the final sculpture itself; other sculptors who specialized in marble typically created prototypes and then relied on assistants or craftsmen to complete much of the actual carving."},
    {"label": "B", "body": "In a creatively fertile period in the 1870s, Lewis often worked in marble, a material long associated with the sculptures of classical antiquity."},
    {"label": "C", "body": "Lewis''s sculptures from the 1870s included The Old Arrow Maker, one of several Lewis compositions that rendered Native Americans in marble."},
    {"label": "D", "body": "Lewis''s marble sculptures from the 1860s and 1870s displayed expert command of the sculptural techniques used by her contemporaries while depicting Native American subjects that those contemporaries rarely selected."}]'::jsonb,
  'D', 'Why D is correct: The claim has two parts: Lewis mastered prominent techniques, and she chose subjects that others overlooked. Choice D supports both. It mentions "expert command" of her contemporaries'' techniques and subjects that they "rarely selected."

Why the others are wrong
A: This is about how Lewis worked. It says nothing about her subjects.
B: This names the material she used. It does not show mastery or unusual subjects.
C: This names a subject, but it does not say that other sculptors overlooked it, and it does not mention her mastery of technique.',
  'published', 'command_of_evidence');

-- Q67 · The 30-30-30 Rule for restaurants
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q67', 'information_and_ideas',
  'Restaurants sometimes operate according to the "30-30-30 Rule," a precept indicating how a restaurant should allocate its expenses. By this principle, thirty percent of a restaurant''s budget should be dedicated to overhead (facilities, insurance, and other operational costs), thirty percent to food purchases, and thirty percent to wages. Four restaurants in a large city display departures from this principle, yet a closer alignment with the recommended proportions would occur if ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 85% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 49s to 1:41.',
  '[
    {"label": "A", "body": "the Greek carry-out restaurant allocated more of its budget to food and less of its budget to wages."},
    {"label": "B", "body": "the Turkish carry-out restaurant allocated more of its budget to food and less of its budget to wages."},
    {"label": "C", "body": "the Turkish carry-out restaurant allocated more of its budget to food and less of its budget to overhead."},
    {"label": "D", "body": "the Italian fast-casual restaurant allocated more of its budget to overhead and less of its budget to food."}]'::jsonb,
  'D', 'Why D is correct: The target for each category is 30 percent. The Italian restaurant spends 27 percent on overhead, which is too low, and 33 percent on food, which is too high. Raising the first and lowering the second moves both toward 30.

Why the others are wrong
A: The Greek restaurant already spends more than 30 percent on food (32) and less than 30 on wages (25). Both changes would move it further from the rule.
B: The Turkish restaurant already spends more than 30 percent on food (33) and less than 30 on wages (27). Both changes would move it further from the rule.
C: Spending less on overhead (36) would help, but the Turkish restaurant already spends too much on food (33).',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q67.png');

-- Q68 · The Terra Cotta Army debate
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q68', 'information_and_ideas',
  'The meticulous sculptures of the Terra Cotta Army have long been considered marvels of ancient Chinese art and, recently, have inspired controversy. In a 2016 interview, archaeologist Li Xiuzhen cited the third-century BCE Army as proof of a longstanding relationship between China and European civilizations. However, classicists Johanna Hanink and Felipe Rojas Silva point out that Li''s thesis is premised on an unfortunate "Eurocentric logic" that depicts the achievements of Asian cultures as mere offshoots of those of Europe.',
  null,
  'Which piece of information, if true, would most clearly weaken Hanink and Rojas Silva''s claim?',
  'medium', 'OnePrep rates this medium: 48% of its users answer it correctly, in 1:27 on average; the middle half of correct answers take 58s to 2:08.',
  '[
    {"label": "A", "body": "In a 2010 publication, Li argued that the realistic style of the Terra Cotta Army inspired freestanding sculptures in Renaissance Europe."},
    {"label": "B", "body": "Li''s work around 2016 increasingly centered on questions of cultural exchange, with art historical inquiries as only one aspect of a larger project."},
    {"label": "C", "body": "Scholars other than Li have emphasized the stylistic features of the Terra Cotta Army, with frequent emphasis on the realistic proportions of each sculpture."},
    {"label": "D", "body": "Another scholar, Wu Hung, has posited that the Terra Cotta Army was produced with systematic assembly of standardized units, raising a possible parallel with European ideas about mass production."}]'::jsonb,
  'A', 'Why A is correct: Hanink and Rojas Silva say that Li''s thinking treats Asian achievements as offshoots of European ones. If Li had argued that the Army inspired sculpture in Europe, then Li saw influence running from Asia to Europe. That is the opposite of Eurocentric logic.

Why the others are wrong
B: An interest in cultural exchange does not tell us which culture Li thought was the source, so the criticism still stands.
C: This is about other scholars and about style. It says nothing about Li''s reasoning.
D: This is about another scholar''s theory of how the Army was made, not about Li''s thesis.',
  'published', 'command_of_evidence');

-- Q69 · Barrett Browning's "My Heart and I"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q69', 'information_and_ideas',
  '"My Heart and I" by Elizabeth Barrett Browning was published in 1862. In this poem, the narrator traces profound feelings of isolation back to specific causes:',
  null,
  'Which quotation from "My Heart and I" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 39% of its users answer it correctly, in 59s on average; the middle half of correct answers take 39s to 1:26.',
  '[
    {"label": "A", "body": "\"We walked too straight for fortune''s end, / We loved too true to keep a friend; / At last we''re tired, my heart and I.\""},
    {"label": "B", "body": "\"So tired, so tired, my heart and I! / It was not thus in that old time / When Ralph sat with me ''neath the lime / To watch the sunset from the sky.\""},
    {"label": "C", "body": "\"Tired out we are, my heart and I. / Suppose the world brought diadems / To tempt us, crusted with loose gems / Of powers and pleasures?\""},
    {"label": "D", "body": "\"Yet who complains? My heart and I? / In this abundant earth no doubt / Is little room for things worn out\""}]'::jsonb,
  'A', 'Why A is correct: The claim needs feelings of isolation and their causes. In choice A the narrator has no friend left and gives reasons: "We walked too straight" and "We loved too true to keep a friend."

Why the others are wrong
B: This compares a tired present with a happier past, when Ralph was there. It does not say what caused the change.
C: The narrator is tired and asks about being tempted by riches. There is no cause of isolation here.
D: The narrator feels worn out and out of place, but gives no specific cause in her own life.',
  'published', 'command_of_evidence');

-- Q70 · Jean in Against the Grain
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q70', 'information_and_ideas',
  'Against the Grain is an 1884 novel by Joris-Karl Huysmans. In the text, a young man named Jean finds that his private thoughts have caused him to become more rebellious: ______',
  null,
  'Which choice from Against the Grain most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 37s to 1:38.',
  '[
    {"label": "A", "body": "\"Immersed in solitude, he would dream or read far into the night. By protracted contemplation of the same thoughts, his mind grew sharp, his vague, undeveloped ideas took on form. After each vacation, Jean returned to his [teachers] more reflective and headstrong.\""},
    {"label": "B", "body": "\"[Jean] gradually forsook [his teachers] to make the acquaintance of literary men, in whom he thought he might find more interest and feel more at ease. This, too, proved disappointing; he was revolted by their rancorous and petty judgments, their conversation as obvious as a church door.\""},
    {"label": "C", "body": "\"Certainly, [Jean] could not hope to discover in others aspirations and aversions similar to his own, could not expect companionship with an intelligence exulting in a studious decrepitude, nor anticipate meeting a mind as keen as his among the writers and scholars.\""},
    {"label": "D", "body": "\"[Jean] would fly into a rage when he read the patriotic and social balderdash retailed daily in the newspapers, and would exaggerate the significance of the plaudits which a sovereign public always reserves for works deficient in ideas and style.\""}]'::jsonb,
  'A', 'Why A is correct: The claim links two things: private thinking and growing rebellion. In choice A, Jean thinks alone, "Immersed in solitude," and as a result he comes back to his teachers "more reflective and headstrong."

Why the others are wrong
B: Jean changes the people he spends time with and is disappointed. His private thoughts are not the cause of any rebellion here.
C: This says that Jean expects no one to share his views. It shows loneliness, not growing rebellion.
D: Jean is angry here, but at what he reads in the newspapers. His own private thoughts are not the cause.',
  'published', 'command_of_evidence');

-- Q71 · Sedimentation in three African lakes
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q71', 'information_and_ideas',
  'Geomorphologists study the dynamics of natural formations such as lakes, sometimes with particular attention to gradual changes in sediment composition and sediment deposition rates. Considering three lakes in Africa, one geomorphologist has observed variations in sedimentation rates (that is, the thickness of fine mineral particles accruing on a lake bottom in a given year). This geomorphologist hypothesizes that the minimum recent sedimentation rate achieved by a lake is best explained by factors other than that lake''s relative depth.',
  null,
  'Which choice best uses relevant and accurate information from the table to support the geomorphologist''s hypothesis?',
  'hard', 'OnePrep rates this hard: 40% of its users answer it correctly, in 2:00 on average; the middle half of correct answers take 1:21 to 2:46.',
  '[
    {"label": "A", "body": "Lake Malawi and Lake Victoria both have recent sedimentation rates of at least 1.0 millimeters per year."},
    {"label": "B", "body": "Lake Bosumtwi''s recent sedimentation rate is consistently lower than Lake Malawi''s, even though Lake Bosumtwi has experienced the deposition of more sediment in a shorter period of time."},
    {"label": "C", "body": "Lake Victoria and Lake Malawi were formed by different geological processes, and the oldest sediment in Lake Victoria formed 3.75 million years before the oldest sediment in Lake Malawi formed."},
    {"label": "D", "body": "The recent sedimentation rate for Lake Victoria has fluctuated more than the recent rate for either Lake Malawi or Lake Bosumtwi."}]'::jsonb,
  'A', 'Why A is correct: Lake Malawi is deep and Lake Victoria is shallow, yet both have the same minimum rate, 1.0 millimeter per year. If depth set the minimum, these two lakes should differ. So something other than depth must explain it.

Why the others are wrong
B: The table does not say how much sediment each lake has received in total, so the second half has no support.
C: This reverses the ages. Lake Malawi''s oldest sediment (4.50 million years) is older than Lake Victoria''s (0.75). It also says nothing about sedimentation rates.
D: This is about how widely the rate ranges, not about the minimum rate, and it does not mention depth.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q71.png');

-- Q72 · The price of oil paints
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q72', 'information_and_ideas',
  'To complete a project (a canvas in the landscape genre), a graduate student in a studio art program needs to buy a set of oil paints marketed to professional artists. This student should expect to spend ______',
  null,
  'Which choice most effectively uses relevant and accurate information from the graph to complete the statement?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 34s on average; the middle half of correct answers take 21s to 51s.',
  '[
    {"label": "A", "body": "less than $30."},
    {"label": "B", "body": "between $30 and $80."},
    {"label": "C", "body": "between $100 and $180."},
    {"label": "D", "body": "more than $180."}]'::jsonb,
  'C', 'Why C is correct: The student needs a set for professional artists. In the graph, the bars for the professional artist set show a minimum of about $100 and a maximum of about $180.

Why the others are wrong
A: This is below the minimum price of even the amateur and beginner set.
B: This is the price range for the amateur and beginner set, not the professional one.
D: This is above the maximum price of the professional artist set.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q72.png');

-- Q73 · Influences on Byzantine culture
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q73', 'information_and_ideas',
  'The Byzantine Empire, which lasted from roughly 350 to 1450 C.E., included significant portions of modern-day Italy, Greece, and Turkey over the course of its existence. In large part, this Mediterranean-based Empire relied on overseas trade for the flow of goods and luxuries. A scholar claims that Byzantine culture was meaningfully influenced by art and design from other regions of Europe, including regions without Mediterranean seaports.',
  null,
  'Which finding, if true, would most directly support the scholar''s assertion?',
  'easy', 'OnePrep rates this easy: 64% of its users answer it correctly, in 43s on average; the middle half of correct answers take 25s to 1:14.',
  '[
    {"label": "A", "body": "The ivory that Byzantine artisans used in their carvings most likely moved north through Africa before being transported over the Mediterranean."},
    {"label": "B", "body": "Some substantial mosaics found in Byzantine territory originated in the Ukrainian city of Kyiv, which is entirely landlocked."},
    {"label": "C", "body": "Ravenna, which served as a Byzantine cultural center and trading hub, is located in northern Italy."},
    {"label": "D", "body": "Byzantine manuscript illustrations were influenced by Asian and African cultures, particularly highly urbanized Islamic civilizations."}]'::jsonb,
  'B', 'Why B is correct: The claim is about art from other parts of Europe, including places without Mediterranean seaports. Choice B gives exactly that: mosaics (art) in Byzantine territory that came from Kyiv, a landlocked European city.

Why the others are wrong
A: This is about a raw material from Africa, not about art or design from Europe.
C: Ravenna was itself a Byzantine center, so it does not show influence from another region.
D: This shows influence from Asia and Africa, not from other parts of Europe.',
  'published', 'command_of_evidence');

-- Q74 · Trust in the US government
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q74', 'information_and_ideas',
  'By 2020, trends in political polarization led James N. Druckman, Samara Klar, and colleagues to declare that distrust of those with ideological beliefs that contrast with one''s own—a phenomenon known as "affective polarization"—had escalated to an extent formerly unseen in US politics. This trend, measurable in terms of an increasing partisan trust gap, continued beyond 2020 and was to some extent correlated with increasing distrust of the US government as well, though other political commentators have observed there are temporary deviations from these overall tendencies.',
  null,
  'Which choice most effectively uses relevant and accurate information to support the observation of political commentators other than Druckman, Klar, and colleagues?',
  'hard', 'OnePrep rates this hard: 56% of its users answer it correctly, in 2:05 on average; the middle half of correct answers take 1:24 to 2:52.',
  '[
    {"label": "A", "body": "While the government trust level was higher in 2001 than in 1980, the partisan trust gap diminished between the same two years."},
    {"label": "B", "body": "The partisan trust gap can be understood using qualitative ratings of severity, but no comparable ratings appear to exist for the government trust level."},
    {"label": "C", "body": "The government trust level decreased between 1958 and 1964, and the partisan trust gap exhibited the opposite tendency during the same period."},
    {"label": "D", "body": "Between 2023 and 2025, the partisan trust gap changed by a measurably smaller percentage than the government trust level did."}]'::jsonb,
  'A', 'Why A is correct: The overall tendencies are falling trust in government and a growing partisan gap. The other commentators say that there are temporary exceptions. From 1980 to 2001, trust rose (25% to 54%) and the gap shrank (12% to 8%), so both went against the trend for a time.

Why the others are wrong
B: This is about how the table labels its numbers. It does not point to any exception to the trends.
C: This is not accurate. Trust rose from 73% in 1958 to 77% in 1964.
D: In these years trust fell and the gap grew, which fits the overall tendencies. It is not an exception.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q74.png');

-- Q75 · Planet HD 63433-d
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q75', 'information_and_ideas',
  'Early in 2024, NASA astrophysicists and astronomers detected Planet HD 63433-d. The available evidence indicates that this rocky planet is significantly closer to its star than Mercury is to the Sun, that it most likely does not have an atmosphere, and that it thus experiences a superheating that has resulted in unique geological features. Some NASA scientists hypothesize that HD 63433-d has a surface with consistent hotter and colder zones, with the hotter zone exhibiting the most extreme effects of the planet''s intense heat exposure.',
  null,
  'Which finding, if true, would most effectively support the NASA scientists'' hypothesis?',
  'hard', 'OnePrep rates this hard: 78% of its users answer it correctly, in 1:28 on average; the middle half of correct answers take 1:03 to 2:01.',
  '[
    {"label": "A", "body": "Rather than rotating in a manner that would give all areas of its surface equal exposure to its star, HD 63433-d always has the same region of its surface facing the star, and this constant exposure has created an ocean of lava that covers exactly half of the planet."},
    {"label": "B", "body": "HD 63433-d is roughly the same size as Earth, but HD 63433-d is so close to its star that it cannot form an atmosphere, since much of the atmospheric gas on the surface of HD 63433-d would be broken down into elements light enough to escape the planet''s gravity."},
    {"label": "C", "body": "Any areas of HD 63433-d that receive relatively little exposure to the heat of the planet''s star could exhibit stable geological features but would still be much too hot to sustain life."},
    {"label": "D", "body": "Some of the superheated rocky planets that were discovered before HD 63433-d are believed to be \"lava worlds\" that are covered by oceans of lava, and these other planets would not have differentiated expanses of molten rock and solid rock."}]'::jsonb,
  'A', 'Why A is correct: The hypothesis is that the planet always has a hotter zone and a colder zone, with extreme effects in the hotter one. If the same side always faces the star, that side stays hotter. An ocean of lava covering just that half is the extreme effect.

Why the others are wrong
B: This explains why the planet has no atmosphere. It does not show that one zone is hotter than another.
C: This says only what cooler areas "could" be like if there are any. It does not show that such zones exist.
D: This is about other planets, and they do not have separate zones.',
  'published', 'command_of_evidence');

-- Q76 · Inequality in four empires
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q76', 'information_and_ideas',
  'Gini coefficients have historically been assigned to various societies in order to gauge the extent of a nation''s wealth inequality, with a coefficient of 0.0 representing a perfectly equitable society and a coefficient of 1.0 signifying a society with the most unequal dispersion of wealth deemed logically possible. Assigning an extremely high Gini coefficient to an empire or dynasty—which would not normally place the erasure of wealth inequality among its overt goals—would seem logical. By contrast, the actual Gini coefficients assigned to Postclassical world powers suggest that ______',
  null,
  'Which choice best uses relevant and accurate information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 74% of its users answer it correctly, in 1:47 on average; the middle half of correct answers take 1:10 to 2:29.',
  '[
    {"label": "A", "body": "the coefficients of individual empires mostly stabilized above 0.50 between 1500 CE and 1600 CE as some extreme forms of wealth inequality diminished."},
    {"label": "B", "body": "multiple empires achieved middle-range Gini coefficients of 0.50 and lower, indicating social structures that did not fully entrench wealth inequality."},
    {"label": "C", "body": "efforts to counteract wealth inequality among these nations were prominent within the Ottoman Empire, though this empire''s initiatives did not last beyond 1550 CE."},
    {"label": "D", "body": "relatively small empires by population could best address wealth inequality, as indicated by a direct correlation between a given empire''s population and Gini coefficient."}]'::jsonb,
  'B', 'Why B is correct: "By contrast" tells us that the real numbers were not extremely high. Three of the four empires had coefficients of 0.50 or lower: the Ottoman Empire (0.42), Ming China (0.48), and the Aztec Empire (0.50). These are in the middle of the scale.

Why the others are wrong
A: Only one empire, the Mughal Empire (0.60), was above 0.50. The table also gives one year for each empire, so it cannot show numbers settling over time.
C: The table gives the Ottoman coefficient for one year. It says nothing about any efforts to reduce inequality.
D: The numbers do not follow population. The smallest empire, the Aztec, had a higher coefficient (0.50) than Ming China (0.48), which had the most people.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q76.png');

-- Q77 · Positive experiences around the world
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q77', 'information_and_ideas',
  'Commissioned by the Gallup polling organization and the World Health Summit, the "State of the World''s Emotional Health, 2025" report seeks to quantify the frequency of exact positive and negative emotions from one region of the world to the next. Negative emotions appear prominently in the report''s analysis. Nonetheless, one student in a course on social science demographics argues that the majority of people in some areas of the world routinely experience positive emotions, with a single region outperforming all others across positive emotion benchmarks.',
  null,
  'Which choice most effectively uses relevant and accurate information to challenge the student''s argument?',
  'hard', 'OnePrep rates this hard: 35% of its users answer it correctly, in 2:01 on average; the middle half of correct answers take 1:13 to 2:52.',
  '[
    {"label": "A", "body": "The percentage ratings for Northern Europe consistently exceeded 50% but to varying degrees, with the largest margin for \"Treated with Respect\" and a significantly smaller margin for \"Learned Something Interesting.\""},
    {"label": "B", "body": "Despite underperforming other global regions in most positive emotion categories, Sub-Saharan Africa outperformed other major regions for the \"Learned Something Interesting\" experience."},
    {"label": "C", "body": "While the majority of people in Northern Europe reported positive experiences across four categories, another region reported a higher percentage rating in three of these categories."},
    {"label": "D", "body": "Only one positive emotion category yielded a rating below 50%, while ratings for North America and Northern Europe were well in excess of 50% across multiple categories."}]'::jsonb,
  'B', 'Why B is correct: The student says that a single region beats all others across the benchmarks. Choice B shows that this is not so. Sub-Saharan Africa has the lowest ratings in three categories but the highest in "Learned Something Interesting" (58%), so no region leads in everything.

Why the others are wrong
A: This is accurate, but it describes one region only. It does not show another region doing better.
C: This would challenge the student, but it is not accurate. No region beats Northern Europe in three categories.
D: This is accurate, but high ratings fit the first part of the student''s argument. It does not test the idea that one region leads all others.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q77.png');

-- Q78 · Parker's "Verse for a Certain Dog"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q78', 'information_and_ideas',
  '"Verse for a Certain Dog" is a 1926 humorous poem by Dorothy Parker. In the text, a speaker addresses a dog in exalted terms, claiming that the dog itself has an idealized view of its surroundings: ______',
  null,
  'Which choice from "Verse for a Certain Dog" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 50s on average; the middle half of correct answers take 32s to 1:15.',
  '[
    {"label": "A", "body": "\"Such glorious faith as fills your limpid eyes, / Dear little friend of mine, I never knew. / All-innocent are you, and yet all-wise.\""},
    {"label": "B", "body": "\"You look about, and all you see is fair; / This mighty globe was made for you alone. / Of all the thunderous ages, you''re the heir.\""},
    {"label": "C", "body": "\"Lancelike your courage, gleaming swift and strong, / Yours the white rapture of a wingèd soul, / Yours is a spirit like a May-day song.\""},
    {"label": "D", "body": "\"You wear your joy of living like a crown. / Love lights your simplest act, your every deed.\""}]'::jsonb,
  'B', 'Why B is correct: The claim is about how the dog sees the world around it. In choice B the dog looks about, and "all you see is fair." That is an idealized view of its surroundings.

Why the others are wrong
A: This praises the dog''s faith, innocence, and wisdom. It does not say how the dog sees its surroundings.
C: This praises the dog''s courage and spirit, not its view of the world.
D: This praises the dog''s joy and love. Its surroundings are not mentioned.',
  'published', 'command_of_evidence');

-- Q79 · Retrofuturism
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q79', 'information_and_ideas',
  'Within contemporary film, television, and comic books, the term "retrofuturism" signals a strategy of combining advanced science fiction potentialities (such as time travel and teleportation) with stylistic and cultural components of earlier eras (such as car detailing, clothing styles, and furniture design). Technically, this approach should provide seemingly endless creative possibilities, but one entertainment critic has recently argued that retrofuturism has become oddly consistent instead.',
  null,
  'Which statement, if true, best supports the entertainment critic''s argument?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 57s on average; the middle half of correct answers take 30s to 1:31.',
  '[
    {"label": "A", "body": "Viewers of retrofuturism do not rigorously seek out all of the movies or television shows that belong within this category."},
    {"label": "B", "body": "Although time travel and teleportation have guided the plots of several works of retrofuturist entertainment, these are not the only fantastical technologies that retrofuturist entertainment has envisioned."},
    {"label": "C", "body": "Retrofuturist movies and television shows of the last several years almost unvaryingly combine advanced technologies with visual elements highly reminiscent of the 1950s and 1960s."},
    {"label": "D", "body": "Although some retrofuturist films embrace a pessimistic view of the world, others that have become extremely popular use a retrofuturistic approach as a source of incidental humor."}]'::jsonb,
  'C', 'Why C is correct: The critic says that retrofuturism has become "oddly consistent." Choice C shows this: recent works "almost unvaryingly" borrow from the same two decades, even though they could use any past era.

Why the others are wrong
A: This is about what viewers do, not about whether the works are alike.
B: This shows variety in the technologies, which works against the critic''s argument.
D: This shows variety in tone, which works against the critic''s argument.',
  'published', 'command_of_evidence');

-- Q80 · Prokaryotes and eukaryotes
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q80', 'information_and_ideas',
  'Single-celled organisms either lack a nucleus and defined internal components, or "organelles," if such organisms are classified as prokaryotes or exhibit these same features if such organisms are categorized as eukaryotes. The microorganisms E. coli and S. cerevisiae are representative of these categories, which one student argues can also be firmly differentiated from one another in terms of properties such as cell volume and cellular composition by percentage of specific components.',
  null,
  'Which finding, if true, would most directly weaken the student''s argument?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 2:08 on average; the middle half of correct answers take 1:17 to 3:03.',
  '[
    {"label": "A", "body": "Scientists have identified a eukaryote with protein content at approximately 12 percent, as well as a percentage of DNA content significantly lower than its percentage of RNA content."},
    {"label": "B", "body": "Scientists have identified a prokaryote with protein content at approximately 16 percent, as well as a percentage of lipid content equal to its percentage of polysaccharide content."},
    {"label": "C", "body": "Scientists have identified a eukaryote with protein content slightly under 12 percent, as well as a percentage of lipid content significantly lower than its percentage of polysaccharide content."},
    {"label": "D", "body": "Scientists have identified a prokaryote with protein content at approximately 11 percent, as well as a percentage of DNA content significantly lower than its percentage of RNA content."}]'::jsonb,
  'D', 'Why D is correct: The student says that the two categories can be firmly told apart by their composition. In the table, 10%–12% protein belongs to the eukaryote and 15%–16% to the prokaryote. A prokaryote with about 11 percent protein would fall in the eukaryote''s range, so protein content would no longer separate the two.

Why the others are wrong
A: This eukaryote matches the eukaryote in the table: protein of 10%–12% and less DNA (0.25%) than RNA (1.50%). It fits the student''s argument.
B: This prokaryote matches the prokaryote in the table: protein of 15%–16% and equal lipids and polysaccharides (2% each). It fits the student''s argument.
C: This eukaryote matches the eukaryote in the table: protein of 10%–12% and fewer lipids (3%–5%) than polysaccharides (10%). It fits the student''s argument.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q80.png');

-- Q81 · Growing golden bamboo indoors
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q81', 'information_and_ideas',
  'Phyllostachys aurea, the golden bamboo plant, can easily be grown indoors. A student decided to grow six of these plants under different conditions to determine whether variations in plant pot volume and soil composition would affect the maximum length reached by the shoots (stalks) of the plants. Observing the plants after six months, the student concluded that pot volume (indicative of the amount of soil provided to a plant) had a negligible effect and that soil composition had a significant effect.',
  null,
  'Which choice most effectively uses data from the table to support the student''s conclusion?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 1:24 on average; the middle half of correct answers take 58s to 1:58.',
  '[
    {"label": "A", "body": "In each plant grouping based on nutrient intake, the bamboo plant in the large pot had the largest maximum shoot length."},
    {"label": "B", "body": "The smallest maximum shoot length was exhibited by the low-nutrient plant in a small pot."},
    {"label": "C", "body": "For both nutrient intake conditions, the plant in the smallest pot had a much lower maximum shoot length than the plant in the largest pot."},
    {"label": "D", "body": "For plants in each size of pot, increased nutrient intake correlated with an increased maximum shoot length."}]'::jsonb,
  'D', 'Why D is correct: The student concluded that soil composition matters. Choice D keeps the pot size the same and changes only the nutrients. In every pot size, the high-nutrient plant grew taller: 1.40 against 0.95, 1.30 against 0.90, and 1.15 against 0.75 meters.

Why the others are wrong
A: This says that a larger pot gave longer shoots. It points to an effect of pot volume, which the student called negligible.
B: This describes one plant that had both low nutrients and a small pot, so it cannot show which of the two mattered.
C: This says that pot size made a large difference, which goes against the student''s conclusion.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q81.png');

-- Q82 · Deep-diving birds
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q82', 'information_and_ideas',
  'Diving birds that inhabit frigid climates hunt for food far beneath the surface of the ocean. In the case of the emperor penguin (the species known to dive to the greatest depths), such foraging can take place over a depth range of hundreds of meters. Other cold water aquatic birds normally hunt for food over a smaller range of depths but have achieved records well outside the typical maximum depth of their dives.',
  'Other cold water aquatic birds normally hunt for food over a smaller range of depths but have achieved records well outside the typical maximum depth of their dives.',
  'Which choice most effectively uses relevant data from the table to support the underlined claim?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 1:22 on average; the middle half of correct answers take 58s to 1:54.',
  '[
    {"label": "A", "body": "The record-setting maximum depth of an emperor penguin is more than twice the record-setting maximum depth of a thick-billed murre."},
    {"label": "B", "body": "The great northern diver seldom reaches maximum depths of more than 40 m but has achieved record-setting depths of 60 to 100 m."},
    {"label": "C", "body": "Like the emperor penguin, the common murre feeds on various fish, yet the two species seldom hunt for food at similar depths."},
    {"label": "D", "body": "With a typical maximum depth of 100 m, the common murre has reached a record-setting depth of 180 m."}]'::jsonb,
  'D', 'Why D is correct: The claim is about birds other than the emperor penguin whose records go far beyond their usual depth. The common murre usually goes no deeper than 100 meters, but its record is 180 meters.

Why the others are wrong
A: This compares the records of two birds. It does not compare a bird''s record with its own usual depth.
B: This is not accurate. The table gives the great northern diver''s record as 60 meters, not 60 to 100.
C: This is about food and hunting depth. It does not mention any record.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q82.png');

-- Q83 · GDP and commercial power
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q83', 'information_and_ideas',
  'For a world power, leadership in trade and economic innovation does not necessarily correlate with a higher percentage of the world''s total economic output (measured in percent of worldwide GDP, or gross domestic product). China, to take one example, flourished within international commerce from circa 1500 to circa 1700, only to spend the subsequent period, or the succession of decades ending circa 1900, pursuing more isolationist trade policies while more aggressively modernizing powers such as Germany and Japan bolstered their influence within global trade networks. Still, simply measuring the percent of worldwide GDP allocated to each of these nations does not reflect the relative commercial power of each country during this epoch, since ______',
  null,
  'Which choice most effectively uses information from the graph to complete the statement?',
  'hard', 'OnePrep rates this hard: 44% of its users answer it correctly, in 1:55 on average; the middle half of correct answers take 1:16 to 2:41.',
  '[
    {"label": "A", "body": "Japan and Germany each accounted for only 5 percent or less of worldwide GDP at multiple points between 1500 and 1900."},
    {"label": "B", "body": "China''s share of the worldwide GDP was over 30 percent in 1800, with Japan and Germany each at a relatively small fraction of this share in the same year."},
    {"label": "C", "body": "China and Germany accounted for comparable portions of worldwide GDP in 1900."},
    {"label": "D", "body": "Japan, Germany, and Italy had shares of under 10 percent of worldwide GDP each for several centuries before 1900."}]'::jsonb,
  'B', 'Why B is correct: "This epoch" is the period from about 1700 to 1900, when China turned away from trade while Germany and Japan gained influence. In 1800, China still had over 30 percent of worldwide GDP, while Japan and Germany had only a few percent each. So GDP share did not match commercial power.

Why the others are wrong
A: This leaves out China, so it does not show the mismatch between China''s GDP share and its trade.
C: The two shares were close in 1900. That fits the rise of Germany and the decline of China, so it does not show that GDP share is misleading.
D: This also leaves out China, and it adds Italy, which the passage does not discuss.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q83.png');

-- Q84 · King Duncan praises Macbeth
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q84', 'information_and_ideas',
  'Macbeth is a circa 1606 drama by William Shakespeare. In the play, King Duncan praises Macbeth''s strengths of character and achievement, as is evident when King Duncan ______',
  null,
  'Which choice most effectively uses a quotation from Macbeth to illustrate the claim?',
  'hard', 'OnePrep rates this hard: 81% of its users answer it correctly, in 42s on average; the middle half of correct answers take 26s to 1:09.',
  '[
    {"label": "A", "body": "admits that \"My plenteous joys, / Wanton in fulness, seek to hide themselves / In drops of sorrow.\""},
    {"label": "B", "body": "observes Macbeth''s home and notes that \"This castle hath a pleasant seat. The air / Nimbly and sweetly recommends itself / Unto our gentle senses.\""},
    {"label": "C", "body": "declares that Macbeth \"is full so valiant; / And in his commendations I am fed. / It is a banquet to me.\""},
    {"label": "D", "body": "uses Macbeth''s formal title in asking \"Where''s the Thane of Cawdor? / We cours''d him at the heels, and had a purpose / To be his purveyor, but he rides well.\""}]'::jsonb,
  'C', 'Why C is correct: The claim is that Duncan praises Macbeth''s character and achievements. In choice C, he calls Macbeth "full so valiant" (very brave) and says that hearing Macbeth praised is like "a banquet" to him.

Why the others are wrong
A: Duncan describes his own joy and tears. He does not mention Macbeth.
B: Duncan praises the castle and its air, not Macbeth.
D: Duncan says only that Macbeth rides well. This is a remark about his horsemanship, not his character or achievements.',
  'published', 'command_of_evidence');

-- Q85 · Gourmont on commonplaces
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q85', 'information_and_ideas',
  '"The Disassociation of Ideas" is an 1899 essay by Remy de Gourmont, originally written in French. Gourmont discusses "commonplaces" or commonly associated ideas in the essay, arguing that these commonplaces can serve a valuable but hidden purpose:',
  null,
  'Which quotation from "The Disassociation of Ideas" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 40s to 1:53.',
  '[
    {"label": "A", "body": "\"There are associations of ideas so durable that they seem everlasting, so closely knit that they resemble those double stars which the naked eye seeks in vain to separate. They are usually called ''commonplaces.''\""},
    {"label": "B", "body": "\"The commonplace very often escapes notice if clothed in an original dress. There are not many examples, in any literature, of new ideas expressed in a new form.\""},
    {"label": "C", "body": "\"A great many commonplaces have an historic origin. One day two ideas became united under the influence of events, and this union proved more or less lasting.\""},
    {"label": "D", "body": "\"[A commonplace] may serve fairly well as an example to explain the nature of a great historic truth. The secret purpose of the commonplace is, in fact, to express a truth.\""}]'::jsonb,
  'D', 'Why D is correct: The claim has two parts: the purpose is valuable, and it is hidden. Choice D names a "secret purpose" (hidden) and says that it is "to express a truth" (valuable).

Why the others are wrong
A: This explains what commonplaces are and how strongly their ideas are joined. It names no purpose.
B: This says that people may not notice a commonplace. It does not say what a commonplace is good for.
C: This explains where commonplaces come from, not what purpose they serve.',
  'published', 'command_of_evidence');

-- Q86 · Circe and Odysseus
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q86', 'information_and_ideas',
  'The Odyssey is a circa 800 BCE epic narrative attributed to the Greek poet Homer. In this epic poem, the hero Odysseus meets the enchantress Circe, who is aware of the hardships that Odysseus and his companions have faced, as is evident when ______',
  null,
  'Which choice most effectively uses a quotation from The Odyssey to illustrate the claim?',
  'medium', 'OnePrep rates this medium: 94% of its users answer it correctly, in 36s on average; the middle half of correct answers take 23s to 56s.',
  '[
    {"label": "A", "body": "Circe, addressing Odysseus, says that she knows \"how much you have all of you suffered at sea, and how ill you have fared among cruel savages on the mainland.\""},
    {"label": "B", "body": "Circe describes her dwelling to Odysseus and explains that he and his men \"shall none of you stay here any longer if you do not want to.\""},
    {"label": "C", "body": "Circe tells Odysseus that \"there is another journey which you have got to take before you can sail homewards.\""},
    {"label": "D", "body": "Circe tells Odysseus that a prophet can explain \"what stages you are to make, and how you are to sail the sea so as to reach your home.\""}]'::jsonb,
  'A', 'Why A is correct: The claim is that Circe is aware of past hardships. In choice A, she says that she knows how much Odysseus and his men have "suffered at sea" and how badly they have fared on land.

Why the others are wrong
B: This says that the men are free to leave. It does not mention any hardship.
C: This is about a journey still to come, not about hardships already faced.
D: This is about finding the way home in the future, not about past hardships.',
  'published', 'command_of_evidence');

-- Q87 · Willa Cather on writing
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q87', 'information_and_ideas',
  '"On the Art of Fiction" is a 1920 short essay by Willa Cather. In the essay, Cather claims that there are multiple options open to those who wish to pursue literature as a profession, further indicating that these different options are incompatible:',
  null,
  'Which quotation from "On the Art of Fiction" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 70% of its users answer it correctly, in 53s on average; the middle half of correct answers take 33s to 1:28.',
  '[
    {"label": "A", "body": "\"I should say the greatest obstacles that writers today have to get over, are the dazzling journalistic successes of twenty years ago, stories that surprised and delighted by their sharp photographic detail and that were really nothing more than lively pieces of reporting.\""},
    {"label": "B", "body": "\"Art, it seems to me, should simplify. That, indeed, is very nearly the whole of the higher artistic process; finding what conventions of form and what detail one can do without and yet preserve the spirit of the whole.\""},
    {"label": "C", "body": "\"Any first rate novel or story must have in it the strength of a dozen fairly good stories that have been sacrificed to it. A good workman can''t be a cheap workman; he can''t be stingy about wasting material, and he cannot compromise.\""},
    {"label": "D", "body": "\"Writing ought either to be the manufacture of stories for which there is a market demand—a business as safe and commendable as making soap or breakfast foods—or it should be an art, which is always a search for something for which there is no market demand.\""}]'::jsonb,
  'D', 'Why D is correct: The claim needs more than one option, and the options must not fit together. Choice D uses "either ... or": writing is a business that meets a market demand, or it is an art with no market demand. It cannot be both.

Why the others are wrong
A: This is about an obstacle that writers face, not about different career options.
B: This describes one idea of how art works. It does not give a second option.
C: This describes what a good writer must do. It does not present options to choose between.',
  'published', 'command_of_evidence');

-- Q88 · Margaret Fuller's "First of January"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q88', 'information_and_ideas',
  '"First of January" is an essay by Margaret Fuller that was collected in a book published in 1859. In the essay, Fuller explains that it is not always possible to take an intensive view of human society and that, in very different scenarios, surface-level observations of human activities must be accepted:',
  null,
  'Which quotation from "First of January" most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 75% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 47s to 1:45.',
  '[
    {"label": "A", "body": "\"Men and women run from house to house, scattering gifts, smiles, and congratulations. It is a custom that seems borrowed from a better day, unless indeed it be a prophecy that such must come. For why so much congratulation? A year has passed.\""},
    {"label": "B", "body": "\"We have seen many fair poesies of human life, in which, however, the tragic thread has not been wanting. We have beheld the exquisite developments of childhood, and sunned the heart in its smiles. But also have we discerned the evil star looming up that threatened cloud and wreck to its future years.\""},
    {"label": "C", "body": "\"But how is it with those larger individuals, the nations, and that congress of such, the world? We must take a broad and superficial view of these, as we have of private life; and in neither case can more be done.\""},
    {"label": "D", "body": "\"We find the same phenomena repeated; the good nation is yet somehow so sick at heart that you are not sure its goodness will ever produce a harmony of life; over the young nation, (our own,) rich in energy and full of glee, brood terrible omens.\""}]'::jsonb,
  'C', 'Why C is correct: Choice C covers the whole claim. Fuller says we "must take a broad and superficial view" (surface-level) in two very different cases, nations and private life, and that "in neither case can more be done."

Why the others are wrong
A: This describes New Year customs and wonders about their meaning. It does not say that a deeper view is impossible.
B: This contrasts joy and danger in human life. It does not mention the limits of observation.
D: This describes the troubles of nations. It does not say that only a surface view is possible.',
  'published', 'command_of_evidence');

-- Q89 · Humphrey van Weyden as mate
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q89', 'information_and_ideas',
  'The Sea-Wolf is a 1904 novel by Jack London. In the novel, Humphrey van Weyden describes his time aboard a ship called the Ghost, explaining how the other crew members assisted him after he rose to a position of leadership:',
  null,
  'Which quotation from The Sea-Wolf most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 91% of its users answer it correctly, in 52s on average; the middle half of correct answers take 34s to 1:18.',
  '[
    {"label": "A", "body": "\"The Ghost has attained the southernmost point of the arc she is describing across the Pacific, and is already beginning to edge away to the west and north toward some lone island, it is rumoured, where she will fill her water-casks before proceeding to the season''s hunt along the coast of Japan.\""},
    {"label": "B", "body": "\"Where are the mothers of these twenty and odd men on the Ghost? It strikes me as unnatural and unhealthful that men should be totally separated from women and herd through the world by themselves.\""},
    {"label": "C", "body": "\"I was ignorant of the simplest duties of mate, and would have fared badly indeed, had the sailors not sympathized with me. I knew nothing of the minutiæ of ropes and rigging, of the trimming and setting of sails; but the sailors took pains to put me to rights,—Louis proving an especially good teacher,—and I had little trouble with those under me.\""},
    {"label": "D", "body": "\"Brave winds, blowing fair, swiftly drove the Ghost northward into the seal herd. We encountered it well up to the forty-fourth parallel, in a raw and stormy sea across which the wind harried the fog-banks in eternal flight. For days at a time we could never see the sun nor take an observation; then the wind would sweep the face of the ocean clean, the waves would ripple and flash, and we would learn where we were.\""}]'::jsonb,
  'C', 'Why C is correct: The claim needs a position of leadership and help from the crew. In choice C, van Weyden is the mate, with men "under me," and the sailors "took pains to put me to rights" by teaching him the work.

Why the others are wrong
A: This describes the ship''s route. It mentions neither his position nor any help.
B: Van Weyden reflects on the men''s lives. Nobody helps him here.
D: This describes the weather and the sea, not help from the crew.',
  'published', 'command_of_evidence');

-- Q90 · Alice Meynell's "Free Will"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q90', 'information_and_ideas',
  '"Free Will" is a 1921 poem by Alice Meynell. In this poem, the speaker struggles to understand a series of powerful emotions, as is evident when the speaker ______',
  null,
  'Which choice most effectively uses a quotation from "Free Will" to complete the text?',
  'medium', 'OnePrep rates this medium: 84% of its users answer it correctly, in 43s on average; the middle half of correct answers take 25s to 1:14.',
  '[
    {"label": "A", "body": "makes note of \"hidden things / My soul has sealed in silence.\""},
    {"label": "B", "body": "asserts that the \"best treasures\" are \"ignoble\" and \"undelightful.\""},
    {"label": "C", "body": "reflects on past \"trespasses, / Abjured but not disowned.\""},
    {"label": "D", "body": "wonders how to \"love, how dare, / How weep, how hope?\""}]'::jsonb,
  'D', 'Why D is correct: The claim needs several strong emotions and a struggle to understand them. Choice D lists loving, daring, weeping, and hoping, and the repeated "how" shows that the speaker is trying to work them out.

Why the others are wrong
A: This mentions hidden things, but it names no emotions.
B: This is a statement about treasures. It shows no struggle with emotions.
C: This is about past wrongs, not about a series of emotions.',
  'published', 'command_of_evidence');

-- Q91 · Travel and educational goals
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q91', 'information_and_ideas',
  'Various educational experiences at the high school and college levels prioritize extensive travel, with exchange student programs and semester-long study abroad among the most popular. Nonetheless, one student in a college seminar claims that travel simply poses a distraction from more urgent educational goals. Training in science or business at the college level can require immersion in the resources of a single campus rather than constant travel, and travel may also distract from an orderly high school curriculum.',
  'travel simply poses a distraction from more urgent educational goals.',
  'Which quotation from a recent article on study abroad programs would most directly support the underlined claim?',
  'easy', 'OnePrep rates this easy: 92% of its users answer it correctly, in 37s on average; the middle half of correct answers take 21s to 1:04.',
  '[
    {"label": "A", "body": "\"Cultural exchange enables the sort of creative thinking that is essential to a fulfilling college experience in virtually any discipline, setting in place habits of self-reliance and initiative.\""},
    {"label": "B", "body": "\"Travel experiences consume time and resources that would be better spent elsewhere, and all too frequently travel diverts attention from the fine points of a demanding high school or college curriculum.\""},
    {"label": "C", "body": "\"Various video calling platforms and social media options allow students to interact despite vast distances, yet these methods do not fully compensate for the rewards of direct immersion in a new setting.\""},
    {"label": "D", "body": "\"Arguably, travel-intensive approaches facilitate new ideas through international collaboration, all while giving students enlightening exposure to new cultures.\""}]'::jsonb,
  'B', 'Why B is correct: The claim is that travel distracts students from more important educational goals. Choice B says that travel "diverts attention" from a demanding curriculum and uses time that would be better spent elsewhere.

Why the others are wrong
A: This praises cultural exchange, which goes against the claim.
C: This says that being in a new place has rewards that technology cannot replace, which goes against the claim.
D: This praises travel for new ideas and new cultures, which goes against the claim.',
  'published', 'command_of_evidence');

-- Q92 · Conservation status of animal groups
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q92', 'information_and_ideas',
  'Ecologists have recently classified broad groups of animals according to conservation status, which varies from "Least Concern" (stable or growing populations) to "Endangered" (threatened with severe population loss and possibly extinction). If no additional species are discovered in the decades ahead, amphibians would exhibit significantly lower species diversity than other large groupings of animals (reptiles or mammals) if ______',
  null,
  'Which choice most effectively uses information from the graph to complete the statement?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 1:48 on average; the middle half of correct answers take 1:15 to 2:31.',
  '[
    {"label": "A", "body": "several mammal and reptile species currently classified as Vulnerable are reclassified as Endangered in the near future."},
    {"label": "B", "body": "the number of Least Concern mammal species falls below 3000 in the near future, with the number of Least Concern reptile species following a comparable trend."},
    {"label": "C", "body": "several species once believed to constitute a unique animal grouping are reclassified as Vulnerable amphibians."},
    {"label": "D", "body": "all three groupings maintain stable Least Concern and Vulnerable species counts, yet several currently Endangered amphibian species go extinct."}]'::jsonb,
  'D', 'Why D is correct: Species diversity here means the number of species. Amphibians already have the lowest total in the graph (about 4,200, against 4,800 mammals and 5,700 reptiles), and the most Endangered species (about 1,000). If the other counts stay the same and Endangered amphibians die out, the gap grows.

Why the others are wrong
A: Moving species from Vulnerable to Endangered changes their label, not the number of species.
B: Fewer mammals and reptiles would bring those groups closer to amphibians, so the gap would shrink.
C: This would add species to the amphibian group, so its diversity would rise.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q92.png');

-- Q93 · Charlotte Smith's "Beachy Head"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q93', 'information_and_ideas',
  '"Beachy Head" was written by Charlotte Turner Smith in the early years of the 1800s. In this poem, a narrator evokes a seaside landscape that settles into a sense of peacefulness:',
  null,
  'Which quotation from "Beachy Head" best supports the writer''s claim?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 49s on average; the middle half of correct answers take 32s to 1:14.',
  '[
    {"label": "A", "body": "\"On thy stupendous summit, rock sublime! / That o''er the channel reared, half way at sea / The mariner at early morning hails, / I would recline\""},
    {"label": "B", "body": "\"From thy projecting head-land I would mark / Far in the east the shades of night disperse, / Melting and thinned\""},
    {"label": "C", "body": "\"from the dark blue wave / Emerging, brilliant rays of arrowy light / Dart from the horizon; when the glorious sun / Just lifts above it his resplendent orb.\""},
    {"label": "D", "body": "\"The high meridian of the day is past, / And Ocean now, reflecting the calm Heaven, / Is of cerulean hue\""}]'::jsonb,
  'D', 'Why D is correct: The claim needs a seaside scene that becomes peaceful. In choice D, the busiest part of the day "is past," and the ocean "now" reflects "the calm Heaven." The word "now" shows that the scene has settled.

Why the others are wrong
A: This describes a huge rock above the sea. The speaker wants to rest there, but the landscape itself does not become peaceful.
B: This describes night fading at dawn. It shows a change in light, not a growing calm.
C: This describes a sunrise full of energy: rays "dart" and are "brilliant." It is not peaceful.',
  'published', 'command_of_evidence');

-- Q94 · Four red giant stars
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q94', 'information_and_ideas',
  'Red giant stars make up a group of late-stage celestial objects that exhibit a few common patterns; as they age, red giant stars simultaneously expand, grow more luminous, and experience surface cooling to temperatures below that of the surface of our Sun (estimated at 5770 kelvins). Younger red giants typically exhibit relatively high surface temperatures even as other conditions follow this progression, as indicated by a comparison of ______',
  null,
  'Which choice most effectively uses relevant and accurate information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 1:55 on average; the middle half of correct answers take 1:14 to 2:39.',
  '[
    {"label": "A", "body": "the surface temperature of Gacrux and the lower surface temperature of Aldebaran."},
    {"label": "B", "body": "the low luminosity and small diameter of Pollux relative to the diameter and luminosity of either Arcturus or Gacrux."},
    {"label": "C", "body": "diameter measurements for Pollux, Gacrux, and Aldebaran, which indicate that the diameter of a red giant star will double every 1.5 billion years."},
    {"label": "D", "body": "the diameter and luminosity of Arcturus and the same characteristics of Aldebaran."}]'::jsonb,
  'B', 'Why B is correct: The "other conditions" are size and brightness, which should grow with age. Pollux is by far the youngest star (0.725 billion years), and it has the smallest diameter (9) and lowest luminosity (32). Arcturus and Gacrux are older, larger, and brighter, as the pattern predicts.

Why the others are wrong
A: This is not accurate. Aldebaran (3910) is hotter than Gacrux (3689). It also covers only temperature, not the other conditions.
C: The table does not show this. From Pollux to Aldebaran, the diameter grows from 9 to 44 over almost 6 billion years, which is far less than doubling every 1.5 billion years.
D: These two stars break the pattern. Arcturus is older than Aldebaran but smaller and less luminous.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q94.png');

-- Q95 · Incubating kiwi eggs
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q95', 'information_and_ideas',
  'Flightless birds native to New Zealand, kiwis produce large eggs that have proven notoriously difficult to incubate due to the large number of variables involved. Studies from 1978 and 2002 provided some guidelines for effective incubation, but optimal results remained difficult to obtain. Still, ecologists now see a recent project by bird specialist Juan Cornejo of New Zealand''s Auckland Zoo as offering great promise for mapping the large number of parameters that must be calibrated for successful artificial incubation of kiwi eggs.',
  null,
  'Which fact, if true, would best support the ecologists'' assessment of Cornejo''s project?',
  'hard', 'OnePrep rates this hard: 74% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 46s to 1:47.',
  '[
    {"label": "A", "body": "Cornejo is well aware of the methodological limitations of previous attempts to incubate kiwi eggs, including the 1978 and 2002 studies."},
    {"label": "B", "body": "At the Auckland Zoo, attempts to artificially incubate kiwi eggs date back to a 1995 initiative known as Operation Nest Egg."},
    {"label": "C", "body": "Cornejo''s efforts rely on a 3D-printed model of a kiwi egg that maps temperature, humidity, and spatial positioning for actual kiwi eggs with unprecedented accuracy."},
    {"label": "D", "body": "Researchers at another wildlife-based institution in New Zealand, the Orana Wildlife Park, have expressed an interest in Cornejo''s 3D-printed kiwi egg model as potentially useful in maintaining kiwi population counts."}]'::jsonb,
  'C', 'Why C is correct: The ecologists think that the project can map the many parameters of incubation. Choice C says that it does this: the model egg maps temperature, humidity, and position more accurately than before.

Why the others are wrong
A: Knowing the limits of earlier studies does not show that the new project can overcome them.
B: This is about the history of incubation at the zoo, not about what the new project can do.
D: Interest from another institution does not show that the model maps the parameters well.',
  'published', 'command_of_evidence');

-- Q96 · Diversity of deep-sea bivalves
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q96', 'information_and_ideas',
  'Studying the biodiversity of bivalves—mollusks including mussels, oysters, and scallops—in the Eastern North Atlantic, Ricardo López-Alonso, Omar Sánchez, et al. concluded in a 2022 research project that the number of species concentrated in a given stretch of the ocean tends to decrease as depth increases. These scientists focused on the Cantabrian Sea and the Bay of Biscay, regions off the coasts of France and Spain. Older findings, though, expand this geographic range to suggest that bivalve species richness enters into different correlations with depth for the Eastern North Atlantic and the Western North Atlantic.',
  null,
  'Which choice uses relevant and accurate information from the graph that conflicts with the conclusion that López-Alonso, Sánchez, et al. reached?',
  'hard', 'OnePrep rates this hard: 73% of its users answer it correctly, in 1:33 on average; the middle half of correct answers take 1:02 to 2:15.',
  '[
    {"label": "A", "body": "Species diversity steadily increases as depth increases for ecosystems in the Eastern North Atlantic."},
    {"label": "B", "body": "For the Eastern North Atlantic and Western North Atlantic, species richness never falls below 4 unique species per 50 individuals, a benchmark measured in E(S50), the unit for the Hurlbert Index of biodiversity."},
    {"label": "C", "body": "In the Eastern North Atlantic, species richness experiences a considerable drop between 3000 meters and 5000 meters of depth."},
    {"label": "D", "body": "Species richness increases from 12 E(S50) to a maximum of 13 E(S50) as depth increases from 1000 meters to 5000 meters in the Eastern North Atlantic, with the Western North Atlantic exhibiting a comparable relationship between depth and species diversity."}]'::jsonb,
  'A', 'Why A is correct: The researchers concluded that the number of species falls as depth increases. In the graph, the Eastern North Atlantic bars rise with depth: about 9, then 11, then 13. That is the opposite pattern.

Why the others are wrong
B: This is accurate, but it gives only a lowest value. It does not show how diversity changes with depth.
C: This is not accurate. The Eastern North Atlantic bar rises between 3000 and 5000 meters. A drop would also agree with the conclusion.
D: This is not accurate. The Eastern North Atlantic starts at about 9, not 12, and the Western North Atlantic falls with depth.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q96.png');

-- Q97 · African cities in 1750
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q97', 'information_and_ideas',
  'Ideas about what constitutes an urban area can vary considerably within a single historical context—for example, Africa in 1750 CE. Population counts for areas that have all been defined as "urban" varied enormously around this year, but it is plausible that urbanization progressed to the same degree in some areas since ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 53s on average; the middle half of correct answers take 31s to 1:26.',
  '[
    {"label": "A", "body": "Kano and Gonder could realistically have had populations between 40,000 and 50,000 people each."},
    {"label": "B", "body": "Timbuktu''s population, as well as Gonder''s population, was under 100,000 people."},
    {"label": "C", "body": "the population of Cairo was not comparable to the population of any other urban center."},
    {"label": "D", "body": "Algiers had a population of roughly 100,000 people, representing the average population for large African cities at this time."}]'::jsonb,
  'A', 'Why A is correct: The blank must show that two cities may have been about the same size. Kano''s range is 30,000–50,000 and Gonder''s is 40,000–60,000. The ranges overlap from 40,000 to 50,000, so both cities could have been in that range.

Why the others are wrong
B: Both cities were under 100,000, but their ranges do not overlap (15,000–25,000 and 40,000–60,000). They were not the same size.
C: This stresses how different Cairo was, which is the opposite of what the blank needs.
D: This is about one city, and the table does not give an average. It does not show that two cities were alike.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q97.png');

-- Q98 · Aztec chinampas
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q98', 'information_and_ideas',
  'Chinampas, artificial islands created for agricultural purposes, served the Aztec Empire during its height (fourteenth to sixteenth centuries). These islands could support a few different crops, and one of the chinampas located in Tenochtitlan had an area of ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 28s on average; the middle half of correct answers take 14s to 47s.',
  '[
    {"label": "A", "body": "221 square meters and was used to grow chili peppers."},
    {"label": "B", "body": "207 square meters and was used to grow amaranth and flowers."},
    {"label": "C", "body": "103 square meters and was used to grow chili peppers."},
    {"label": "D", "body": "57 square meters and was used to grow flowers."}]'::jsonb,
  'A', 'Why A is correct: The table lists two chinampas in Tenochtitlan. One had an area of 221 square meters, and its crops included chili peppers.

Why the others are wrong
B: The area belongs to a Tenochtitlan chinampa, but its crops were maize, beans, squash, and tomatoes. Amaranth and flowers grew in Tlacopan.
C: The chinampa of 103 square meters was in Colhuacan, and it did not grow chili peppers.
D: The chinampa of 57 square meters was in Tlacopan, not Tenochtitlan.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q98.png');

-- Q99 · Muscogee government
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q99', 'information_and_ideas',
  'Historically, councils that displayed some aspects of representative government have been central to the political life of the Muscogee (Creek) people, a Native American group based largely in Oklahoma today. This aspect of Muscogee government is not readily apparent, even when pertinent historical facts are considered. Still, for those surveying several centuries of Muscogee history, the coexistence of representative and nonrepresentative forms of government within Muscogee communities soon becomes evident.',
  'the coexistence of representative and nonrepresentative forms of government within Muscogee communities soon becomes evident.',
  'Which fact, if true, would best support the underlined statement?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 56s on average; the middle half of correct answers take 32s to 1:33.',
  '[
    {"label": "A", "body": "Even an extremely small Muscogee town would be organized around a centralized area that served as a hub for political and ceremonial life."},
    {"label": "B", "body": "Before European contact, Muscogee groups were guided by two leaders or \"miccos,\" one of whom derived power from hereditary ties and the other of whom was elected by the group."},
    {"label": "C", "body": "Different Muscogee communities were essentially self-governing and mostly united for mutual defense against external enemies, at least until the eighteenth century."},
    {"label": "D", "body": "Muscogee governance today relies on the workings of a National Council, which convenes in Okmulgee, Oklahoma, but broadcasts its meetings."}]'::jsonb,
  'B', 'Why B is correct: The statement says that representative and nonrepresentative government existed together. Choice B shows both at once: one leader was elected (representative), and the other held power through family ties (nonrepresentative).

Why the others are wrong
A: This is about how towns were laid out, not about how leaders were chosen.
C: This is about how communities related to one another. It does not describe two forms of government within them.
D: This describes one present-day council. It does not show a nonrepresentative form beside it.',
  'published', 'command_of_evidence');

-- Q100 · Darcy and Bingley's friendship
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q100', 'information_and_ideas',
  'Pride and Prejudice is an 1813 novel by Jane Austen. In this novel, Austen describes the friendship between the wealthy gentlemen Darcy and Bingley, often emphasizing Bingley''s high regard for Darcy''s abilities:',
  null,
  'Which quotation from Pride and Prejudice most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 85% of its users answer it correctly, in 52s on average; the middle half of correct answers take 36s to 1:16.',
  '[
    {"label": "A", "body": "\"Mr. Bingley was good-looking and gentlemanlike: he had a pleasant countenance, and easy, unaffected manners. His sisters were fine women, with an air of decided fashion.\""},
    {"label": "B", "body": "\"Mr. Bingley had soon made himself acquainted with all the principal people in the room: he was lively and unreserved, danced every dance, was angry that the ball closed so early, and talked of giving one himself at Netherfield. Such amiable qualities must speak for themselves.\""},
    {"label": "C", "body": "\"On the strength of Darcy''s regard, Bingley had the firmest reliance, and of his judgment the highest opinion. In understanding, Darcy was the superior. Bingley was by no means deficient; but Darcy was clever.\""},
    {"label": "D", "body": "\"[Darcy] was at the same time haughty, reserved, and fastidious; and his manners, though well bred, were not inviting. In that respect [Bingley] had greatly the advantage.\""}]'::jsonb,
  'C', 'Why C is correct: The claim is that Bingley thinks highly of Darcy''s abilities. Choice C says that Bingley had "the highest opinion" of Darcy''s judgment.

Why the others are wrong
A: This describes Bingley and his sisters. Darcy does not appear.
B: This describes Bingley''s lively behavior at a ball, not his opinion of Darcy.
D: This is the narrator''s criticism of Darcy''s manners. It does not show what Bingley thinks of him.',
  'published', 'command_of_evidence');

-- Q101 · The length of Isabel Allende's books
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q101', 'information_and_ideas',
  'Chilean-American author Isabel Allende published what many critics regard as her breakthrough novel, The House of the Spirits, in 1982. Following from there, Allende''s subsequent projects would be somewhat shorter but would still be long enough to sustain some of the elaborate description and careful character building associated with The House of the Spirits. For example, word count estimates indicate that ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 51% of its users answer it correctly, in 1:30 on average; the middle half of correct answers take 56s to 2:12.',
  '[
    {"label": "A", "body": "Eva Luna is half the length of The House of the Spirits, as are two other books that Allende completed after 1982."},
    {"label": "B", "body": "two subsequent Allende novels, Of Love and Shadows and Daughter of Fortune, were meant to achieve higher word counts than The House of the Spirits."},
    {"label": "C", "body": "both Eva Luna and Daughter of Fortune approach the low-estimate word count for The House of the Spirits."},
    {"label": "D", "body": "Eva Luna has been misclassified as one of Allende''s shortest published books."}]'::jsonb,
  'C', 'Why C is correct: The blank needs later books that are somewhat shorter but still long. The low estimate for The House of the Spirits is 120,000 words. The estimates for Eva Luna go up to 120,000 and those for Daughter of Fortune up to 110,000, so both come close.

Why the others are wrong
A: The table does not show that three later books are half as long. For example, Daughter of Fortune has at least 106,000 words, well over half of even the highest estimate (160,000).
B: The table shows lower word counts for both books, and it says nothing about what Allende intended.
D: The table says nothing about how the book has been classified, and this does not show that later books were still long.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q101.png');

-- Q102 · Hierarchy in Aboriginal communities
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q102', 'information_and_ideas',
  'Anthropologists who have studied 19th-century Aboriginal communities in Australia have attempted to understand these groups based on the prevalence or absence of rigidly hierarchical social structures. Earlier, there was some consensus among specialists that the presence of hierarchies varied on a community-by-community basis. More recently, one scholar has claimed that all of the Aboriginal communities exhibited strong tendencies towards obedience to authority, with "men of established family lineage" as the most powerful community members.',
  null,
  'Which finding, if true, would most directly contradict the scholar''s claim?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 1:36 on average; the middle half of correct answers take 1:06 to 2:19.',
  '[
    {"label": "A", "body": "Hierarchies were observed in Aboriginal communities even during conflicts that called for close cooperation between high-ranking and low-ranking families."},
    {"label": "B", "body": "Ceremonies in some communities accentuated leadership roles that, to observers from outside the community, would not be completely apparent from community members'' interactions."},
    {"label": "C", "body": "Aboriginal communities dominated by men featured a form of social mobility that allowed men born into the lowest-ranking families to assume leadership positions based on personal merit."},
    {"label": "D", "body": "Hierarchical Aboriginal communities often featured a rigorously observed split between the forms of work delegated to men and those delegated to women, and this split was observed in both high-ranking and low-ranking families."}]'::jsonb,
  'C', 'Why C is correct: The scholar says that the most powerful people were men from established families. If men from the lowest-ranking families could become leaders through merit, power did not depend on family lineage.

Why the others are wrong
A: This says that hierarchies held even in times of conflict, which supports the scholar.
B: This says that leadership roles existed even when outsiders could not easily see them. That does not contradict the scholar.
D: This is about how work was divided between men and women, not about who held power.',
  'published', 'command_of_evidence');

-- Q103 · US unions and strikes
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q103', 'information_and_ideas',
  'Towards the end of the nineteenth century, then into the beginning of the twentieth, US labor unions boasted robust membership. Employees who joined unions participated in strikes and other protest actions, and nearly 1,000 major strikes occurred in ______',
  null,
  'Which choice most effectively uses data from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 25s on average; the middle half of correct answers take 14s to 46s.',
  '[
    {"label": "A", "body": "1890, when 450,000 people belonged to US unions."},
    {"label": "B", "body": "1910, when each union in the US had at least 2,500 members."},
    {"label": "C", "body": "1913, when more than two million people were US union members."},
    {"label": "D", "body": "1913, when US union membership was much higher than in 1910."}]'::jsonb,
  'A', 'Why A is correct: The table gives 1,000 major strikes for 1890. In the same column, union membership is 450,000.

Why the others are wrong
B: From 1910 to 1913 there were 2,500–3,000 major strikes per year, not 1,000. The figure of 2,500 also counts strikes, not members of a union.
C: The membership figure is right for this period, but the number of strikes was 2,500–3,000 per year.
D: The number of strikes does not match, and the table gives one range for 1910–1913, so it does not compare the two years.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q103.png');

-- Q104 · The Porteus Maze Test
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q104', 'information_and_ideas',
  'Designed by Stanley Porteus around 1914 and still used in evaluating the planning capabilities of participants, the Porteus Maze Test consists of mazes of graduated difficulty: an individual completing the test''s tasks will be presented with a series of mazes to finish without set time limits but with penalties for reaching dead ends in a given maze. Designers of cognitive evaluations continue to view the Porteus Maze Test as usefully demarcated from multiple-choice assessments, which, these designers claim, are tailored to different parameters in testing critical thinking.',
  null,
  'Which fact, if true, would best support the evaluation designers'' view of the Porteus Maze Test?',
  'hard', 'OnePrep rates this hard: 25% of its users answer it correctly, in 1:42 on average; the middle half of correct answers take 1:06 to 2:27.',
  '[
    {"label": "A", "body": "Some items on a multiple-choice cognitive exam and to a lesser extent those on the Porteus Maze Test can be understood as reiterating the same skills with subtle variations."},
    {"label": "B", "body": "Multiple-choice evaluations of critical thinking feature questions that become progressively harder, even though designers of these evaluations do not necessarily apprise participants of this escalation of difficulty levels."},
    {"label": "C", "body": "Popular multiple-choice cognitive assessments tend to be strictly timed."},
    {"label": "D", "body": "Failure on an individual maze in a Porteus Maze Test will result in a participant being reassigned the same maze or a comparable maze, whereas success on a given maze leads to the assignment of a more challenging maze."}]'::jsonb,
  'C', 'Why C is correct: The designers say that the maze test is clearly different from multiple-choice tests, which use "different parameters." The passage says that the maze test has no set time limits. If multiple-choice tests are strictly timed, that is a real difference in how the two kinds of test work.

Why the others are wrong
A: This says that both kinds of test repeat the same skills. It points mostly to a similarity.
B: The maze test also gets harder as it goes on ("graduated difficulty"), so this is a similarity, not a difference.
D: This gives more detail about the maze test alone. It says nothing about multiple-choice tests, so it shows no difference.',
  'published', 'command_of_evidence');

-- Q105 · Thoreau's "Stanzas Written at Walden"
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q105', 'information_and_ideas',
  '"Stanzas Written at Walden" is a poem by Henry David Thoreau, an American philosopher who at one point occupied a small cabin near Walden Pond in Massachusetts. In its depictions of nature, Thoreau''s poem emphasizes the visual splendor of the speaker''s surroundings:',
  null,
  'Which choice from "Stanzas Written at Walden" best illustrates the claim?',
  'hard', 'OnePrep rates this hard: 83% of its users answer it correctly, in 40s on average; the middle half of correct answers take 25s to 1:05.',
  '[
    {"label": "A", "body": "\"The snow is summer''s canopy, / Which she herself put on.\""},
    {"label": "B", "body": "\"Fair blossoms deck the cheerful trees, / And dazzling fruits depend\""},
    {"label": "C", "body": "\"Out on the silent pond straightway / The restless ice doth crack\""},
    {"label": "D", "body": "\"Eager I hasten to the vale, / As if I heard brave news\""}]'::jsonb,
  'B', 'Why B is correct: The claim is about how beautiful the surroundings look. In choice B, "fair" blossoms decorate the trees, and the fruits are "dazzling." Both words describe a splendid sight.

Why the others are wrong
A: This compares snow to a covering for summer. It is a picture of nature, but nothing in it is described as splendid.
C: This is mostly about sound and movement: the pond is silent and the ice cracks.
D: This is about the speaker''s eagerness, not about how the surroundings look.',
  'published', 'command_of_evidence');

-- Q106 · Thomas Kuhn's scientific background
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q106', 'information_and_ideas',
  'Thomas Kuhn''s The Structure of Scientific Revolutions (1962) sets forth an extensive and still widely respected account of how long periods of settled scientific work give way to revolutionary changes in scientific thinking. Writing a paper on Kuhn''s book for a course in intellectual history, a student claims that Kuhn''s own scientific background meaningfully contributed to Kuhn''s ideas about scientific thinking.',
  null,
  'Which finding, if true, would most directly support the student''s claim?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 31s on average; the middle half of correct answers take 17s to 1:01.',
  '[
    {"label": "A", "body": "Kuhn trained as a physicist and drew upon this academic specialty when formulating the ideas in his book."},
    {"label": "B", "body": "Kuhn''s best known academic appointment was a professorship in philosophy at the Massachusetts Institute of Technology."},
    {"label": "C", "body": "At present, Kuhn''s book would more likely appear as an assigned reading in a course on the history of science than as a textbook in a laboratory science course."},
    {"label": "D", "body": "Some of the terminology popularized by Kuhn''s book is still regularly used by science professors in their lectures."}]'::jsonb,
  'A', 'Why A is correct: The student claims that Kuhn''s scientific background shaped his ideas. Choice A gives the background (physics) and says that he used it to form the ideas in his book.

Why the others are wrong
B: This is about a job in philosophy, not about a background in science.
C: This is about where the book is read today, not about what shaped it.
D: This is about the influence of the book on others, not about what influenced Kuhn.',
  'published', 'command_of_evidence');

-- Q107 · Earnings of classic silent films
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q107', 'information_and_ideas',
  'Early silent films that emerged from US studios included modern dramas like The Big Parade and Way Down East, comedies like The Kid and The Gold Rush, and historical epics like Ben-Hur. Contemplating the gross earnings and the production budgets for these five films, one film critic has argued that different levels of return on investment were expected for different film genres.',
  null,
  'Which choice best describes information from the table that supports the film critic''s argument?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 39s to 1:47.',
  '[
    {"label": "A", "body": "The Big Parade had the lowest production budget and the highest estimated gross of the five films under consideration."},
    {"label": "B", "body": "Way Down East achieved a return on investment of 625 percent and had a budget of under one million dollars."},
    {"label": "C", "body": "Measured as a percentage, return on investment for The Gold Rush was more than triple the return on investment for Ben-Hur."},
    {"label": "D", "body": "The Kid had the highest return on investment of any of the five films considered."}]'::jsonb,
  'C', 'Why C is correct: The argument is about return on investment in different genres. Choice C compares two genres: The Gold Rush, a comedy, returned 460%, while Ben-Hur, a historical epic, returned only 138%. That is more than three times as much.

Why the others are wrong
A: This is not accurate, because The Kid had the lowest budget ($250,000). It also says nothing about genre or return on investment.
B: This describes one film, so it does not compare genres.
D: This is accurate, but it names only one film and does not connect its return to its genre.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q107.png');

-- Q108 · What captive toucans eat
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q108', 'information_and_ideas',
  'Yellow-throated toucans (Ramphastos ambiguus) consume a diet dominated by fruit and vegetables in the wild. In captivity, the same birds are provided with comparable food sources, frequently supplemented by pellets that supply these tropical birds with specialized vitamins. Four yellow-throated toucans from a local zoo in Costa Rica enjoy a balanced diet of this sort, though "balanced" does not denote equal portions of these food sources, since ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 71% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 46s to 1:46.',
  '[
    {"label": "A", "body": "Nico, Danilo, Pablo, and Davide all consume a considerably greater mass of fresh fruit than of any other food source on a weekly basis."},
    {"label": "B", "body": "Danilo and Davide consume slightly more fresh fruit and significantly smaller portions of vegetables than Nico and Pablo do."},
    {"label": "C", "body": "Nico, Danilo, and Pablo all consume 70 grams or more of fiber pellets, while Davide consumes 50 grams of fiber pellets."},
    {"label": "D", "body": "Pablo consumes more grams of vegetables than any other toucan, but Davide consumes the greatest mass of fresh fruit."}]'::jsonb,
  'A', 'Why A is correct: The blank must show that each toucan eats unequal amounts of the three foods. Every bird eats at least 150 grams of fruit, but no more than 80 grams of either vegetables or pellets.

Why the others are wrong
B: This compares some birds with others, not the foods in one bird''s diet. It is also not accurate, because Davide and Nico both eat 50 grams of vegetables.
C: This compares the birds on one food only. It does not compare portions of different foods.
D: This says which bird eats the most of two foods. It does not show that each bird''s portions are unequal.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q108.png');

-- Q109 · Piebald deer
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q109', 'information_and_ideas',
  'Deer that carry the recessive genes resulting in piebaldism (a whitish coat coloration with scattered dark markings) find themselves at a natural disadvantage in the wild. Piebald deer cannot effectively blend in with the brownish colors that dominate woodland surroundings. However, biologists who have studied these relatively rare deer in the wild have observed that the genetic makeup of piebald deer results in other disadvantages, including some that are not inherent in the coloring of these mammals.',
  null,
  'Which finding, if true, would best support the observation of the biologists who have studied piebald deer?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 45s to 1:44.',
  '[
    {"label": "A", "body": "Piebald deer represent only two percent of all deer in the US, and the extent to which a piebald deer''s coat exhibits whitening can vary considerably from animal to animal."},
    {"label": "B", "body": "A piebald deer is capable of producing offspring that do not exhibit piebaldism."},
    {"label": "C", "body": "Relatively few piebald deer have been observed in consistently snowy subarctic regions, where a piebald deer''s whitish coat might offer effective camouflage."},
    {"label": "D", "body": "The same genes that result in piebaldism result in stunted growth for a deer''s legs, inhibiting the animal''s ability to flee hunters and predators."}]'::jsonb,
  'D', 'Why D is correct: The biologists say that the genes cause disadvantages that have nothing to do with color. Choice D gives one: the same genes stunt the legs, so the deer cannot run away as well.

Why the others are wrong
A: This is about how common the deer are and how their coats vary. It names no disadvantage.
B: This is about offspring. It does not describe a disadvantage.
C: This is still about coat color and camouflage, not a disadvantage separate from color.',
  'published', 'command_of_evidence');

-- Q110 · Werther's letter about the town
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q110', 'information_and_ideas',
  'The Sorrows of Young Werther is a 1774 short novel by Johann Wolfgang von Goethe, here in R. D. Boylan''s translation from the original German text. In the novel, Werther writes a letter that indicates both pleasure and displeasure regarding his living situation: ______',
  null,
  'Which quotation from The Sorrows of Young Werther most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 91% of its users answer it correctly, in 38s on average; the middle half of correct answers take 24s to 1:01.',
  '[
    {"label": "A", "body": "\"Misunderstandings and neglect occasion more mischief in the world than even malice and wickedness.\""},
    {"label": "B", "body": "\"The town itself is disagreeable; but then, all around, you find an inexpressible beauty of nature.\""},
    {"label": "C", "body": "\"A wonderful serenity has taken possession of my entire soul, like these sweet mornings of spring which I enjoy with my whole heart.\""},
    {"label": "D", "body": "\"I examine my own being, and find there a world, but a world rather of imagination and dim desires, than of distinctness and living power.\""}]'::jsonb,
  'B', 'Why B is correct: The claim needs both displeasure and pleasure about where Werther lives. In choice B, the town is "disagreeable," but the nature around it has "inexpressible beauty."

Why the others are wrong
A: This is a general remark about the world, not about where Werther lives.
C: This shows only pleasure.
D: Werther looks at his inner life here, not at his living situation.',
  'published', 'command_of_evidence');

-- Q111 · Masago in Daughters of Nijo
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q111', 'information_and_ideas',
  'Daughters of Nijo is a 1904 novel by Onoto Watanna. In the text, a young girl named Masago listens carefully to other characters: ______',
  null,
  'Which quotation from Daughters of Nijo most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 42% of its users answer it correctly, in 48s on average; the middle half of correct answers take 30s to 1:12.',
  '[
    {"label": "A", "body": "\"As a little girl, Masago had been remarkable chiefly for her docile and quiet ways.\""},
    {"label": "B", "body": "\"Masago''s schoolmates thought her quiet disposition indicative of secretiveness and even slyness.\""},
    {"label": "C", "body": "\"[Masago] had never been known to express herself on any question, though no one gave closer attention to any matter under controversy than she.\""},
    {"label": "D", "body": "\"Secrets were well guarded within Masago''s silent little head and as safe as if unspoken.\""}]'::jsonb,
  'C', 'Why C is correct: The claim is that Masago listens carefully. Choice C says that "no one gave closer attention" than she did when a matter was being argued about.

Why the others are wrong
A: This says that Masago is quiet. A quiet person is not always a careful listener.
B: This tells us what her schoolmates thought of her quietness, not how well she listened.
D: This says that Masago keeps secrets. It does not say that she pays close attention to others.',
  'published', 'command_of_evidence');

-- Q112 · Presolar grains
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q112', 'information_and_ideas',
  'Scientists such as Sachiko Amari of Washington University in St. Louis have peered into the early composition of the universe by studying presolar grains, mineral traces that are older than our Sun and its surrounding planets. Finding grains of this sort poses difficulties: one reason, Amari explains, is that the processes that created the solar system itself either destroyed or chemically transformed many of the presolar grains within our solar system''s bounds. Still, presolar grains unaffected by these processes have been located and examined by planetary scientists.',
  'presolar grains unaffected by these processes have been located and examined by planetary scientists',
  'Which finding, if true, would most directly support the underlined claim?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:33 on average; the middle half of correct answers take 1:04 to 2:13.',
  '[
    {"label": "A", "body": "Presolar grains have occasionally been ejected during star formation and can become lodged in the rocky surfaces of meteorites."},
    {"label": "B", "body": "Known specimens of presolar grains consist of diamond-like substances that are relatively rare on the solar system''s rocky planets."},
    {"label": "C", "body": "Some of the best known samples of presolar grains were found on an Earth-bound meteorite older than the Sun."},
    {"label": "D", "body": "Particles resembling presolar grains but younger than the Sun reach Earth in the form of free-floating cosmic dust."}]'::jsonb,
  'C', 'Why C is correct: The claim is that scientists have found and studied grains that the formation of the solar system did not change. Choice C says that well-known samples came from a meteorite older than the Sun. If the meteorite existed before the solar system formed, its grains could have escaped those processes.

Why the others are wrong
A: This explains how grains can get into meteorites. It does not say that anyone has found unaffected ones.
B: This tells us what known grains are made of. It does not show that they were unaffected.
D: These particles are younger than the Sun, so they are not presolar grains.',
  'published', 'command_of_evidence');

-- Q113 · Insuring oil paintings
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q113', 'information_and_ideas',
  'To be compensated for artwork holdings in the event that a given work is damaged or destroyed, museums and similar institutions purchase insurance on individual items. Rates for insurance of this sort typically run between 1% and 2% of a single work''s value; a total sum for insurance is paid yearly to an insurance provider. Of four oil paintings in the private on-campus museum of a university, the one that involves the greatest insurance rate, as a percentage of the painting''s current value, depicts ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'medium', 'OnePrep rates this medium: 45% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:31.',
  '[
    {"label": "A", "body": "the countryside of France."},
    {"label": "B", "body": "a naval battle."},
    {"label": "C", "body": "the countryside of Spain."},
    {"label": "D", "body": "an 18th-century politician."}]'::jsonb,
  'D', 'Why D is correct: The sentence asks for the highest insurance rate as a percentage of value, which is the last column. The painting of the 18th-century politician has the highest rate, 2.00%.

Why the others are wrong
A: This painting costs the most to insure in dollars (3,250), but its rate is only 1.08% of its value.
B: This painting has the lowest rate, 0.86%.
C: This painting''s rate is 1.00%, half the politician''s rate.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q113.png');

-- Q114 · Flying squirrel evolution
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q114', 'information_and_ideas',
  'Flying squirrels captivate both casual onlookers and biologists, with the latter group often paying particular attention to the physics of how flying squirrels launch from trees and maneuver through the air. Nonetheless, Isaac Casanovas-Vilar, Joan Garcia-Porta, and colleagues asserted in 2018 research that a different issue—the "evolutionary story" of flying squirrels—had not been thoroughly investigated.',
  null,
  'Which finding, if true, would most directly support the assertion by Casanovas-Vilar, Garcia-Porta, and colleagues?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 39s on average; the middle half of correct answers take 21s to 1:06.',
  '[
    {"label": "A", "body": "Scientists have determined that specialized bone configurations enable flying squirrels to fly, and the fossil record reveals comparable configurations among extinct flying squirrel species."},
    {"label": "B", "body": "Flying squirrels from species that are now extinct grew to much larger sizes than those observed among today''s flying squirrels."},
    {"label": "C", "body": "Before 2018, scientists were aware of but had not extensively studied the unearthed remains of extinct flying squirrel species."},
    {"label": "D", "body": "Scientists closely investigated the fossilized teeth and jaws of extinct flying squirrels before 2018."}]'::jsonb,
  'C', 'Why C is correct: The assertion is that the evolution of flying squirrels had not been studied thoroughly. Fossils of extinct species are key evidence about evolution, so if scientists knew of these remains but had not studied them much, the assertion is supported.

Why the others are wrong
A: This describes something scientists have already learned about fossils. It does not show that the topic was neglected.
B: This is a fact about the size of extinct species. It says nothing about how much research had been done.
D: This says the fossils were studied closely before 2018, which would weaken the assertion.',
  'published', 'command_of_evidence');

-- Q115 · T cells and aging
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q115', 'information_and_ideas',
  'Ensuring health for people of older ages is often a matter of facilitating the effective functioning of immune system responses. To fight pathogens, the body of a mammal (human or otherwise) relies in part upon T cells, which are produced by the thymus gland and for the most part decrease in number over time. However, on the basis of one recent study, neuroscientist Feng Zhang and collaborating researcher Mirco Friedrich claim that T cell counts could be supplemented or at least stabilized by artificially promoting local T cell generation within the bodies of mammals.',
  null,
  'Which research finding, if true, best supports the claim by Zhang and Friedrich?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 1:19 on average; the middle half of correct answers take 52s to 1:56.',
  '[
    {"label": "A", "body": "The thymus gland naturally shrinks as a person ages, resulting in a decrease in the body''s ability to produce T cells."},
    {"label": "B", "body": "While humans and other mammals rely on T cells, most attempts to experimentally increase T cell counts have focused on mammals such as mice."},
    {"label": "C", "body": "Delivering messenger RNA to the liver of an aging mouse can stimulate the production of new T cells regardless of the mouse''s age."},
    {"label": "D", "body": "Generating T cells by injecting messenger RNA into the circulatory system, which spans nearly the entire body of a mammal, has mostly proven unsuccessful."}]'::jsonb,
  'C', 'Why C is correct: The claim is that T cell numbers can be raised or kept steady by artificially causing T cells to form in a particular place in the body. Choice C gives an example: a treatment aimed at one organ, the liver, leads an aging mouse to make new T cells.

Why the others are wrong
A: This explains why T cell counts fall with age. It does not show that they can be raised artificially.
B: This tells us which animals have been studied, not whether the attempts worked.
D: This describes attempts that mostly failed, so it does not support the claim.',
  'published', 'command_of_evidence');

-- Q116 · Shipping routes and tolls
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q116', 'information_and_ideas',
  'Ports located along major shipping routes use any of a few different methods to obtain revenue from vessels that pass through. It might be expected that a particularly high-volume shipping route, as indicated by the number of annual vessel transits for the route in question, would use direct tolls rather than provisioning of transportation services to garner considerable funds. As one statistician observes, though, the opposite appears to be the case for the funds accrued through maritime traffic for three major shipping routes.',
  null,
  'Which choice most effectively uses information from the table to support the statistician''s observation?',
  'medium', 'OnePrep rates this medium: 71% of its users answer it correctly, in 1:24 on average; the middle half of correct answers take 51s to 2:05.',
  '[
    {"label": "A", "body": "The Panama Canal, the Suez Canal, and the Strait of Malacca all had different levels of annual vessel transit traffic and relied on different main sources of revenue."},
    {"label": "B", "body": "Although the Strait of Malacca relied mainly on transportation services, the Suez Canal and the Panama Canal both relied heavily on direct transit tolls despite having fewer annual vessel transits."},
    {"label": "C", "body": "Roughly 25 to 40 percent of all global trade moves through the Strait of Malacca, which experienced between 84,000 and 90,000 annual vessel transits."},
    {"label": "D", "body": "The Panama Canal and the Suez Canal collectively handle between 17 and 21 percent of all global trade and primarily rely on direct tolls for revenue."}]'::jsonb,
  'B', 'Why B is correct: The statistician observes that the busiest route does not rely on tolls. Choice B links traffic to revenue: the Strait of Malacca has the most transits but earns mainly from transportation services, while the two less busy canals rely on tolls.

Why the others are wrong
A: This is not accurate. The Suez Canal and the Panama Canal have the same main source of revenue, direct transit tolls.
C: This describes how busy the Strait of Malacca is but does not mention revenue.
D: This covers only the two canals. Without the busier Strait of Malacca, there is no comparison to support the observation.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q116.png');

-- Q117 · Don Roderick's plan
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q117', 'information_and_ideas',
  'The Betrothed is an 1834 English translation of a novel by Alessandro Manzoni. In the text, a young nobleman named Don Roderick sets into motion a plan that could prove harmful to others: ______',
  null,
  'Which quotation from The Betrothed most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 31% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:30.',
  '[
    {"label": "A", "body": "\"[Don Roderick] felt his indignation at the insult which had been offered him increase.\""},
    {"label": "B", "body": "\"If Don Roderick had no share in creating these misfortunes, he rejoiced in them as if they had been his own work.\""},
    {"label": "C", "body": "\"Don Roderick, more than ever determined on the accomplishment of his infamous enterprise, had resolved to seek the assistance of a powerful man.\""},
    {"label": "D", "body": "\"Don Roderick liked to play the tyrant, but not openly; tyranny was with him a means, not an end; he wished to live at ease in the city, and enjoy the advantages, pleasures, and honours of civilised life.\""}]'::jsonb,
  'C', 'Why C is correct: The claim has two parts: a plan that could harm others, and action to start it. Choice C shows both. An "infamous enterprise" is a shameful plan, and Don Roderick has decided to get a powerful man''s help to carry it out.

Why the others are wrong
A: This shows that he is angry about an insult. It does not mention a plan.
B: This says he enjoys other people''s misfortunes but had no part in causing them, so it does not show him acting on a plan.
D: This describes his character and the life he wants. It does not show him starting a specific plan.',
  'published', 'command_of_evidence');

-- Q118 · Dew point in Malabo
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q118', 'information_and_ideas',
  'Clouds begin to form when the temperature in a region of air cools to a "dew point" temperature, causing water vapor to condense. Recently, on a single day in July, meteorologists recorded air temperatures and dew point temperatures in the African city of Malabo (the capital of Equatorial Guinea). Based on the gathered data, additional clouds could have formed if ______',
  null,
  'Which completion of the text is best supported by data from the graph?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 38s to 1:41.',
  '[
    {"label": "A", "body": "the air temperature at ground level had risen by several degrees Celsius."},
    {"label": "B", "body": "the air temperature at 1,000 meters above ground level had dropped slightly."},
    {"label": "C", "body": "the dew point at 2,000 meters above ground level had dropped below the air temperature at this altitude."},
    {"label": "D", "body": "air temperatures at ground level and at 1,000 meters above ground level had simultaneously risen."}]'::jsonb,
  'B', 'Why B is correct: Clouds form when air cools to its dew point. At 1,000 meters the air temperature is less than one degree above the dew point, so a slight drop would bring the air to its dew point and allow clouds to form.

Why the others are wrong
A: At ground level the air is already warmer than its dew point. Warming it further would move it away from the dew point.
C: At 2,000 meters the air temperature and dew point are equal, so clouds can already form there. A lower dew point would make clouds less likely.
D: Warmer air at both heights would be further from the dew point, so clouds would be less likely.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q118.png');

-- Q119 · The Crushed Flower
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q119', 'information_and_ideas',
  '"The Crushed Flower" is a short story by Leonid Andreyev, published in English in 1916. In the story, Yura is a six-year-old boy who is intensely interested in his immediate surroundings:',
  null,
  'Which quotation from "The Crushed Flower" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 94% of its users answer it correctly, in 43s on average; the middle half of correct answers take 26s to 1:09.',
  '[
    {"label": "A", "body": "\"He did not know the stars so well, for he went to bed early. He knew well and remembered only one star—the green, bright and very attentive star that rises in the pale sky just before you go to bed.\""},
    {"label": "B", "body": "\"Everything was enormous to him—the fences, the dogs and the people—but that did not at all surprise or frighten him; that only made everything particularly interesting.\""},
    {"label": "C", "body": "\"The grown people behaved so foolishly and asked such absurd, dull questions about things that everybody knew, that it was necessary for him also to make believe that he was foolish.\""},
    {"label": "D", "body": "\"He could say with certainty that his father was very great, terribly wise, that he possessed immense power, which made him a person to be feared somewhat.\""}]'::jsonb,
  'B', 'Why B is correct: The claim is that Yura is very interested in what is around him. Choice B names things around him, the fences, dogs and people, and says their size made everything "particularly interesting."

Why the others are wrong
A: This says he does not know the stars well. Stars are also far away, not part of his immediate surroundings.
C: This shows that he finds adults foolish and dull, not that he is interested in his surroundings.
D: This gives his opinion of his father. It does not show interest in the things around him.',
  'published', 'command_of_evidence');

-- Q120 · Han Dynasty government
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q120', 'information_and_ideas',
  'Han Dynasty China (206 BCE to 220 CE) has been construed as entailing a radical split from the bureaucratic procedures of its immediate predecessor, the Qin Dynasty. Prominent among Han Dynasty innovations were the development of a more hierarchical central government and the use of Confucian texts within testing requirements for entry and advancement in the Chinese Civil Service. Despite these changes, some Han Dynasty standards of governance and administration should be best understood as existing in continuity with earlier practices.',
  'some Han Dynasty standards of governance and administration should be best understood as existing in continuity with earlier practices.',
  'Which quotation from a scholar specializing in the politics of ancient civilizations best supports the underlined claim?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 1:20 on average; the middle half of correct answers take 48s to 2:02.',
  '[
    {"label": "A", "body": "\"If anything, reliance upon familial connections to determine government posts was an expectation antecedent to the Qin Dynasty, and Han officials accelerated the Qin-era movement towards a more rigorously merit-based system.\""},
    {"label": "B", "body": "\"Within the Han administrative framework, a relatively small number of highest-ranking officials supervised a vast and somewhat less rigorously differentiated bureaucracy.\""},
    {"label": "C", "body": "\"Advancement from one government position to the next during the Han Dynasty was contingent upon a knowledge of classical literary and philosophical thought, mostly as embodied in Confucian texts, to an extent unseen earlier in Chinese history.\""},
    {"label": "D", "body": "\"Han governance relied upon a degree of economic growth unanticipated by Qin officials, necessitating changes to commercial life that, if only at first, took administrators by surprise.\""}]'::jsonb,
  'A', 'Why A is correct: The claim is that some Han practices continued earlier ones. Choice A says that Han officials "accelerated the Qin-era movement" toward a merit-based system, so they carried forward something the Qin had begun.

Why the others are wrong
B: This describes how the Han government was organized. It makes no comparison with earlier practice.
C: This describes something "unseen earlier in Chinese history," which is a change, not continuity.
D: This describes conditions that Qin officials had not expected and the changes that followed, so it also shows a break with the past.',
  'published', 'command_of_evidence');

-- Q121 · Railroad poems and songs
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q121', 'information_and_ideas',
  'During the 1800s, railroads both spanned the United States and intrigued American poets: Henry David Thoreau (in "What''s the Railroad to Me?") and Walt Whitman (in "To a Locomotive in Winter") considered the role of the railroad in verse. Railroads also inspired folk songs, some of them sung by the laborers who cleared land, built bridges, and laid tracks for railroad transit. One scholar claims that the direct lines of influence between the poems and folk songs were slim at best, with creators in one medium indifferent to creators in the other.',
  null,
  'Which piece of information, if true, would most directly support the scholar''s claim?',
  'hard', 'OnePrep rates this hard: 61% of its users answer it correctly, in 1:38 on average; the middle half of correct answers take 1:08 to 2:19.',
  '[
    {"label": "A", "body": "Whitman''s \"To a Locomotive in Winter\" follows Whitman''s other poems in deploying periodic sentences in long lines, echoing neither the rhythmic puffing of a locomotive nor the quick, heady repetitions of railroad songs."},
    {"label": "B", "body": "Whitman and Thoreau both celebrated manual labor beyond industrial work: arguably, both men saw farmwork as offering an ennobling access to nature."},
    {"label": "C", "body": "Thoreau, who believed that railroads had promoted efficiency in a manner that seemed to collapse time and space, had no personal interest in riding railroads himself, a sentiment that \"What''s the Railroad to Me?\" captures."},
    {"label": "D", "body": "Presumably \"nature poets,\" Whitman and Thoreau were in fact surrounded by railroad infrastructure, and even Thoreau''s rural retreat at Walden Pond was within easy walking distance of railroad tracks."}]'::jsonb,
  'A', 'Why A is correct: The claim is that the railroad poems and railroad folk songs hardly influenced each other. Choice A compares the two directly: Whitman''s poem follows his usual style and does not echo the repetitions of railroad songs.

Why the others are wrong
B: This is about the poets'' views on farmwork. It does not mention folk songs.
C: This is about Thoreau''s attitude to riding trains, not about any link between his poem and folk songs.
D: This shows that the poets lived near railroads. It does not say whether songs influenced their poems.',
  'published', 'command_of_evidence');

-- Q122 · Bouncing balls
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q122', 'information_and_ideas',
  'To investigate how objects bounce when dropped from a height, students in a physics course released two balls from a height of five meters. Then, the students used a video camera to record the maximum height that each ball reached after a given bounce.

Reflecting on the gathered data, one of the students claimed that the maximum height reached by a ball will decrease by a constant amount from one bounce to the next.',
  null,
  'Which choice most effectively uses information from the graph to contradict the student''s claim about bounce heights?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 36s to 1:36.',
  '[
    {"label": "A", "body": "Between its first bounce and its second bounce, the maximum height reached by the tennis ball decreased by nearly 2.5 meters."},
    {"label": "B", "body": "After its third bounce, the golf ball failed to bounce to a height that was large enough for the students to record."},
    {"label": "C", "body": "From one bounce to the subsequent bounce, the maximum height reached by the tennis ball decreased between 40 and 50 percent."},
    {"label": "D", "body": "The tennis ball consistently registered higher bounce heights than the golf ball did."}]'::jsonb,
  'C', 'Why C is correct: The student says the height falls by the same amount each time. The graph shows the tennis ball losing a similar percentage each time, between 40 and 50 percent. A similar percentage of a smaller and smaller height is a smaller and smaller amount: the drops are about 1.2, 0.7 and 0.4 meters.

Why the others are wrong
A: This is not accurate. The height fell from 3.0 meters to about 1.8 meters, a drop of about 1.2 meters.
B: This is about one missing measurement. It does not compare the drops from bounce to bounce.
D: This compares the two balls with each other. The claim is about how one ball''s height changes from bounce to bounce.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q122.png');

-- Q123 · Startup valuation
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q123', 'information_and_ideas',
  'For a recently founded company that generates enthusiasm, there can be stark differences between the company''s actual valuation and the value that investors, journalists, and members of the public attribute (perhaps inaccurately) to the company. Such a startup is likely to see its actual value exceed its perceived value by the greatest percentage of its late-stage valuation during a growth stage involving ______',
  null,
  'Which choice uses relevant and accurate information from the graph to complete the text?',
  'medium', 'OnePrep rates this medium: 51% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 34s to 1:35.',
  '[
    {"label": "A", "body": "initial enthusiasm."},
    {"label": "B", "body": "diminished enthusiasm."},
    {"label": "C", "body": "product adoption."},
    {"label": "D", "body": "product traction."}]'::jsonb,
  'C', 'Why C is correct: We need the stage where the actual value is furthest above the perceived value. At product adoption the actual value is about 56% and the perceived value about 27%, a gap of about 29 points, the largest on the graph.

Why the others are wrong
A: At this stage the perceived value is far above the actual value, which is the opposite of what the sentence describes.
B: The actual value is higher here, but only by about 19 points.
D: The actual value is higher here, but only by about 18 points.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q123.png');

-- Q124 · Asian wild cattle
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q124', 'information_and_ideas',
  'Several species of Asian cattle have robust populations today, but some of these species have become extremely rare in the wild, as in the case of the tamaraw (estimated at 500 individuals) and the saola (estimated at under 100 individuals). Given these facts, one environmental scientist has claimed that the survival and proliferation of a given Asian cattle species is largely dependent on the degree of success with which that species has been domesticated.',
  null,
  'Which finding, if true, would most effectively challenge the environmental scientist''s claim?',
  'hard', 'OnePrep rates this hard: 51% of its users answer it correctly, in 1:34 on average; the middle half of correct answers take 1:03 to 2:14.',
  '[
    {"label": "A", "body": "Domesticated water buffalo (at 172 million individuals) are much more numerous than wild water buffalo (at a few thousand individuals); nonetheless, a domesticated water buffalo would be sturdy enough to survive in the wild for a moderate amount of time."},
    {"label": "B", "body": "Though domesticated, Asia''s Bali cattle are not simply raised for meat and are also useful for plowing land, in part because they have a high level of physical endurance closer to that typically expected of wild cattle."},
    {"label": "C", "body": "The gaur is a cattle species that to some extent can be found in wilderness preserves; wild gaur populations were at one point classified as highly vulnerable but have exhibited a likely recent increase from 20,000 to 34,000 individuals."},
    {"label": "D", "body": "Yaks continue to roam mountainous regions of Asia, yet wild yaks and domesticated yaks are sometimes construed as representing different cattle species and have different counts of surviving individuals: roughly 10,000 wild yaks and over 12 million domestic yaks."}]'::jsonb,
  'C', 'Why C is correct: The claim is that a species thrives mainly because people have domesticated it. Choice C describes wild gaur whose numbers have grown, so a species can increase without being domesticated.

Why the others are wrong
A: Domesticated water buffalo far outnumber wild ones, which supports the claim.
B: This describes how a domesticated animal is used. It says nothing about whether wild species can survive or increase.
D: Domestic yaks far outnumber wild yaks, which also supports the claim.',
  'published', 'command_of_evidence');

-- Q125 · Ernest Alembert's view
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q125', 'information_and_ideas',
  'The Adventures of Ernest Alembert is a short novel by Charlotte Brontë, written in 1830 and first published in 1896. At one point in a journey through a rugged landscape, Ernest, the protagonist of the novel, is stunned and pleased by a particular scene:',
  null,
  'Which quotation from The Adventures of Ernest Alembert most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 88% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 1:23.',
  '[
    {"label": "A", "body": "\"The rising dawn found Ernest and his unknown guide wending their way down the long valley. It was a still, gloomy October morning. The sky was obscured by grey clouds.\""},
    {"label": "B", "body": "\"The scene was now grand and awful in the extreme. Around lay the dark desert heath, unenlivened by a single streak of verdure; its beautiful pink flowers were withered, and their fragrance had vanished.\""},
    {"label": "C", "body": "\"When Ernest emerged from the wood, this view, bursting at once upon his eyes, completely overpowered him. For a long time he stood speechless, gazing intently upon it. His mind seemed to be elevated and enlarged by the resplendency of the vision.\""},
    {"label": "D", "body": "\"After a while, when the night had closed in, Ernest came to the brow of a lofty precipice. Overcome with fatigue he cast himself upon the ground and began to gaze into the profound depth beneath him.\""}]'::jsonb,
  'C', 'Why C is correct: The claim is that a scene both stuns and pleases Ernest. In choice C the view "completely overpowered him" and left him "speechless," and it lifted his mind with its splendor.

Why the others are wrong
A: This describes a gloomy morning. It does not give Ernest''s reaction.
B: This describes a grand but bleak scene. It does not say how Ernest felt about it.
D: Ernest is overcome by tiredness here, not by the beauty of what he sees.',
  'published', 'command_of_evidence');

-- Q126 · Default settings
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q126', 'information_and_ideas',
  'Given a range of options, many website and software users nonetheless adhere to default options (including color scheme, font, accessibility features, and automated reminders) even when changing to a new option is possible. This phenomenon has been well documented by behavioral scientists such as Richard Thaler and Cass Sunstein, yet the likelihood that a user accustomed to a default will restore that default, provided that it is temporarily removed or replaced by a new option, has been much less studied. Anecdotal evidence suggests that one of the few instances of concerted effort involving default settings entails reverting back to a default once it has been replaced with a comparable but noticeably different choice.',
  'Anecdotal evidence suggests that one of the few instances of concerted effort involving default settings entails reverting back to a default once it has been replaced with a comparable but noticeably different choice.',
  'Which quotation from a visitor to a personal finance site would best illustrate the underlined claim?',
  'hard', 'OnePrep rates this hard: 70% of its users answer it correctly, in 1:26 on average; the middle half of correct answers take 48s to 2:08.',
  '[
    {"label": "A", "body": "\"I am often surprised to find that default options look incredibly convenient in the moment but can be easily replaced with other options that turn out to be much more efficient over the long run.\""},
    {"label": "B", "body": "\"Every time I go to the site using a new device, I experience the frustration of having to override randomized features and return to the color scheme that the site was using when I first signed up.\""},
    {"label": "C", "body": "\"Some of the features on the site appear to be replaced almost at random, but most of these are items like background wallpapers and color schemes, which I find to be rather unimportant to my overall experience.\""},
    {"label": "D", "body": "\"As a frequent visitor to the site, I find myself thinking less and less about which features were on the site when I first signed up and which ones are relatively new.\""}]'::jsonb,
  'B', 'Why B is correct: The claim is that people make an effort to go back to a default after it has been replaced. In choice B the visitor overrides the new features each time to get back the original color scheme.

Why the others are wrong
A: This visitor replaces defaults with better options, which is the opposite of going back to them.
C: This visitor notices the changes but does not care about them and makes no effort to undo them.
D: This visitor hardly thinks about which features are original, so there is no effort to restore a default.',
  'published', 'command_of_evidence');

-- Q127 · Pater on Coleridge
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q127', 'information_and_ideas',
  '"Coleridge" is an 1865 essay by Walter Pater. In the essay, Pater considers the legacy of British poet Samuel Taylor Coleridge, arriving at the judgment that Coleridge''s most remarkable contributions to modern thought are to be found in his interdisciplinary approach to criticism:',
  null,
  'Which quotation from "Coleridge" most effectively illustrates Pater''s claim about Coleridge''s achievement?',
  'hard', 'OnePrep rates this hard: 69% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 50s to 1:54.',
  '[
    {"label": "A", "body": "\"Perhaps the chief offence in Coleridge is an excess of seriousness, a seriousness arising not from any moral principle, but from a misconception of the perfect manner.\""},
    {"label": "B", "body": "\"This transcendental philosophy, chiefly as systematised by the mystic Schelling, Coleridge applied with an eager, unwearied subtlety, to the questions of theology, and poetic or artistic criticism. It is in his theory of poetry, of art, that he comes nearest to principles of permanent truth and importance: that is the least fugitive part of his prose work.\""},
    {"label": "C", "body": "\"We see [Coleridge] trying to apprehend the ''absolute,'' to stereotype forms of faith and philosophy, to attain, as he says, ''fixed principles'' in politics, morals, and religion.\""},
    {"label": "D", "body": "\"Coleridge, with his passion for the absolute, for something fixed where all is moving, his faintness, his broken memory, his intellectual disquiet, may still be ranked among the interpreters of one of the constituent elements of our life.\""}]'::jsonb,
  'B', 'Why B is correct: The claim has two parts: Coleridge brought different fields together in his criticism, and this was his most important work. Choice B says he applied philosophy to theology and to poetic and artistic criticism, and that his theory of art comes nearest to "permanent truth and importance."

Why the others are wrong
A: This points out a fault, too much seriousness, not an achievement.
C: This describes his search for fixed principles in several fields but does not mention criticism or call the work a success.
D: This gives him general praise but does not mention criticism or the use of different fields.',
  'published', 'command_of_evidence');

-- Q128 · Planting flowering trees
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q128', 'information_and_ideas',
  '"Planting Flowers on the Eastern Embankment" is a circa 820 CE poem by Bai Juyi, whose works were translated into English by Arthur Waley (1918). In the text, the speaker serves as governor of a province in China; this speaker decides to plant a group of trees based on a specific standard: ______',
  null,
  'Which quotation from "Planting Flowers on the Eastern Embankment" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 76% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 39s to 1:43.',
  '[
    {"label": "A", "body": "\"I took money and bought flowering trees / And planted them out on the bank to the east of the Keep. / I simply bought whatever had most blooms, / Not caring whether peach, apricot, or plum.\""},
    {"label": "B", "body": "\"In front there flows an ever-running stream; / Beneath there is built a little flat terrace. / Sometimes I sweep the flagstones of the terrace.\""},
    {"label": "C", "body": "\"The flower-branches screen my head from the sun; / The flower-buds fall down into my lap.\""},
    {"label": "D", "body": "\"I do not notice that the moon is level with the steps. / The people of Pa do not care for flowers; / All the spring no one has come to look.\""}]'::jsonb,
  'A', 'Why A is correct: The claim is that the speaker uses one standard to choose the trees. Choice A states it: he bought "whatever had most blooms" and did not care what kind of tree it was.

Why the others are wrong
B: This describes the place where he spends his time. It does not mention choosing trees.
C: This describes the trees after they are planted, not how they were chosen.
D: This says that other people take no interest in the flowers. It does not explain how he chose the trees.',
  'published', 'command_of_evidence');

-- Q129 · Mapping the seafloor
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q129', 'information_and_ideas',
  'Mapping the entire seafloor would facilitate benefits that extend well beyond the acquisition of somewhat esoteric knowledge about new marine species, asserts marine geographer Dawn Wright. Her work in bathymetry (the creation of topographical maps of deep sea regions) and that of other specialists at the Environmental Systems Research Institute (Esri) might yield the first comprehensive map of the ocean floor by 2030. In particular, by providing more accurate mapping of undersea faultlines, this endeavor could yield information that would help to predict and manage potentially catastrophic events such as tsunamis.',
  null,
  'Which fact, if true, would best support the assertion by Dawn Wright?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 1:26 on average; the middle half of correct answers take 1:00 to 2:03.',
  '[
    {"label": "A", "body": "Prior to the Esri project, much work in bathymetry was meant to account for changes in the topography of the seafloor."},
    {"label": "B", "body": "Catastrophic aboveground events such as tsunamis can be caused by undersea activity or by aboveground disruptions such as coastal landslides."},
    {"label": "C", "body": "Current bathymetry projects have yielded relatively little information about vulnerable deep sea species."},
    {"label": "D", "body": "Increased activity in undersea faultlines correlates directly with an increased likelihood of massive, tsunami-scale waves near oceanside communities."}]'::jsonb,
  'D', 'Why D is correct: Wright says that mapping the seafloor has wider benefits, such as helping to predict tsunamis by mapping faultlines. Choice D supplies the missing link: activity in undersea faultlines goes together with a higher chance of huge waves near coastal communities.

Why the others are wrong
A: This describes the purpose of earlier work. It does not show a wider benefit of mapping.
B: This says tsunamis can also start aboveground, so seafloor maps would not help with all of them. It does not show that mapping faultlines helps to predict them.
C: This is about knowledge of species, which is the benefit Wright wants to go beyond.',
  'published', 'command_of_evidence');

-- Q130 · Stellar mergers
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q130', 'information_and_ideas',
  'Stars that collide in a stellar merger combine in such a manner that the resulting single star''s mass is roughly equivalent to the masses of the two parent stars, though with some exceptions. Certain late-stage stars, particularly white dwarfs, meet in stellar mergers that annihilate both parent stars in a supernova explosion. Under other conditions, a stellar merger could lead to some mass loss but not enough to represent a sharp drop from the sum of the masses of the two parent stars, for example if ______',
  null,
  'Which choice most effectively uses accurate information from the table to complete the text?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 1:48 on average; the middle half of correct answers take 1:02 to 2:41.',
  '[
    {"label": "A", "body": "one MS star and a Red Giant formed a 2 M red giant star, and each parent star had the lowest observed mass for its category of star."},
    {"label": "B", "body": "one MS star and a Red Giant formed a 9.5 M red giant star, and each parent star had the highest observed mass for its category of star."},
    {"label": "C", "body": "the collision of two massive MS stars formed a 20 M blue supergiant star, and each parent star had the lowest observed mass for a massive MS star."},
    {"label": "D", "body": "the collision of two massive MS stars formed a 75 M blue supergiant star, and each parent star had the highest observed mass for a massive MS star."}]'::jsonb,
  'D', 'Why D is correct: The example must show a small loss of mass. Two massive MS stars at the highest mass, 40 M each, add up to 80 M. A resulting star of 75 M has lost 5 M, a small part of the total.

Why the others are wrong
A: The lowest masses are 0.5 M and 0.5 M, which add up to 1 M. A 2 M star would have gained mass.
B: The highest masses are 1.5 M and 8 M, which add up to exactly 9.5 M, so no mass was lost.
C: The lowest masses are 8 M and 8 M, which add up to 16 M. A 20 M star would have gained mass.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q130.png');

-- Q131 · Dean and Gordon in New York
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q131', 'information_and_ideas',
  '"May Day" is a 1920 short story by F. Scott Fitzgerald. In the story, Fitzgerald''s narrator establishes a contrast between Gordon and Dean, two young men who meet in New York City:',
  null,
  'Which quotation from "May Day" most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 64% of its users answer it correctly, in 28s on average; the middle half of correct answers take 16s to 56s.',
  '[
    {"label": "A", "body": "\"Fifth Avenue and Forty-fourth Street swarmed with the noon crowd. The wealthy, happy sun glittered in transient gold through the thick windows of the smart shops, lighting upon mesh bags and purses and strings of pearls in gray velvet cases.\""},
    {"label": "B", "body": "\"Through this medley Dean and Gordon wandered; the former interested, made alert by the display of humanity at its frothiest and gaudiest; the latter reminded of how often he had been one of the crowd, tired, casually fed, overworked, and dissipated.\""},
    {"label": "C", "body": "\"Gordon was to meet Jewel Hudson at eight o''clock—he had promised to have some money for her. Several times he glanced nervously at his wrist watch. At four, to his relief, Dean rose and announced that he was going over to Rivers Brothers to buy some collars and ties.\""},
    {"label": "D", "body": "\"Dean was in a jovial mood now, happy, expectant of the evening''s party, faintly hilarious. Over in Rivers'' he chose a dozen neckties, selecting each one after long consultations with the other man.\""}]'::jsonb,
  'B', 'Why B is correct: The claim is that the two men are different. Choice B compares how each one reacts to the same crowd: "the former" (Dean) is interested and alert, while "the latter" (Gordon) remembers being tired and overworked.

Why the others are wrong
A: This describes the street and the shops. It does not mention either man.
C: This shows that Gordon is nervous, but all it says about Dean is that he is going shopping. It does not contrast the two men.
D: This describes only Dean''s cheerful mood. Without Gordon there is no contrast.',
  'published', 'command_of_evidence');

-- Q132 · Shrimp depth ranges
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q132', 'information_and_ideas',
  'Shrimp species can inhabit relatively small ranges of depths (in the case of the Orange Shrimp) or relatively large ranges (in the case of the Blue Shrimp). These ranges may indeed overlap: it would be plausible to find Blue Shrimp, Deep-water Shrimp, and Orange Shrimp all inhabiting an ocean depth of ______',
  null,
  'Which choice most effectively uses information from the table to complete the statement?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 37s on average; the middle half of correct answers take 25s to 56s.',
  '[
    {"label": "A", "body": "0.08 km."},
    {"label": "B", "body": "0.30 km."},
    {"label": "C", "body": "0.50 km."},
    {"label": "D", "body": "3.00 km."}]'::jsonb,
  'B', 'Why B is correct: The depth must fall inside all three ranges. A depth of 0.30 km is within 0.08–3.00 (Blue Shrimp), 0.17–0.87 (Deep-water Shrimp) and 0.15–0.40 (Orange Shrimp).

Why the others are wrong
A: Only the Blue Shrimp is found at 0.08 km. The other two ranges start deeper.
C: This is too deep for the Orange Shrimp, whose range ends at 0.40 km.
D: Only the Blue Shrimp is found as deep as 3.00 km.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q132.png');

-- Q133 · Thirsis questions Amarillis
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q133', 'information_and_ideas',
  '"Thirsis and Amarillis" is a 1685 narrative poem by Aphra Behn. In the text, Thirsis questions Amarillis, a fellow shepherd, under the assumption that Amarillis has recently found a source of joy: ______',
  null,
  'Which quotation from "Thirsis and Amarillis" most effectively illustrates the claim?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 49s on average; the middle half of correct answers take 29s to 1:17.',
  '[
    {"label": "A", "body": "\"Why, Amarillis, dost thou walk alone, / And the gay pleasures of the Meadows shun?\""},
    {"label": "B", "body": "\"Why to the silent Groves dost thou retire, / When uncompell''d by the Sun''s scorching fire?\""},
    {"label": "C", "body": "\"What new-born pleasure can divert you so? / Pray let me hear, that I may wonder too.\""},
    {"label": "D", "body": "\"The Sun is hasting on to [the sea''s] Bed, / See his faint Beams have streak''d the Sky with Red. / Let''s home e''er night approach.\""}]'::jsonb,
  'C', 'Why C is correct: The claim has two parts: Thirsis asks a question, and he assumes that Amarillis has found a new joy. In choice C he asks what "new-born pleasure" is occupying her. "New-born" matches "recently found," and "pleasure" matches "joy."

Why the others are wrong
A: Thirsis asks a question here, but it is about Amarillis avoiding pleasures, not finding one.
B: This question asks why Amarillis has gone to the quiet groves. It does not mention joy.
D: This is a suggestion to go home before night. It is not a question and does not mention a source of joy.',
  'published', 'command_of_evidence');

-- Q134 · Polynesian settlement
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q134', 'information_and_ideas',
  'Spanning centuries, the transoceanic population movement known as the Great Polynesian Migration involved the dispersal of communities of western Pacific descent. Many of these individuals relocated in discrete stages or from different places of origin. Still, there were some phases of the Migration that can be plausibly understood as ventures by which a single people branched off to settle discrete locations—one of the most likely examples of such a migration tendency being constituted by ______',
  null,
  'Which choice uses relevant and accurate information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 47% of its users answer it correctly, in 1:32 on average; the middle half of correct answers take 48s to 2:25.',
  '[
    {"label": "A", "body": "the settlement of Hawaii and Easter Island by peoples of Marquesas descent, a movement that involved a stage of overlap between 1000 and 1100 CE."},
    {"label": "B", "body": "the arrival of people of Samoan and Tongan descent in the Marquesas Islands, followed by the arrival of the first voyagers of Marquesas descent on Easter Island around 1200 CE."},
    {"label": "C", "body": "Lapita Culture''s spread to a variety of locations by 800 BCE and the eventual movement of peoples from these locations to the Marquesas Islands."},
    {"label": "D", "body": "New Zealand''s settlement by people of East Polynesia, a development contemporaneous with multiple other stages of the Great Polynesian Migration."}]'::jsonb,
  'A', 'Why A is correct: The example must show one people branching off to separate places. The table lists the Marquesas as an origin for both Hawaii (900–1100 CE) and Easter Island (1000–1200 CE), and the two date ranges overlap from 1000 to 1100 CE.

Why the others are wrong
B: This describes one move followed by another, not one people branching out. It also puts the first arrival on Easter Island around 1200 CE, which is the end of the table''s range, not the start.
C: The first half describes one culture spreading out, but the second half describes people from several places moving to one destination. That is the opposite of branching off.
D: This names only one destination. The table also shows no other stage taking place during 1200–1300 CE.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q134.png');

-- Q135 · Helen Keller's optimism
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q135', 'information_and_ideas',
  '"Optimism" is a 1903 essay written by Helen Keller. In this essay, Keller argues against the idea that a hopeful view of the world is irrational and asserts, instead, that her optimism is grounded in reality:',
  null,
  'Which quotation from "Optimism" most effectively illustrates Keller''s claim?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 57s on average; the middle half of correct answers take 35s to 1:29.',
  '[
    {"label": "A", "body": "\"Could we choose our environment, and were desire in human undertakings synonymous with endowment, all men would, I suppose, be optimists. Certainly most of us regard happiness as the proper end of all earthly enterprise.\""},
    {"label": "B", "body": "\"My optimism is no mild and unreasoning satisfaction. A poet once said I must be happy because I did not see the bare, cold present, but lived in a beautiful dream. I do live in a beautiful dream; but that dream is the actual, the present.\""},
    {"label": "C", "body": "\"We have found that our great philosophers and our great men of action are optimists. So, too, our most potent men of letters have been optimists in their books and in their lives. No pessimist ever won an audience commensurately wide with his genius.\""},
    {"label": "D", "body": "\"Optimism is the faith that leads to achievement; nothing can be done without hope. When our forefathers laid the foundation of the American commonwealths, what nerved them to their task but a vision of a free community?\""}]'::jsonb,
  'B', 'Why B is correct: The claim has two parts, and choice B covers both. Keller says her optimism is not "unreasoning," and she says that the dream she lives in is "the actual, the present," which means reality.

Why the others are wrong
A: This says that people would be optimists if they could choose their circumstances. It does not say that Keller''s own optimism is based on reality.
C: This says that many great people have been optimists. It does not explain what Keller''s optimism rests on.
D: This says that optimism helps people achieve things. It calls optimism a "faith" and does not say that it is grounded in reality.',
  'published', 'command_of_evidence');

-- Q136 · South American GDP growth
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q136', 'information_and_ideas',
  'Decreases in the growth rate of the gross domestic product (GDP) of a country are often indicative of slowing economic activity, though GDP growth would need to reach a baseline of zero or lower in order to be indicative of no growth whatsoever or of an actual decrease in the size (as measured by production) of a country''s economy. By this logic, if data involving 2024 projections of GDP growth for four South American countries are correct, then ______',
  null,
  'Which choice effectively uses information from the graph to complete the statement?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 1:32 on average; the middle half of correct answers take 1:01 to 2:13.',
  '[
    {"label": "A", "body": "the size of Ecuador''s economy decreased between 2023 and 2024."},
    {"label": "B", "body": "Colombia''s economy is projected to grow at a higher rate in 2024 than it did in 2023."},
    {"label": "C", "body": "Ecuador''s economy grew faster in 2023 than Brazil''s grew in the same year."},
    {"label": "D", "body": "Chile''s economy was approximately twice as large as Colombia''s by the end of 2024."}]'::jsonb,
  'B', 'Why B is correct: The graph shows growth rates. Colombia''s rate rises from about 0.6% in 2023 to a projected 1.0% in 2024, so its economy is projected to grow faster in 2024.

Why the others are wrong
A: Ecuador''s growth rate falls sharply, but the 2024 projection is still above zero. By the passage''s logic, its economy would still grow, only more slowly.
C: The graph shows the opposite. In 2023 Brazil grew by 3.0% and Ecuador by about 2.4%.
D: Chile''s projected growth rate is twice Colombia''s, but the graph shows how fast the economies grow, not how large they are.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q136.png');

-- Q137 · Daisy Miller's demeanor
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q137', 'information_and_ideas',
  'Daisy Miller is a short novel by Henry James. In James''s 1878 text, two American travelers, Frederick Winterbourne and Daisy Miller herself, spend time in Rome. As described by James''s narrator, Daisy is notable for her vibrant and confident demeanor:',
  null,
  'Which quotation from Daisy Miller most effectively illustrates the claim?',
  'hard', 'OnePrep rates this hard: 57% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 44s to 1:40.',
  '[
    {"label": "A", "body": "\"Daisy Miller was extremely animated, she was in charming spirits; but she was apparently not at all excited; she was not fluttered; she avoided neither his eyes nor those of anyone else; she blushed neither when she looked at him nor when she felt that people were looking at her.\""},
    {"label": "B", "body": "\"Miss Miller''s observations were not remarkable for logical consistency; for anything she wanted to say she was sure to find a pretext. She found a great many pretexts in the rugged embrasures of Chillon for asking Winterbourne sudden questions about himself.\""},
    {"label": "C", "body": "\"Daisy evidently had a natural talent for performing introductions; she mentioned the name of each of her companions to the other. She strolled alone with one of them on each side of her.\""},
    {"label": "D", "body": "\"Winterbourne wondered how [Daisy] felt about all the cold shoulders that were turned toward her, and sometimes it annoyed him to suspect that she did not feel at all. He said to himself that she was too light and childish, too uncultivated and unreasoning, too provincial, to have reflected upon her ostracism, or even to have perceived it.\""}]'::jsonb,
  'A', 'Why A is correct: The claim has two parts. In choice A, "extremely animated" and "in charming spirits" show that Daisy is vibrant. She also meets people''s eyes and does not blush when they look at her, which shows that she is confident.

Why the others are wrong
B: This says that Daisy''s remarks are not very logical and that she asks sudden questions. It does not describe her as lively and self-assured.
C: This shows that Daisy is good at introductions, which is one social skill. It says nothing about how lively she is.
D: This gives Winterbourne''s thoughts about why Daisy does not react to being shunned. He sees her as childish, not as vibrant and confident.',
  'published', 'command_of_evidence');

-- Q138 · Napoleon's return
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q138', 'information_and_ideas',
  'The Bronze Eagle is a 1915 novel by Emmuska Orczy. In the novel, Napoleon, the former Emperor of France, returns to his home country in a manner that inspires confidence in the French public:',
  null,
  'Which quotation from The Bronze Eagle most effectively illustrates the claim?',
  'easy', 'OnePrep rates this easy: 40% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 41s to 1:38.',
  '[
    {"label": "A", "body": "\"The men laugh and shrug their shoulders: that tale has been told so often in these parts during the past year: the good folk have ceased to believe in it. It has almost become a legend now, that story that the Emperor was coming back.\""},
    {"label": "B", "body": "\"A crowd had gathered on the headland now—a crowd made up of bare-footed fisher-folk, men, women, children, and of the labourers from the neighbouring fields and vineyards: they have all come to greet the Emperor.\""},
    {"label": "C", "body": "\"Foreign armies joined in coalition against France and forced the people''s Emperor to leave his country which he loved so well, had sent him to humiliation and to exile. But he had come back, as all his people had always said that he would!\""},
    {"label": "D", "body": "\"[Napoleon] wears a black bicorne hat, and his grey redingote: he is pacing up and down the deck of the schooner, his hands held behind his back in the manner so familiar to the people of France. And on his hat is pinned the tricolour of France. Everyone on shore who is on the look-out for the schooner now can see the tricolour quite plainly.\""}]'::jsonb,
  'C', 'Why C is correct: The claim links Napoleon''s return to the public''s confidence in him. Choice C has both: "he had come back," and his people "had always said that he would." His return proves that their faith in him was right.

Why the others are wrong
A: This shows doubt. The people have stopped believing that he will come back.
B: This is a tempting choice because a crowd comes to greet him. It shows that people are interested, but it does not say that they trust him or feel confident.
D: This describes how Napoleon looks and what people can see from the shore. It does not say how they feel about his return.',
  'published', 'command_of_evidence');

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
    'ENG-PRACTICE-COE-Q1',
    'ENG-PRACTICE-COE-Q2',
    'ENG-PRACTICE-COE-Q3',
    'ENG-PRACTICE-COE-Q4',
    'ENG-PRACTICE-COE-Q5',
    'ENG-PRACTICE-COE-Q6',
    'ENG-PRACTICE-COE-Q7',
    'ENG-PRACTICE-COE-Q8',
    'ENG-PRACTICE-COE-Q9',
    'ENG-PRACTICE-COE-Q10',
    'ENG-PRACTICE-COE-Q12',
    'ENG-PRACTICE-COE-Q13',
    'ENG-PRACTICE-COE-Q14',
    'ENG-PRACTICE-COE-Q15',
    'ENG-PRACTICE-COE-Q16',
    'ENG-PRACTICE-COE-Q17',
    'ENG-PRACTICE-COE-Q18',
    'ENG-PRACTICE-COE-Q19',
    'ENG-PRACTICE-COE-Q20',
    'ENG-PRACTICE-COE-Q22',
    'ENG-PRACTICE-COE-Q23',
    'ENG-PRACTICE-COE-Q24',
    'ENG-PRACTICE-COE-Q25',
    'ENG-PRACTICE-COE-Q26',
    'ENG-PRACTICE-COE-Q27',
    'ENG-PRACTICE-COE-Q28',
    'ENG-PRACTICE-COE-Q29',
    'ENG-PRACTICE-COE-Q30',
    'ENG-PRACTICE-COE-Q32',
    'ENG-PRACTICE-COE-Q33',
    'ENG-PRACTICE-COE-Q34',
    'ENG-PRACTICE-COE-Q35',
    'ENG-PRACTICE-COE-Q36',
    'ENG-PRACTICE-COE-Q37',
    'ENG-PRACTICE-COE-Q38',
    'ENG-PRACTICE-COE-Q39',
    'ENG-PRACTICE-COE-Q40',
    'ENG-PRACTICE-COE-Q42',
    'ENG-PRACTICE-COE-Q43',
    'ENG-PRACTICE-COE-Q44',
    'ENG-PRACTICE-COE-Q45',
    'ENG-PRACTICE-COE-Q46',
    'ENG-PRACTICE-COE-Q47',
    'ENG-PRACTICE-COE-Q48',
    'ENG-PRACTICE-COE-Q49',
    'ENG-PRACTICE-COE-Q50',
    'ENG-PRACTICE-COE-Q51',
    'ENG-PRACTICE-COE-Q53',
    'ENG-PRACTICE-COE-Q54',
    'ENG-PRACTICE-COE-Q55',
    'ENG-PRACTICE-COE-Q56',
    'ENG-PRACTICE-COE-Q57',
    'ENG-PRACTICE-COE-Q58',
    'ENG-PRACTICE-COE-Q59',
    'ENG-PRACTICE-COE-Q60',
    'ENG-PRACTICE-COE-Q61',
    'ENG-PRACTICE-COE-Q62',
    'ENG-PRACTICE-COE-Q63',
    'ENG-PRACTICE-COE-Q64',
    'ENG-PRACTICE-COE-Q65',
    'ENG-PRACTICE-COE-Q66',
    'ENG-PRACTICE-COE-Q67',
    'ENG-PRACTICE-COE-Q68',
    'ENG-PRACTICE-COE-Q69',
    'ENG-PRACTICE-COE-Q70',
    'ENG-PRACTICE-COE-Q71',
    'ENG-PRACTICE-COE-Q72',
    'ENG-PRACTICE-COE-Q73',
    'ENG-PRACTICE-COE-Q74',
    'ENG-PRACTICE-COE-Q75',
    'ENG-PRACTICE-COE-Q76',
    'ENG-PRACTICE-COE-Q77',
    'ENG-PRACTICE-COE-Q78',
    'ENG-PRACTICE-COE-Q79',
    'ENG-PRACTICE-COE-Q80',
    'ENG-PRACTICE-COE-Q81',
    'ENG-PRACTICE-COE-Q82',
    'ENG-PRACTICE-COE-Q83',
    'ENG-PRACTICE-COE-Q84',
    'ENG-PRACTICE-COE-Q85',
    'ENG-PRACTICE-COE-Q86',
    'ENG-PRACTICE-COE-Q87',
    'ENG-PRACTICE-COE-Q88',
    'ENG-PRACTICE-COE-Q89',
    'ENG-PRACTICE-COE-Q90',
    'ENG-PRACTICE-COE-Q91',
    'ENG-PRACTICE-COE-Q92',
    'ENG-PRACTICE-COE-Q93',
    'ENG-PRACTICE-COE-Q94',
    'ENG-PRACTICE-COE-Q95',
    'ENG-PRACTICE-COE-Q96',
    'ENG-PRACTICE-COE-Q97',
    'ENG-PRACTICE-COE-Q98',
    'ENG-PRACTICE-COE-Q99',
    'ENG-PRACTICE-COE-Q100',
    'ENG-PRACTICE-COE-Q101',
    'ENG-PRACTICE-COE-Q102',
    'ENG-PRACTICE-COE-Q103',
    'ENG-PRACTICE-COE-Q104',
    'ENG-PRACTICE-COE-Q105',
    'ENG-PRACTICE-COE-Q106',
    'ENG-PRACTICE-COE-Q107',
    'ENG-PRACTICE-COE-Q108',
    'ENG-PRACTICE-COE-Q109',
    'ENG-PRACTICE-COE-Q110',
    'ENG-PRACTICE-COE-Q111',
    'ENG-PRACTICE-COE-Q112',
    'ENG-PRACTICE-COE-Q113',
    'ENG-PRACTICE-COE-Q114',
    'ENG-PRACTICE-COE-Q115',
    'ENG-PRACTICE-COE-Q116',
    'ENG-PRACTICE-COE-Q117',
    'ENG-PRACTICE-COE-Q118',
    'ENG-PRACTICE-COE-Q119',
    'ENG-PRACTICE-COE-Q120',
    'ENG-PRACTICE-COE-Q121',
    'ENG-PRACTICE-COE-Q122',
    'ENG-PRACTICE-COE-Q123',
    'ENG-PRACTICE-COE-Q124',
    'ENG-PRACTICE-COE-Q125',
    'ENG-PRACTICE-COE-Q126',
    'ENG-PRACTICE-COE-Q127',
    'ENG-PRACTICE-COE-Q128',
    'ENG-PRACTICE-COE-Q129',
    'ENG-PRACTICE-COE-Q130',
    'ENG-PRACTICE-COE-Q131',
    'ENG-PRACTICE-COE-Q132',
    'ENG-PRACTICE-COE-Q133',
    'ENG-PRACTICE-COE-Q134',
    'ENG-PRACTICE-COE-Q135',
    'ENG-PRACTICE-COE-Q136',
    'ENG-PRACTICE-COE-Q137',
    'ENG-PRACTICE-COE-Q138'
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

-- All 133 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-COE-Q1',
    'ENG-PRACTICE-COE-Q2',
    'ENG-PRACTICE-COE-Q3',
    'ENG-PRACTICE-COE-Q4',
    'ENG-PRACTICE-COE-Q5',
    'ENG-PRACTICE-COE-Q6',
    'ENG-PRACTICE-COE-Q7',
    'ENG-PRACTICE-COE-Q8',
    'ENG-PRACTICE-COE-Q9',
    'ENG-PRACTICE-COE-Q10',
    'ENG-PRACTICE-COE-Q12',
    'ENG-PRACTICE-COE-Q13',
    'ENG-PRACTICE-COE-Q14',
    'ENG-PRACTICE-COE-Q15',
    'ENG-PRACTICE-COE-Q16',
    'ENG-PRACTICE-COE-Q17',
    'ENG-PRACTICE-COE-Q18',
    'ENG-PRACTICE-COE-Q19',
    'ENG-PRACTICE-COE-Q20',
    'ENG-PRACTICE-COE-Q22',
    'ENG-PRACTICE-COE-Q23',
    'ENG-PRACTICE-COE-Q24',
    'ENG-PRACTICE-COE-Q25',
    'ENG-PRACTICE-COE-Q26',
    'ENG-PRACTICE-COE-Q27',
    'ENG-PRACTICE-COE-Q28',
    'ENG-PRACTICE-COE-Q29',
    'ENG-PRACTICE-COE-Q30',
    'ENG-PRACTICE-COE-Q32',
    'ENG-PRACTICE-COE-Q33',
    'ENG-PRACTICE-COE-Q34',
    'ENG-PRACTICE-COE-Q35',
    'ENG-PRACTICE-COE-Q36',
    'ENG-PRACTICE-COE-Q37',
    'ENG-PRACTICE-COE-Q38',
    'ENG-PRACTICE-COE-Q39',
    'ENG-PRACTICE-COE-Q40',
    'ENG-PRACTICE-COE-Q42',
    'ENG-PRACTICE-COE-Q43',
    'ENG-PRACTICE-COE-Q44',
    'ENG-PRACTICE-COE-Q45',
    'ENG-PRACTICE-COE-Q46',
    'ENG-PRACTICE-COE-Q47',
    'ENG-PRACTICE-COE-Q48',
    'ENG-PRACTICE-COE-Q49',
    'ENG-PRACTICE-COE-Q50',
    'ENG-PRACTICE-COE-Q51',
    'ENG-PRACTICE-COE-Q53',
    'ENG-PRACTICE-COE-Q54',
    'ENG-PRACTICE-COE-Q55',
    'ENG-PRACTICE-COE-Q56',
    'ENG-PRACTICE-COE-Q57',
    'ENG-PRACTICE-COE-Q58',
    'ENG-PRACTICE-COE-Q59',
    'ENG-PRACTICE-COE-Q60',
    'ENG-PRACTICE-COE-Q61',
    'ENG-PRACTICE-COE-Q62',
    'ENG-PRACTICE-COE-Q63',
    'ENG-PRACTICE-COE-Q64',
    'ENG-PRACTICE-COE-Q65',
    'ENG-PRACTICE-COE-Q66',
    'ENG-PRACTICE-COE-Q67',
    'ENG-PRACTICE-COE-Q68',
    'ENG-PRACTICE-COE-Q69',
    'ENG-PRACTICE-COE-Q70',
    'ENG-PRACTICE-COE-Q71',
    'ENG-PRACTICE-COE-Q72',
    'ENG-PRACTICE-COE-Q73',
    'ENG-PRACTICE-COE-Q74',
    'ENG-PRACTICE-COE-Q75',
    'ENG-PRACTICE-COE-Q76',
    'ENG-PRACTICE-COE-Q77',
    'ENG-PRACTICE-COE-Q78',
    'ENG-PRACTICE-COE-Q79',
    'ENG-PRACTICE-COE-Q80',
    'ENG-PRACTICE-COE-Q81',
    'ENG-PRACTICE-COE-Q82',
    'ENG-PRACTICE-COE-Q83',
    'ENG-PRACTICE-COE-Q84',
    'ENG-PRACTICE-COE-Q85',
    'ENG-PRACTICE-COE-Q86',
    'ENG-PRACTICE-COE-Q87',
    'ENG-PRACTICE-COE-Q88',
    'ENG-PRACTICE-COE-Q89',
    'ENG-PRACTICE-COE-Q90',
    'ENG-PRACTICE-COE-Q91',
    'ENG-PRACTICE-COE-Q92',
    'ENG-PRACTICE-COE-Q93',
    'ENG-PRACTICE-COE-Q94',
    'ENG-PRACTICE-COE-Q95',
    'ENG-PRACTICE-COE-Q96',
    'ENG-PRACTICE-COE-Q97',
    'ENG-PRACTICE-COE-Q98',
    'ENG-PRACTICE-COE-Q99',
    'ENG-PRACTICE-COE-Q100',
    'ENG-PRACTICE-COE-Q101',
    'ENG-PRACTICE-COE-Q102',
    'ENG-PRACTICE-COE-Q103',
    'ENG-PRACTICE-COE-Q104',
    'ENG-PRACTICE-COE-Q105',
    'ENG-PRACTICE-COE-Q106',
    'ENG-PRACTICE-COE-Q107',
    'ENG-PRACTICE-COE-Q108',
    'ENG-PRACTICE-COE-Q109',
    'ENG-PRACTICE-COE-Q110',
    'ENG-PRACTICE-COE-Q111',
    'ENG-PRACTICE-COE-Q112',
    'ENG-PRACTICE-COE-Q113',
    'ENG-PRACTICE-COE-Q114',
    'ENG-PRACTICE-COE-Q115',
    'ENG-PRACTICE-COE-Q116',
    'ENG-PRACTICE-COE-Q117',
    'ENG-PRACTICE-COE-Q118',
    'ENG-PRACTICE-COE-Q119',
    'ENG-PRACTICE-COE-Q120',
    'ENG-PRACTICE-COE-Q121',
    'ENG-PRACTICE-COE-Q122',
    'ENG-PRACTICE-COE-Q123',
    'ENG-PRACTICE-COE-Q124',
    'ENG-PRACTICE-COE-Q125',
    'ENG-PRACTICE-COE-Q126',
    'ENG-PRACTICE-COE-Q127',
    'ENG-PRACTICE-COE-Q128',
    'ENG-PRACTICE-COE-Q129',
    'ENG-PRACTICE-COE-Q130',
    'ENG-PRACTICE-COE-Q131',
    'ENG-PRACTICE-COE-Q132',
    'ENG-PRACTICE-COE-Q133',
    'ENG-PRACTICE-COE-Q134',
    'ENG-PRACTICE-COE-Q135',
    'ENG-PRACTICE-COE-Q136',
    'ENG-PRACTICE-COE-Q137',
    'ENG-PRACTICE-COE-Q138'
     ])
     and q.skill = 'command_of_evidence'
     and q.status = 'published';
  if n <> 133 then
    raise exception 'Command of Evidence practice questions: % of 133 in the English pool', n;
  end if;
end $check$;
