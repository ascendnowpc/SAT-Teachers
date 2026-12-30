-- ============================================================================
--  0126 — 136 Transitions questions for the practice pool
--
--  The OnePrep Transitions set, into the English practice pool —
--  55 easy, 52 medium, 29 hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → Expression of Ideas → Transitions,
--  138 questions, sent in December 2026 and numbered as OnePrep numbers
--  them.
--
--  WHAT IS LEFT OUT.
--    * Q11 and Q21 were not sent; they are probably locked.
--
--  WHAT GOES WHERE (as in 0121).
--    * passage      the text.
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
--  unchanged. Either the change or the reason for it:
--    * Q2    "Caitlin Morgan", not "Caitlyn Morgan"; "behaviors", not
--            "behaviours";
--    * Q4    "food sources of 17 penguin species", not "food sources of 19
--            penguin species";
--    * Q8    "active in the 1800s", not "active in the 1700s";
--    * Q10   comma, as in the other choices;
--    * Q17   "per-word basis", not "per word basis";
--    * Q18   comma, as in the other choices;
--    * Q19   the trip took about a week then; 83 hours was a one-off
--            express of 1876;
--    * Q20   the coach did it; Mara was 18; "Owen's ploy", not "Mara's
--            ploy";
--    * Q22   "coming-of-age novel", not "coming of age novel"; "a
--            traditional slow-paced dance", not "a traditional fast-paced dance";
--    * Q23   "patterns. ______", not "patterns.______";
--    * Q27   the word is chāmpo, from the verb for pressing or kneading;
--            "Sake Dean Mahomed", not "Sake Deen Mahomed";
--    * Q30   "garner readers' attention", not "garner reader's attention";
--    * Q37   "travel at nearly the speed of light", not "travel at the
--            speed of light";
--    * Q39   "overlook a letter that", not "overlook a dialogue that";
--            "script—one in which Hamlet recounts", not "script—when Hamlet
--            recounts";
--    * Q40   they rise; the sentence said the opposite;
--    * Q42   "(from Sumer)", not "(from Sumeria)";
--    * Q43   "using a bacterial protein to trace", not "using bacteria to
--            trace";
--    * Q44   Burke argued against shorter parliaments; "trustees for the
--            people" is his phrase;
--    * Q46   "samples from 144 participants", not "samples from 20
--            participants";
--    * Q47   they did not float;
--    * Q52   "in small tanks of water", not "in a single tank of water";
--    * Q56   "Kennedy Space Center", not "Kennedy Spaceport"; "near the
--            center", not "in the Spaceport vicinity";
--    * Q59   "parliament in 1959", not "parliament in 1958";
--    * Q60   "École des Beaux-Arts", not "Ecole des Beaux Arts"; "prints
--            and paintings", not "drawings and paintings";
--    * Q61   "a fantasy city called", not "a fantasy country called";
--    * Q65   the cups were plain; nobody was blindfolded;
--    * Q66   "extraction from natural gas wells", not "extraction from
--            helium wells";
--    * Q67   "Clayton", not "Clayon";
--    * Q70   "Lincolniana", not "Lincolnalia";
--    * Q71   "In 1935, Norman", not "In 1936, Norman";
--    * Q73   "John Dryden's heroic plays prove", not "John Dryden's major
--            poetry proves";
--    * Q77   "Just after the formative event", not "Before the formative
--            event";
--    * Q79   "4500-year-old", not "4500-year old";
--    * Q80   "Woodhull", not "Woodhall";
--    * Q86   "over five stages", not "over six stages";
--    * Q88   "with 36 Earth-like planets", not "with 42 Earth-like
--            planets";
--    * Q89   Anderson narrates the film; Rockmore is one of its artists;
--            "The Shining and A Clockwork Orange", not "The Shining and Clockwork
--            Orange";
--    * Q91   she reviewed the studies; others ran them;
--    * Q93   Weisz saved them; the 4,500 are by three photographers;
--    * Q96   "employs two main narrators", not "employs two narrators";
--    * Q99   it is a website, not a journal; "96-year-old", not "96 year-
--            old";
--    * Q108  missing word;
--    * Q113  "(about 1390-1914)", not "(1301-1665)";
--    * Q115  comma, as in the other choices;
--    * Q116  "meticulously detailed", not "meticulously-detailed";
--    * Q119  "entered service in 1962", not "first took to the skies in
--            1962";
--    * Q122  the two scientists say that height alone is a poor guide;
--    * Q124  "no resistance", not "minimal resistance";
--    * Q125  "Glen Rose", not "Glenrose";
--    * Q127  "muddy confluence", not "muddy river basin";
--    * Q135  "Ohio State University", not "the University of Ohio";
--    * Q136  "Dances for a Variable Population", not "Dancers for a
--            Variable Population";
--    * Q137  the fiction prize began in 1918.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q1 · Earliest animals
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q1', 'expression_of_ideas',
  'You will find, if you go far back enough in the history of evolution, that some of the very earliest animals resembled sea-bound plants. Nonetheless, the seemingly rudimentary marine animals of 580 million years ago, notes University of Cambridge zoologist Emily Mitchell, "mixed up the water and enabled resources to spread more widely" in prehistoric seas. ______ new species began to develop as new concentrations of resources stimulated evolution.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 41s on average; the middle half of correct answers take 27s to 1:05.',
  '[
    {"label": "A", "body": "In consequence,"},
    {"label": "B", "body": "Conversely,"},
    {"label": "C", "body": "For instance,"},
    {"label": "D", "body": "Paradoxically,"}
  ]'::jsonb,
  'A', 'Why A is correct: The animals "mixed up the water and enabled resources to spread." New species then developed because of those resources, so the last sentence gives the result. "In consequence" signals a result.

Why the others are wrong
B: "Conversely" introduces an opposite point, but the new species follow from the spread of resources.
C: "For instance" introduces an example. New species are an effect of the mixing, not an example of it.
D: "Paradoxically" signals something that seems contradictory. It makes sense that more resources led to more species.',
  'published', 'transitions');

-- Q2 · Virtual orchards
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q2', 'expression_of_ideas',
  'University of Vermont researchers Carolyn Hricko and Caitlin Morgan conducted a video game simulation in which participants roleplayed as apple farmers. These researchers wanted to see whether self-interest or sharing behaviors were dominant. ______ Hricko and Morgan found that participants helped others at the expense of personal gain when managing their "virtual orchards."',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 31s on average; the middle half of correct answers take 21s to 49s.',
  '[
    {"label": "A", "body": "By contrast,"},
    {"label": "B", "body": "Ultimately,"},
    {"label": "C", "body": "In other words,"},
    {"label": "D", "body": "However,"}
  ]'::jsonb,
  'B', 'Why B is correct: The passage describes the study, then what the researchers wanted to know, then what they found. "Ultimately" introduces the final outcome.

Why the others are wrong
A: The finding answers the researchers'' question. It does not contrast with it.
C: The finding is new information, not a restatement of the question in other words.
D: "However" signals a contrast, and wanting to learn something does not contrast with learning it.',
  'published', 'transitions');

-- Q3 · Silencing cell phones
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q3', 'expression_of_ideas',
  'Companies that manufacture cell phones have adopted user interface (UI) and user experience (UX) features that make it harder to locate ways of quieting ringtones and other audible features. ______ turning certain cell phone models to "silent" has become more difficult.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 29s on average; the middle half of correct answers take 20s to 46s.',
  '[
    {"label": "A", "body": "Regardless,"},
    {"label": "B", "body": "Secondly,"},
    {"label": "C", "body": "However,"},
    {"label": "D", "body": "Consequently,"}
  ]'::jsonb,
  'D', 'Why D is correct: The companies made the quieting features harder to find, and as a result, silencing the phones is more difficult. "Consequently" shows cause and effect.

Why the others are wrong
A: "Regardless" would mean that the design changes made no difference, but they caused the difficulty.
B: "Secondly" adds another item to a list, and no list has been started.
C: "However" signals a contrast, but the two sentences agree.',
  'published', 'transitions');

-- Q4 · Penguin food sources
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q4', 'expression_of_ideas',
  'In mapping out the various food sources of 17 penguin species, Francisco Ramírez, Claudia Aparicio-Estalella, et al. sought to compile something more than a dataset relevant to their immediate project. ______ the team engaged in a review of 93 papers published over nearly four decades to garner information meant to guide future research.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 77% of its users answer it correctly, in 35s on average; the middle half of correct answers take 22s to 56s.',
  '[
    {"label": "A", "body": "Despite all this,"},
    {"label": "B", "body": "Meanwhile,"},
    {"label": "C", "body": "Frequently enough,"},
    {"label": "D", "body": "Accordingly,"}
  ]'::jsonb,
  'D', 'Why D is correct: The team wanted more than a dataset for its own project. The wide review meant "to guide future research" fits that aim, so "Accordingly" is right.

Why the others are wrong
A: "Despite all this" signals a contrast, but the review carries out the team''s goal.
B: "Meanwhile" suggests a separate event at the same time. The review is part of the same work.
C: "Frequently enough" would say that the review happened often, but the passage describes one review.',
  'published', 'transitions');

-- Q5 · Royal Canadian Mint
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q5', 'expression_of_ideas',
  'Responsible for producing all of Canada''s standard physical coinage, the Royal Canadian Mint also releases some unusual limited-edition currency. ______ coins incorporating birthstones and valued at five Canadian dollars each appeared in 2015. Also, a grouping commemorating phenomena such as UFO sightings has been ongoing since 2018.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 27s on average; the middle half of correct answers take 17s to 45s.',
  '[
    {"label": "A", "body": "For example,"},
    {"label": "B", "body": "Subsequently,"},
    {"label": "C", "body": "More broadly,"},
    {"label": "D", "body": "Conversely,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first sentence says that the Mint releases unusual limited-edition currency. The birthstone coins are one case of it, so "For example" fits.

Why the others are wrong
B: "Subsequently" means "later," but the coins illustrate the general claim rather than follow it in time.
C: "More broadly" moves to a wider point, and this sentence moves to a narrower one.
D: "Conversely" signals an opposite, but the coins support the claim.',
  'published', 'transitions');

-- Q6 · Kiarostami's Close-Up
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q6', 'expression_of_ideas',
  'Iranian filmmaker Abbas Kiarostami intentionally blurred the distinctions between reality and illusion in crafting his 1990 "docu-fiction" Close-Up. His chosen topic involves an interplay of truth and deception, dealing with the real-life case of a man who impersonated an Iranian celebrity. ______ Kiarostami favors film techniques—scripted recreations, but involving the real people connected to the case instead of paid actors—that are part truth, part artifice.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 46s on average; the middle half of correct answers take 30s to 1:10.',
  '[
    {"label": "A", "body": "Contrarily,"},
    {"label": "B", "body": "Moreover,"},
    {"label": "C", "body": "Meanwhile,"},
    {"label": "D", "body": "Granted,"}
  ]'::jsonb,
  'B', 'Why B is correct: The topic mixes truth and deception. The filming techniques do too, so the last sentence adds a second way in which the film blurs reality. "Moreover" adds a point of the same kind.

Why the others are wrong
A: "Contrarily" signals opposition, but the techniques match the topic.
C: "Meanwhile" signals another event at the same time, not a further supporting point.
D: "Granted" admits a point against the main claim, and this sentence supports the claim.',
  'published', 'transitions');

-- Q7 · The Moon and Sixpence
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q7', 'expression_of_ideas',
  'With his 1919 novel The Moon and Sixpence, author W. Somerset Maugham made his most extensive critique of the lofty expectations of the art world, depicting the travails of Charles Strickland, a fictional painter with real-life counterparts. ______ this was not Maugham''s first treatment of such material: his 1915 novel Of Human Bondage contains a few chapters satirizing Paris''s artistic milieu.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 86% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 46s.',
  '[
    {"label": "A", "body": "Then,"},
    {"label": "B", "body": "However,"},
    {"label": "C", "body": "Generally,"},
    {"label": "D", "body": "Previously,"}
  ]'::jsonb,
  'B', 'Why B is correct: The first sentence calls the 1919 novel Maugham''s most extensive critique of the art world. The second adds that it was not his first. "However" marks this limit on the first point.

Why the others are wrong
A: "Then" suggests what came next, but the 1915 novel came earlier.
C: "Generally" introduces a broad pattern, and the sentence gives one specific fact.
D: "Previously" does not fit with "this was not Maugham''s first treatment," which is about the 1919 novel itself.',
  'published', 'transitions');

-- Q8 · René Treviño's collages
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q8', 'expression_of_ideas',
  'René Treviño''s collage series Sunspots by Day, Asteroids by Night (2023) draws upon star charts devised by C.H.F. Peters, an astronomer active in the 1800s. ______ the collages also allude to significantly older sources—the astronomical diagrams of the Mayans and the Aztecs, whose civilizations came to an end in the 1500s.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 47% of its users answer it correctly, in 40s on average; the middle half of correct answers take 26s to 1:04.',
  '[
    {"label": "A", "body": "Consequently,"},
    {"label": "B", "body": "From then on,"},
    {"label": "C", "body": "However,"},
    {"label": "D", "body": "In other words,"}
  ]'::jsonb,
  'C', 'Why C is correct: The first source is star charts from the 1800s. The next sentence turns to "significantly older sources," so "However" marks the contrast in age.

Why the others are wrong
A: Using one astronomer''s charts does not cause the artist to use Maya and Aztec diagrams.
B: "From then on" moves forward in time, but the older sources go back in time.
D: The older sources are additional information, not a restatement of the first sentence.',
  'published', 'transitions');

-- Q9 · Human Flow
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q9', 'expression_of_ideas',
  'Documentary filmmaking assumes the form of social activism with a minimal artistic component for some directors. ______ artist Ai Weiwei set out to lend power and emphasis to a humanitarian message through his keen sense of form, space, and movement with his 2017 documentary Human Flow.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 41% of its users answer it correctly, in 50s on average; the middle half of correct answers take 32s to 1:19.',
  '[
    {"label": "A", "body": "By contrast, in a separate realm of expression,"},
    {"label": "B", "body": "In particular, by relying upon these methods,"},
    {"label": "C", "body": "However, taking a different approach,"},
    {"label": "D", "body": "Similarly, while revisiting these principles,"}
  ]'::jsonb,
  'C', 'Why C is correct: For some directors, documentaries are activism with little artistry. Ai Weiwei used his "keen sense of form, space, and movement," which is a different approach to the same kind of film.

Why the others are wrong
A: "In a separate realm of expression" is wrong because Human Flow is also a documentary.
B: "By relying upon these methods" is wrong because Ai does not use the minimally artistic methods just described.
D: "Similarly" is wrong because his artistic approach differs from the one just described.',
  'published', 'transitions');

-- Q10 · Owl eyes
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q10', 'expression_of_ideas',
  'The eye structure of owls involves an evolutionary trade-off. Each of an owl''s eyes takes a tubular or ovular shape that, structurally, enables superior vision in the dark. ______ this same structure prevents an eye from moving or pivoting within its socket, forcing an owl to turn its entire head to change the direction of its vision.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 36% of its users answer it correctly, in 34s on average; the middle half of correct answers take 22s to 52s.',
  '[
    {"label": "A", "body": "Still,"},
    {"label": "B", "body": "Subsequently,"},
    {"label": "C", "body": "In other words,"},
    {"label": "D", "body": "Likewise,"}
  ]'::jsonb,
  'A', 'Why A is correct: The passage announces a trade-off. The eye''s shape gives a benefit (seeing in the dark) but also a drawback (the eye cannot move). "Still" introduces the drawback.

Why the others are wrong
B: "Subsequently" means "later," but both effects exist at the same time.
C: The drawback is a new point, not another way of stating the benefit.
D: "Likewise" signals a similar point, but a drawback contrasts with a benefit.',
  'published', 'transitions');

-- Q12 · Giant penguin fossils
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q12', 'expression_of_ideas',
  'Over the past five years, recent fossil discoveries in New Zealand have given paleontologists new information about the prehistoric giant penguins—some estimated to weigh over 300 pounds—that frequented the island 60 million years ago. Not all of the recent finds have been so enormous, ______ In 2023, scientists unearthed the remains of a seafaring bird that, estimated to weigh a pound, is a more direct relative of today''s miniature penguins.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 34s on average; the middle half of correct answers take 21s to 55s.',
  '[
    {"label": "A", "body": "altogether."},
    {"label": "B", "body": "likewise."},
    {"label": "C", "body": "however."},
    {"label": "D", "body": "consequently."}
  ]'::jsonb,
  'C', 'Why C is correct: The passage moves from giant penguins to a find that was not "so enormous." "However" marks this contrast.

Why the others are wrong
A: "Altogether" means "completely" or "in total" and does not show the contrast with the giant penguins.
B: "Likewise" signals similarity, but the small bird differs from the giants.
D: The small finds are not a result of the giant ones.',
  'published', 'transitions');

-- Q13 · Uemura Shōen
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q13', 'expression_of_ideas',
  'During the Meiji Restoration—a period of both return to tradition and rapid societal change—Japanese painter Uemura Shōen composed scenes that accord a new prominence to realistic female figures while revisiting time-honored techniques in sourcing paints and pigments. ______ her works embody contrasts evident within the Restoration generally.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 38% of its users answer it correctly, in 47s on average; the middle half of correct answers take 30s to 1:14.',
  '[
    {"label": "A", "body": "That being said,"},
    {"label": "B", "body": "Even more importantly,"},
    {"label": "C", "body": "In addition,"},
    {"label": "D", "body": "Indeed,"}
  ]'::jsonb,
  'D', 'Why D is correct: The period combined tradition and change. Her paintings also combined new kinds of figures with old techniques. The last sentence confirms and strengthens this match, which is what "Indeed" does.

Why the others are wrong
A: "That being said" introduces a contrast, but her works fit the period.
B: "Even more importantly" introduces a separate, weightier point. This sentence sums up the point already made.
C: "In addition" introduces something new, but the contrasts in her work have already been described.',
  'published', 'transitions');

-- Q14 · Resilience economy
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q14', 'expression_of_ideas',
  'Under most modern economies, companies pursue growth and profit as their fundamental outcomes. The "resilience economy" model follows a different set of principles: ______ building up the capacity to withstand volatility and other market-based disruptions becomes more important than the capacity to simply accrue funds at a fast and steady rate.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 49s.',
  '[
    {"label": "A", "body": "here,"},
    {"label": "B", "body": "additionally,"},
    {"label": "C", "body": "however,"},
    {"label": "D", "body": "likewise,"}
  ]'::jsonb,
  'A', 'Why A is correct: The sentence after the colon explains what matters in the "resilience economy" model. "Here" means "in this model."

Why the others are wrong
B: "Additionally" adds another item, but this is the explanation of the principles just mentioned.
C: The contrast with most economies has already been made. What follows the colon explains the model and does not contrast with it.
D: "Likewise" signals similarity, but this model differs from the usual one.',
  'published', 'transitions');

-- Q15 · Sophie Taeuber-Arp
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q15', 'expression_of_ideas',
  'When Sophie Taeuber-Arp produced mannequin-like sculptures and knitwork images in the 1920s, some critics wondered whether items in these media should be classified as works of art or simply as handicraft items. These questions have mostly been resolved in favor of art, and commentary surrounding Taeuber-Arp has, ______ shifted to assessment of the aesthetic virtues of her specific wood and textile creations.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 46s on average; the middle half of correct answers take 30s to 1:10.',
  '[
    {"label": "A", "body": "in other words,"},
    {"label": "B", "body": "in consequence,"},
    {"label": "C", "body": "as earlier,"},
    {"label": "D", "body": "on the other hand,"}
  ]'::jsonb,
  'B', 'Why B is correct: Once the question of whether her work was art had mostly been settled, commentators could move on to judging its beauty. The shift is a result, so "in consequence" fits.

Why the others are wrong
A: Judging her work''s merits is a new stage, not a restatement of the earlier debate.
C: "As earlier" says that nothing changed, but the commentary "shifted."
D: "On the other hand" signals a contrast, but the shift follows from settling the question.',
  'published', 'transitions');

-- Q16 · Alkali metals
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q16', 'expression_of_ideas',
  'Alkali metals can undergo dramatic, "explosive" reactions upon contact with water. ______ precautions must be taken when handling these substances—which include cesium, lithium, and potassium—near water sources.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 16s on average; the middle half of correct answers take 11s to 27s.',
  '[
    {"label": "A", "body": "However,"},
    {"label": "B", "body": "Regardless,"},
    {"label": "C", "body": "Previously,"},
    {"label": "D", "body": "Thus,"}
  ]'::jsonb,
  'D', 'Why D is correct: The metals can react explosively with water, so care is needed near water. "Thus" introduces this conclusion.

Why the others are wrong
A: The need for care does not contrast with the danger. It follows from it.
B: "Regardless" would mean that care is needed whether or not the reactions happen, but the reactions are the reason.
C: "Previously" refers to an earlier time, and the passage describes what is always true.',
  'published', 'transitions');

-- Q17 · Dickens paid by the word
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q17', 'expression_of_ideas',
  'Were Victorian writers such as Charles Dickens really paid "by the word" for their novels? The reality is complicated. Some of the novelists of this era were indeed compensated on a per-word basis; Dickens himself, ______ was paid for entire portions or installments of novels, not strictly according to word count.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 66% of its users answer it correctly, in 29s on average; the middle half of correct answers take 19s to 45s.',
  '[
    {"label": "A", "body": "though,"},
    {"label": "B", "body": "unfortunately,"},
    {"label": "C", "body": "also,"},
    {"label": "D", "body": "in other words,"}
  ]'::jsonb,
  'A', 'Why A is correct: Some novelists were paid by the word. Dickens was paid by the installment, so "though" marks the contrast.

Why the others are wrong
B: Nothing suggests that being paid by the installment was bad luck.
C: "Also" would put Dickens in the group paid by the word, but he was paid differently.
D: The fact about Dickens is an exception, not a restatement.',
  'published', 'transitions');

-- Q18 · Homestead Strike
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q18', 'expression_of_ideas',
  'Workers in the US took more active stances in advocating for their rights throughout the 1870s, 1880s, and early 1890s. ______ some of this activity led to the Homestead Strike of 1892.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 19s on average; the middle half of correct answers take 13s to 30s.',
  '[
    {"label": "A", "body": "Regardless,"},
    {"label": "B", "body": "More broadly,"},
    {"label": "C", "body": "Eventually,"},
    {"label": "D", "body": "Repeatedly,"}
  ]'::jsonb,
  'C', 'Why C is correct: Workers became more active from the 1870s to the early 1890s, and in time this led to the strike of 1892. "Eventually" shows an outcome after a long period.

Why the others are wrong
A: "Regardless" says that the activity did not matter, but it "led to" the strike.
B: "More broadly" moves to a wider point, and the strike is one specific event.
D: "Repeatedly" is wrong because the Homestead Strike of 1892 happened once.',
  'published', 'transitions');

-- Q19 · Transcontinental Railroad
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q19', 'expression_of_ideas',
  'When it began operations in 1869, the Transcontinental Railroad could send a train across the contiguous United States—starting in New York and ending in San Francisco—in about a week, at least in theory. ______ mechanical failures and the need for frequent transfers could slow progress across the continent considerably: some travelers, particularly those who did not pay premium rates, could take almost two weeks to cross the country.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 47s.',
  '[
    {"label": "A", "body": "For instance,"},
    {"label": "B", "body": "As noted,"},
    {"label": "C", "body": "In actuality,"},
    {"label": "D", "body": "Likewise,"}
  ]'::jsonb,
  'C', 'Why C is correct: The first sentence describes the trip "at least in theory." The second describes what really happened, so "In actuality" fits.

Why the others are wrong
A: The delays are not an example of the quick trip. They are the opposite.
B: The delays have not been mentioned before, so they cannot be "noted."
D: "Likewise" signals similarity, but the slow trips contrast with the fast ones.',
  'published', 'transitions');

-- Q20 · The Sneakers Game
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q20', 'expression_of_ideas',
  'The turf at the New York Polo Grounds was frozen solid on December 9, 1934—the day of the NFL Championship pitting the NY Giants against the Chicago Bears. Cleats could not dig into the hardened turf, so Giants coach Steve Owen replaced his team''s cleats with rubber-soled sneakers more adapted to the field''s frozen surface. Owen''s ploy worked, helping the Giants recover from a losing score at halftime and, ______ win the Championship.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 27s on average; the middle half of correct answers take 18s to 41s.',
  '[
    {"label": "A", "body": "for example,"},
    {"label": "B", "body": "previously,"},
    {"label": "C", "body": "first,"},
    {"label": "D", "body": "ultimately,"}
  ]'::jsonb,
  'D', 'Why D is correct: The Giants recovered from a losing score and, in the end, won. "Ultimately" introduces the final result.

Why the others are wrong
A: Winning is not an example of recovering from a losing score. It is the outcome.
B: "Previously" means "earlier," but the win came after the recovery.
C: "First" introduces the start of a series, but the win came last.',
  'published', 'transitions');

-- Q22 · Elizabeth Acevedo
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q22', 'expression_of_ideas',
  'Dominican-American author Elizabeth Acevedo has famously fused narrative and poetic forms—the coming-of-age novel, prose poetry, and spoken word poetry among them. Other of her influences, though somewhat less evident to the casual reader, have been cited as guiding forces in her writing. ______ commentators note that the bolero, a traditional slow-paced dance prevalent in the Caribbean, exerts a subtle yet guiding force on some of Acevedo''s poetic rhythms.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 56% of its users answer it correctly, in 51s on average; the middle half of correct answers take 34s to 1:19.',
  '[
    {"label": "A", "body": "Nevertheless,"},
    {"label": "B", "body": "Indeed,"},
    {"label": "C", "body": "That said,"},
    {"label": "D", "body": "Alternately,"}
  ]'::jsonb,
  'B', 'Why B is correct: The passage says that less obvious influences have shaped Acevedo''s writing. The bolero sentence backs this up with a specific case, and "Indeed" introduces such support.

Why the others are wrong
A: "Nevertheless" signals a contrast, but the bolero supports the claim.
C: "That said" introduces a limit on the claim, and this sentence confirms it.
D: "Alternately" introduces a different option, but the bolero is one of the influences already mentioned.',
  'published', 'transitions');

-- Q23 · Brain cells in sleep
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q23', 'expression_of_ideas',
  'Brain cells in sleeping subjects exhibit seemingly contradictory patterns. ______ brain cells that respond to stimuli can be activated even while the same sleepers'' closely affiliated brain cells, such as those that signal conscious processing, remain dormant. Researchers from Tel Aviv University have noticed exactly this combination. When the researchers played a music recording near sleeping test subjects, brain cells signaling basic awareness were energized, but cells linked to assimilation and analysis were not.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 29s on average; the middle half of correct answers take 16s to 51s.',
  '[
    {"label": "A", "body": "In general,"},
    {"label": "B", "body": "For example,"},
    {"label": "C", "body": "Otherwise,"},
    {"label": "D", "body": "Similarly,"}
  ]'::jsonb,
  'B', 'Why B is correct: The first sentence mentions "seemingly contradictory patterns." The next describes one: some cells respond while related cells stay inactive. "For example" introduces it.

Why the others are wrong
A: "In general" introduces a broader statement, but this one is more specific.
C: "Otherwise" means "if not" or "in other ways," and neither fits.
D: "Similarly" compares two separate things, but this sentence illustrates the first one.',
  'published', 'transitions');

-- Q24 · Aretha Franklin's "Respect"
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q24', 'expression_of_ideas',
  'Some defining entries in pop music are in fact additional renditions, or "covers," of other songs. ______ Aretha Franklin''s iconic "Respect" (1967) is a cover of Otis Redding''s identically titled "Respect" (1965).',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 97% of its users answer it correctly, in 14s on average; the middle half of correct answers take 10s to 22s.',
  '[
    {"label": "A", "body": "Repeatedly,"},
    {"label": "B", "body": "For example,"},
    {"label": "C", "body": "To summarize,"},
    {"label": "D", "body": "Secondly,"}
  ]'::jsonb,
  'B', 'Why B is correct: The first sentence says that some famous pop songs are covers. "Respect" is one of them, so "For example" fits.

Why the others are wrong
A: "Repeatedly" would say that the song became a cover again and again.
C: One song does not summarize the general claim.
D: No first point in a list comes before it.',
  'published', 'transitions');

-- Q25 · Dying stars
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q25', 'expression_of_ideas',
  'Dying stars often expel ionized gas. ______ a single cosmic cloud, or nebula, could form if enough of this gas accumulates.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 16s on average; the middle half of correct answers take 11s to 27s.',
  '[
    {"label": "A", "body": "In summary,"},
    {"label": "B", "body": "Regardless,"},
    {"label": "C", "body": "Over time,"},
    {"label": "D", "body": "By contrast,"}
  ]'::jsonb,
  'C', 'Why C is correct: The stars release gas, and a cloud forms once "enough of this gas accumulates." Accumulating takes time, so "Over time" fits.

Why the others are wrong
A: The sentence adds a new step and does not sum up the first one.
B: "Regardless" would mean that the gas does not matter, but the cloud is made of it.
D: The cloud follows from the released gas and does not contrast with it.',
  'published', 'transitions');

-- Q26 · Plastic bags in recycling
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q26', 'expression_of_ideas',
  'What happens if you put a non-recyclable plastic bag in a bin for paper or cardboard recyclables? You may assume that the bag would simply be removed and discarded at a recycling processing center. ______ plastic bags can remain in a batch of paper all through processing, lowering the quality of the output.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 19s on average; the middle half of correct answers take 13s to 32s.',
  '[
    {"label": "A", "body": "Similarly,"},
    {"label": "B", "body": "As a result,"},
    {"label": "C", "body": "For example,"},
    {"label": "D", "body": "However,"}
  ]'::jsonb,
  'D', 'Why D is correct: Readers may assume that the bag is removed, but bags can stay in the paper "all through processing." "However" marks the contrast.

Why the others are wrong
A: The second statement contradicts the assumption, so it is not similar.
B: Bags staying in the paper is not a result of assuming that they are removed.
C: Bags that remain are not an example of bags being removed.',
  'published', 'transitions');

-- Q27 · Shampoo
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q27', 'expression_of_ideas',
  'In several respects, shampoo is traceable to practices originating in India. By its very name, "shampoo" recalls the Hindi word chāmpo, which refers to India''s massage practices. ______ the entrepreneur widely credited with introducing shampoo to Europe, Sake Dean Mahomed, was a man of Indian descent.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 46s.',
  '[
    {"label": "A", "body": "Thus,"},
    {"label": "B", "body": "In other words,"},
    {"label": "C", "body": "For instance,"},
    {"label": "D", "body": "Moreover,"}
  ]'::jsonb,
  'D', 'Why D is correct: The passage promises "several respects" in which shampoo goes back to India. The word is one, and Mahomed''s origin is another. "Moreover" adds the second.

Why the others are wrong
A: Mahomed''s origin does not result from the history of the word.
B: His origin is a new fact, not a restatement of the word''s history.
C: "For instance" would make him an example of the word''s origin, but he is a separate link to India.',
  'published', 'transitions');

-- Q28 · Mitochondrial proteins
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q28', 'expression_of_ideas',
  'Protein-based treatments at the cellular level guide the development of measures to mitigate problems such as heart disease. ______ John Elrod and Joanne Garbincius have studied the mitochondrial proteins NCLX and TMEM65 not simply for the sake of intellectual interest but because understanding these proteins could help to prevent heart failure.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 34s on average; the middle half of correct answers take 22s to 52s.',
  '[
    {"label": "A", "body": "More broadly speaking,"},
    {"label": "B", "body": "By this logic,"},
    {"label": "C", "body": "On the other hand,"},
    {"label": "D", "body": "Rather,"}
  ]'::jsonb,
  'B', 'Why B is correct: Cellular work on proteins guides efforts against heart disease. Elrod and Garbincius study two proteins for that same reason, so "By this logic" fits.

Why the others are wrong
A: "More broadly speaking" leads to a wider point, but the sentence moves to two specific researchers.
C: Their work agrees with the first sentence and does not contrast with it.
D: "Rather" replaces one idea with another, but the second sentence supports the first.',
  'published', 'transitions');

-- Q29 · Sunk cost fallacy
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q29', 'expression_of_ideas',
  'Sometimes, an investment will not yield a positive result under any circumstances. ______ a wise investor would abandon an investment of this sort. However, this logical course of action does not always occur: investors can be unwilling to leave behind even losing positions that they have taken, a tendency known as the "sunk cost fallacy."',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 34s.',
  '[
    {"label": "A", "body": "To sum up,"},
    {"label": "B", "body": "By contrast,"},
    {"label": "C", "body": "Previously,"},
    {"label": "D", "body": "Thus,"}
  ]'::jsonb,
  'D', 'Why D is correct: If an investment can never pay off, the sensible step is to give it up. "Thus" introduces this conclusion.

Why the others are wrong
A: The sentence draws a conclusion from one point and does not summarize several.
B: Giving up a hopeless investment follows from the first sentence and does not contrast with it.
C: "Previously" refers to an earlier time, but the passage is about investing in general.',
  'published', 'transitions');

-- Q30 · Essay hooks
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q30', 'expression_of_ideas',
  'Many different terms have been applied to the content that begins an essay and is meant to garner readers'' attention. ______ an opener of this sort is called "a hook." In other cases, "a web" has been the preferred description for the same sort of opening.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 85% of its users answer it correctly, in 24s on average; the middle half of correct answers take 16s to 39s.',
  '[
    {"label": "A", "body": "In contrast,"},
    {"label": "B", "body": "Secondly,"},
    {"label": "C", "body": "However,"},
    {"label": "D", "body": "Sometimes,"}
  ]'::jsonb,
  'D', 'Why D is correct: The passage says that such openings have many names. "Sometimes" one is a "hook," and "In other cases" it is a "web." The two phrases work as a pair.

Why the others are wrong
A: "A hook" is one of the many names, so it does not contrast with the first sentence.
B: No first item comes before it.
C: Naming one of the terms supports the first sentence, so "However" does not fit.',
  'published', 'transitions');

-- Q31 · Soft-bodied animals
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q31', 'expression_of_ideas',
  'As biologist Daniel Rokhsar of the University of California explains, the earliest animals on earth were "soft-bodied" and "didn''t leave a direct fossil record." ______ biologists studying the first stages of animal evolution give little or no attention to fossils, instead prioritizing genetic analysis that could link today''s soft-bodied organisms—such as jellyfish—to their ancestors.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 32s on average; the middle half of correct answers take 21s to 52s.',
  '[
    {"label": "A", "body": "Accordingly,"},
    {"label": "B", "body": "In contrast,"},
    {"label": "C", "body": "However,"},
    {"label": "D", "body": "Surprisingly,"}
  ]'::jsonb,
  'A', 'Why A is correct: The earliest animals left no direct fossils, so biologists turn to genetics instead. "Accordingly" shows that the choice follows from the fact.

Why the others are wrong
B: Ignoring fossils is a response to their absence, not a contrast with it.
C: "However" also signals a contrast, but the second sentence follows from the first.
D: It is not surprising to pay little attention to fossils that do not exist.',
  'published', 'transitions');

-- Q32 · Multimodal anthropologists
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q32', 'expression_of_ideas',
  'Multimodal anthropologists rely on different forms of media to investigate social groups. ______ to document a particular community, an anthropologist of this sort may use film, photography, and written questionnaires—all in the same project.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 21s on average; the middle half of correct answers take 14s to 35s.',
  '[
    {"label": "A", "body": "For example,"},
    {"label": "B", "body": "In rare cases,"},
    {"label": "C", "body": "Regardless,"},
    {"label": "D", "body": "Afterwards,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first sentence says that these anthropologists use different media. The second shows how one might do so, so "For example" fits.

Why the others are wrong
B: Using several media is what defines this field, so it is not a rare case.
C: "Regardless" says that the first point does not matter, but the second sentence illustrates it.
D: "Afterwards" refers to a later event, and no sequence is described.',
  'published', 'transitions');

-- Q33 · Xavi Bou
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q33', 'expression_of_ideas',
  'Xavi Bou could capture individual images of rare, colorful birds. ______ this innovative photographer charts the flight paths of flocks of common birds—shapes that are mesmerizing and nearly abstract, in Bou''s renderings.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 30% of its users answer it correctly, in 36s on average; the middle half of correct answers take 23s to 57s.',
  '[
    {"label": "A", "body": "Similarly,"},
    {"label": "B", "body": "As a result,"},
    {"label": "C", "body": "Instead,"},
    {"label": "D", "body": "That is,"}
  ]'::jsonb,
  'C', 'Why C is correct: "Could capture" names something that Bou might do but does not. The next sentence tells what he does in its place, so "Instead" fits.

Why the others are wrong
A: Charting the paths of flocks of common birds is different from picturing single rare birds, not similar.
B: His real work is not a result of the photographs that he does not take.
D: "That is" restates an idea, but the second sentence describes a different activity.',
  'published', 'transitions');

-- Q34 · Seamounts
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q34', 'expression_of_ideas',
  'Located entirely underwater and rising from the seafloor to the heights of actual mountains, seamounts normally harbor abundant ocean life, which can proliferate as ocean currents force nutrients upward. ______ international bodies such as the UN have cited the threats that seamount biomes now face—classifying seamounts as vulnerable marine ecosystems.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 42% of its users answer it correctly, in 49s on average; the middle half of correct answers take 31s to 1:17.',
  '[
    {"label": "A", "body": "In particular,"},
    {"label": "B", "body": "Again and again,"},
    {"label": "C", "body": "Still,"},
    {"label": "D", "body": "Additionally,"}
  ]'::jsonb,
  'C', 'Why C is correct: Seamounts are full of life, yet they face threats and are classed as vulnerable. "Still" marks this contrast.

Why the others are wrong
A: "In particular" introduces a detail of the first point, but threats are not a detail of abundant life.
B: "Again and again" would stress how often the UN has spoken. The passage needs a link between the two ideas and gives no sign of repetition.
D: "Additionally" adds a point of the same kind, but the second sentence turns from thriving life to danger.',
  'published', 'transitions');

-- Q35 · African trickster gods
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q35', 'expression_of_ideas',
  'The trickster gods of ancient African mythologies perform a variety of secondary roles. Anansi, a trickster deity traceable to Ghanaian culture, also functions as a clever and mostly benign storyteller. ______ Ekwensu, a Nigerian trickster god, serves as a god of war and, naturally, is seen as a destructive force.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 31s on average; the middle half of correct answers take 21s to 49s.',
  '[
    {"label": "A", "body": "By contrast,"},
    {"label": "B", "body": "For instance,"},
    {"label": "C", "body": "Therefore,"},
    {"label": "D", "body": "For this reason,"}
  ]'::jsonb,
  'A', 'Why A is correct: Anansi is "mostly benign," while Ekwensu is "a destructive force." "By contrast" marks the difference.

Why the others are wrong
B: Ekwensu is not an example of a benign storyteller.
C: Ekwensu''s role does not follow from Anansi''s.
D: "For this reason" also signals a result, but one god''s role does not cause the other''s.',
  'published', 'transitions');

-- Q36 · Red and blue oceans
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q36', 'expression_of_ideas',
  'Companies seeking to profit within a market that features some highly competitive areas and some virtually unexplored opportunities can choose between two frameworks. Under a "red ocean paradigm," a company thrives by outperforming many other firms, while a "blue ocean paradigm," ______ entails exploiting experimental possibilities where competition is minimal.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 33s on average; the middle half of correct answers take 22s to 52s.',
  '[
    {"label": "A", "body": "conversely,"},
    {"label": "B", "body": "in addition,"},
    {"label": "C", "body": "by the same logic,"},
    {"label": "D", "body": "to that end,"}
  ]'::jsonb,
  'A', 'Why A is correct: The "red ocean" approach means beating many rivals. The "blue ocean" approach means going where there are few. "Conversely" marks the opposites, along with "while."

Why the others are wrong
B: "In addition" adds a similar point, but these are two opposite choices.
C: "By the same logic" says that the two work alike, but they do not.
D: "To that end" means "for that purpose," but the second approach does not serve the first.',
  'published', 'transitions');

-- Q37 · Neutrinos
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q37', 'expression_of_ideas',
  'Subatomic particles known as neutrinos have recently captivated scientists. Experts in these particles, which travel at nearly the speed of light, recently determined that engaging in fully separate projects would not be the beneficial course. ______ two research teams, one in the US and one in Japan, recently united their efforts to understand neutrinos.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 73% of its users answer it correctly, in 33s on average; the middle half of correct answers take 21s to 52s.',
  '[
    {"label": "A", "body": "However,"},
    {"label": "B", "body": "As stated previously,"},
    {"label": "C", "body": "Thus,"},
    {"label": "D", "body": "In contrast,"}
  ]'::jsonb,
  'C', 'Why C is correct: The experts decided that separate projects were not the best course, so two teams joined forces. "Thus" introduces this result.

Why the others are wrong
A: Joining forces agrees with the experts'' decision, so "However" does not fit.
B: The union of the two teams has not been stated before.
D: The second sentence follows from the first and does not contrast with it.',
  'published', 'transitions');

-- Q38 · Alice Walker's womanism
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q38', 'expression_of_ideas',
  'In interpreting novelist Alice Walker''s conception of "womanism" as an alternative to mainstream feminism, contemporary critics emphasize the centrality of African American identity to Walker''s framework. ______ Walker herself posits that issues germane to the Black community offer but one element within the holistic version of selfhood and expression foundational to womanism.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 59% of its users answer it correctly, in 59s on average; the middle half of correct answers take 39s to 1:28.',
  '[
    {"label": "A", "body": "Disregarding this perspective,"},
    {"label": "B", "body": "Presenting a broader view,"},
    {"label": "C", "body": "Relying on contrary beliefs,"},
    {"label": "D", "body": "Undermining this principle,"}
  ]'::jsonb,
  'B', 'Why B is correct: Critics stress African American identity. Walker sees it as "but one element" within a "holistic version of selfhood," which is a wider picture. "Presenting a broader view" says this.

Why the others are wrong
A: Walker includes the critics'' point as one element, so she does not disregard it.
C: Her belief widens the critics'' view. It is not contrary to it.
D: She does not undermine the importance of identity. She places it within something larger.',
  'published', 'transitions');

-- Q39 · Hamlet's pirates
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q39', 'expression_of_ideas',
  'Shakespeare''s Hamlet incorporates so many dramatic twists into its plot that moments likely to dominate another play pass quickly by. ______ even those who appreciate this drama may overlook a letter that might stand out in a more sedate script—one in which Hamlet recounts his experience of a pirate attack.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 51% of its users answer it correctly, in 40s on average; the middle half of correct answers take 25s to 1:04.',
  '[
    {"label": "A", "body": "Ideally,"},
    {"label": "B", "body": "Meanwhile,"},
    {"label": "C", "body": "Consequently,"},
    {"label": "D", "body": "That being said,"}
  ]'::jsonb,
  'C', 'Why C is correct: The play has so many twists that striking moments pass quickly. As a result, even its admirers may miss the pirate episode. "Consequently" shows cause and effect.

Why the others are wrong
A: "Ideally" would mean that missing this moment is a good thing.
B: "Meanwhile" signals another event at the same time, not a result.
D: "That being said" introduces a contrast, but the second sentence follows from the first.',
  'published', 'transitions');

-- Q40 · Frilled sharks
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q40', 'expression_of_ideas',
  'Frilled sharks dwell in the deep reaches of the sea, feeding primarily on the various squids that inhabit these areas, where light seldom reaches. For their part, fieldwork expeditions seldom reach this far below the surface, so much knowledge of the squid species in these deep-sea regions has been gleaned secondhand, from squid specimens that float up to shallower depths. ______ knowledge of the frilled shark relies little on direct observation.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 66% of its users answer it correctly, in 52s on average; the middle half of correct answers take 35s to 1:19.',
  '[
    {"label": "A", "body": "Secondly,"},
    {"label": "B", "body": "Likewise,"},
    {"label": "C", "body": "Instead,"},
    {"label": "D", "body": "Alternatively,"}
  ]'::jsonb,
  'B', 'Why B is correct: Knowledge of the squids comes secondhand, not from direct observation. Knowledge of the shark also "relies little on direct observation." "Likewise" marks the similarity.

Why the others are wrong
A: "Secondly" continues a numbered list, but the passage is making a comparison.
C: "Instead" replaces one idea with another, but the two cases are alike.
D: "Alternatively" offers another option, but the shark is a second case of the same problem.',
  'published', 'transitions');

-- Q41 · Environmental determinism
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q41', 'expression_of_ideas',
  'Most anthropologists would agree that environmental factors—climate, terrain, resource availability—play some role in shaping the behaviors of individuals and societies. ______ the idea that these are the only main factors which shape how humans think—an idea known as "environmental determinism"—is widely regarded as overly simplistic.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 50s.',
  '[
    {"label": "A", "body": "In addition,"},
    {"label": "B", "body": "Then,"},
    {"label": "C", "body": "That being said,"},
    {"label": "D", "body": "Consequently,"}
  ]'::jsonb,
  'C', 'Why C is correct: Anthropologists agree that environment plays "some role," but the claim that it is the only main factor is seen as "overly simplistic." "That being said" introduces this limit.

Why the others are wrong
A: "In addition" adds a supporting point, but the second sentence limits the first.
B: "Then" signals the next step in time or logic, and the second sentence is neither.
D: Rejecting environmental determinism is not a result of agreeing that environment matters.',
  'published', 'transitions');

-- Q42 · Epics of Rome and Sumer
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q42', 'expression_of_ideas',
  'Writers from ancient Rome were to a large extent unaware of ancient Sumerian epics. Still, epic poems across these regions and time periods have much in common. ______ The Aeneid (from Rome) and The Epic of Gilgamesh (from Sumer) both set their heroes on quests through underworld settings.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 21s on average; the middle half of correct answers take 14s to 36s.',
  '[
    {"label": "A", "body": "For example,"},
    {"label": "B", "body": "Nowadays,"},
    {"label": "C", "body": "Increasingly,"},
    {"label": "D", "body": "Despite this fact,"}
  ]'::jsonb,
  'A', 'Why A is correct: The passage says that the epics have much in common. The underworld quests are one shared feature, so "For example" fits.

Why the others are wrong
B: "Nowadays" refers to the present, but both poems are ancient.
C: "Increasingly" describes something growing over time, and nothing here is growing.
D: The shared feature supports the claim just made. It does not go against it.',
  'published', 'transitions');

-- Q43 · Rare earth elements
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q43', 'expression_of_ideas',
  'Elements such as terbium and dysprosium are central to the technologies that power smartphones and other communications technologies. ______ these "rare earth" elements have been difficult to harvest, let alone locate, though chemist Joseph Cotruvo and his colleagues have developed a new method of using a bacterial protein to trace the rare earth substances diffused throughout our planet''s soil.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 31s on average; the middle half of correct answers take 21s to 48s.',
  '[
    {"label": "A", "body": "By this logic,"},
    {"label": "B", "body": "In the past,"},
    {"label": "C", "body": "Likewise,"},
    {"label": "D", "body": "Subsequently,"}
  ]'::jsonb,
  'B', 'Why B is correct: The elements "have been difficult to harvest," but there is now "a new method." "In the past" sets up this change from earlier difficulty to recent progress.

Why the others are wrong
A: Being useful in phones is not a reason for the elements to be hard to harvest.
C: Being hard to harvest is not similar to being important in technology.
D: "Subsequently" means "later," but the difficulty came before the new method, not after the elements became useful.',
  'published', 'transitions');

-- Q44 · Edmund Burke
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q44', 'expression_of_ideas',
  'During the Enlightenment, radically nontraditional thinkers characterized national officials as subservient to the will of the people and, ______ found ideological allies at the opposite end of the political spectrum—for instance, British lawmaker Edmund Burke, a traditionalist who nonetheless characterized the king, lawmakers, and judges alike as trustees for the people.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 49% of its users answer it correctly, in 45s on average; the middle half of correct answers take 27s to 1:12.',
  '[
    {"label": "A", "body": "likewise,"},
    {"label": "B", "body": "particularly,"},
    {"label": "C", "body": "in contrast,"},
    {"label": "D", "body": "surprisingly,"}
  ]'::jsonb,
  'D', 'Why D is correct: Radical thinkers would not be expected to share a view with a traditionalist from "the opposite end of the political spectrum." "Surprisingly" fits this unlikely agreement.

Why the others are wrong
A: "Likewise" signals similarity between two actions, but it misses how unexpected the alliance is.
B: "Particularly" narrows to a special case, and finding allies is not a special case of describing officials.
C: The allies agreed with the radical thinkers, so nothing here is "in contrast" to their view.',
  'published', 'transitions');

-- Q45 · Airplane!
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q45', 'expression_of_ideas',
  'Airplane!, a now-classic comedy released by Paramount Pictures in 1980, is not entirely original in terms of plot and concept. ______ a team of directors and screenwriters took the script of Zero Hour!, a Paramount-owned disaster drama that had appeared in 1957, and added offbeat jokes and gags to dialogue from this relatively serious film.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 74% of its users answer it correctly, in 24s on average; the middle half of correct answers take 15s to 42s.',
  '[
    {"label": "A", "body": "Rather,"},
    {"label": "B", "body": "Furthermore,"},
    {"label": "C", "body": "Ultimately,"},
    {"label": "D", "body": "In comparison,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first sentence says what the film is not: "entirely original." The second says what it is, a reworking of Zero Hour! "Rather" introduces the correct picture after a denial.

Why the others are wrong
B: "Furthermore" adds a separate point, but this sentence explains the one just made.
C: "Ultimately" introduces a final outcome, but the script was borrowed at the start.
D: "In comparison" sets two things side by side, but the sentence explains how one film was made.',
  'published', 'transitions');

-- Q46 · Smell of fear
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q46', 'expression_of_ideas',
  'To determine whether there is, literally, a "smell of fear," neuroscientist Lilianne Mujica-Parodi led an innovative experiment. ______ she and her team gathered perspiration samples from 144 participants—some samples taken during a fear-inducing skydiving event, others during runs on a treadmill. Next, Mujica-Parodi presented a second group of participants with the samples; the skydiving "fear" samples and the treadmill samples prompted different patterns of neural activity.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 95% of its users answer it correctly, in 16s on average; the middle half of correct answers take 11s to 25s.',
  '[
    {"label": "A", "body": "First,"},
    {"label": "B", "body": "Otherwise,"},
    {"label": "C", "body": "However,"},
    {"label": "D", "body": "In the end,"}
  ]'::jsonb,
  'A', 'Why A is correct: The passage lists the steps of an experiment. Gathering samples comes before the step that begins with "Next," so "First" fits.

Why the others are wrong
B: "Otherwise" means "if not," and no alternative is described.
C: Gathering samples carries out the experiment and does not contrast with it.
D: "In the end" introduces the last step, but another step follows.',
  'published', 'transitions');

-- Q47 · Chinampas
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q47', 'expression_of_ideas',
  'Chinampas, or artificial islands covered with fertile soil, sustained the agriculture of Mesoamerican communities around 1500 CE. ______ Lucio Usobiaga has worked with farmers in Latin America—largely, in the environs of Mexico City—to restore chinampas as part of a project initiated in the early 2000s.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 52% of its users answer it correctly, in 39s on average; the middle half of correct answers take 25s to 1:00.',
  '[
    {"label": "A", "body": "Setting a different precedent,"},
    {"label": "B", "body": "As a direct result,"},
    {"label": "C", "body": "In the more recent past,"},
    {"label": "D", "body": "For this reason,"}
  ]'::jsonb,
  'C', 'Why C is correct: The passage moves from around 1500 CE to a project of the 2000s. "In the more recent past" marks this jump in time.

Why the others are wrong
A: Restoring chinampas continues an old practice. It does not set a different precedent.
B: A modern project is not a direct result of farming five hundred years ago.
D: "For this reason" also claims a cause, but the passage does not say that the old farming led to the project.',
  'published', 'transitions');

-- Q48 · Ancient cephalopods
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q48', 'expression_of_ideas',
  'Relatively few of today''s most prevalent cephalopods, other than the spiral-shelled nautilus, have shells. The same, ______ cannot be said of the ancestors of these ocean creatures, which had arrays of soft tentacles that protruded from shells of various shapes. To investigate how these now-extinct cephalopods moved, David Peterman, Kathleen Ritterbush, and colleagues have used 3D-printed physical models of ancient cephalopods, suspending the models in dynamic water tanks.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 93% of its users answer it correctly, in 19s on average; the middle half of correct answers take 13s to 33s.',
  '[
    {"label": "A", "body": "previously,"},
    {"label": "B", "body": "however,"},
    {"label": "C", "body": "furthermore,"},
    {"label": "D", "body": "increasingly,"}
  ]'::jsonb,
  'B', 'Why B is correct: Few cephalopods today have shells, but their ancestors did. "However" marks the contrast that "cannot be said" also shows.

Why the others are wrong
A: "Previously" would date the statement itself to the past, but the statement is being made now.
C: "Furthermore" adds a point of the same kind, but the ancestors were different.
D: "Increasingly" suggests a growing trend, and no trend is described.',
  'published', 'transitions');

-- Q49 · Asteroids and life
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q49', 'expression_of_ideas',
  'Asteroids have been pinpointed by some scientists as possible sources for the building blocks of life on Earth. It has been theorized that the liquid water that allowed organisms to flourish was accumulated as water-laden asteroids bombarded the planets. ______ asteroids could be the source of the key organic and genetic materials: scientists have determined that all five of the "informational units" or essential components of RNA and DNA are present on asteroids.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 76% of its users answer it correctly, in 33s on average; the middle half of correct answers take 21s to 52s.',
  '[
    {"label": "A", "body": "Contrarily,"},
    {"label": "B", "body": "Increasingly,"},
    {"label": "C", "body": "Additionally,"},
    {"label": "D", "body": "Strangely,"}
  ]'::jsonb,
  'C', 'Why C is correct: Asteroids may have brought water. They may also have brought organic and genetic materials. "Additionally" adds this second possible contribution.

Why the others are wrong
A: The two contributions support the same idea, so "Contrarily" does not fit.
B: "Increasingly" says that something is growing, but the sentence gives a second point.
D: Nothing about the second point is strange, given the first.',
  'published', 'transitions');

-- Q50 · Catherine the Great
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q50', 'expression_of_ideas',
  'Under Empress Catherine the Great, Russia continued a program of promoting new artistic, scientific, and educational institutions. ______ Catherine presided over the founding of the State Hermitage Museum, as well as the creation of a school for young women in 1764 and the emergence of various trade and technological academies.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 47s.',
  '[
    {"label": "A", "body": "Regardless,"},
    {"label": "B", "body": "For the time being,"},
    {"label": "C", "body": "In particular,"},
    {"label": "D", "body": "To sum up,"}
  ]'::jsonb,
  'C', 'Why C is correct: The first sentence speaks of new institutions in general. The second names several: a museum, a school, and academies. "In particular" moves from general to specific.

Why the others are wrong
A: "Regardless" says that the first point does not matter, but the second sentence illustrates it.
B: "For the time being" means "for now," but the passage is about the 1700s.
D: The second sentence gives new details and does not sum up.',
  'published', 'transitions');

-- Q51 · Fashion designers
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q51', 'expression_of_ideas',
  'High-end fashion designers can be easily imagined as endlessly, restlessly versatile—unwilling to embrace a single, settled "look." This conception, ______ is questionable. Starting with their own attire, which is in many cases simplified and predictable, designers like Michael Kors, Thom Browne, and Alexander Wang in fact emphasize consistency.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 26s on average; the middle half of correct answers take 16s to 46s.',
  '[
    {"label": "A", "body": "simultaneously,"},
    {"label": "B", "body": "though,"},
    {"label": "C", "body": "in consequence,"},
    {"label": "D", "body": "thus,"}
  ]'::jsonb,
  'B', 'Why B is correct: Designers are imagined as always changing, but this idea "is questionable." "Though" marks the turn against it.

Why the others are wrong
A: "Simultaneously" means "at the same time," but the passage needs a contrast.
C: The idea is not questionable as a result of being easy to imagine.
D: "Thus" also signals a result, but the second sentence goes against the first.',
  'published', 'transitions');

-- Q52 · Predator and prey
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q52', 'expression_of_ideas',
  'Predator and prey population dynamics involving large animals can best be observed in the wild. ______ scientists who want to model predatory activity in purely laboratory settings must rely on small—sometimes exceedingly small—organisms. With this premise in mind, University of Michigan scientists constructed a predator-prey ecosystem in small tanks of water, using minuscule fly larvae (predator) and water fleas (prey) as their organisms of choice.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 49s.',
  '[
    {"label": "A", "body": "Therefore,"},
    {"label": "B", "body": "Similarly,"},
    {"label": "C", "body": "Afterwards,"},
    {"label": "D", "body": "For instance,"}
  ]'::jsonb,
  'A', 'Why A is correct: Large animals are best watched in the wild. For that reason, laboratory scientists have to use small organisms. "Therefore" marks this result.

Why the others are wrong
B: "Similarly" joins two matching ideas, but the wild and the laboratory call for different animals.
C: "Afterwards" shows time order, but no order of events is given.
D: The need for small organisms follows from the first sentence. It is not an example of watching animals in the wild.',
  'published', 'transitions');

-- Q53 · Tristram Shandy film
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q53', 'expression_of_ideas',
  'In his movie adaptation of the 1759 comic novel Tristram Shandy, director Michael Winterbottom avoided an event-by-event, chapter-by-chapter take on his source in favor of a looser imaginative response. Some scenes, ______ are purely of Winterbottom''s invention but are in the whimsical spirit of his source material; others mostly recreate events from Tristram Shandy, but with ironic twists of Winterbottom''s own.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 77% of its users answer it correctly, in 31s on average; the middle half of correct answers take 18s to 54s.',
  '[
    {"label": "A", "body": "for instance,"},
    {"label": "B", "body": "in contrast,"},
    {"label": "C", "body": "in conclusion,"},
    {"label": "D", "body": "meanwhile,"}
  ]'::jsonb,
  'A', 'Why A is correct: The film responds loosely to the novel. Invented scenes are one example of this, so "for instance" fits.

Why the others are wrong
B: Invented scenes match the "looser imaginative response." They do not contrast with it.
C: The sentence gives details and does not wrap up the passage.
D: "Meanwhile" means "at the same time," which is not the link here.',
  'published', 'transitions');

-- Q54 · Big Rock Candy Mountain
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q54', 'expression_of_ideas',
  'Harry "Mac" McClintock''s 1928 folk song "The Big Rock Candy Mountain" presents a somewhat silly idea of paradise. ______ the lyrics speak of sunny weather, lakes full of stew, and rivers of lemonade—a lazy man''s ideal world.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 18s on average; the middle half of correct answers take 12s to 30s.',
  '[
    {"label": "A", "body": "Specifically,"},
    {"label": "B", "body": "Regardless,"},
    {"label": "C", "body": "As stated previously,"},
    {"label": "D", "body": "On a different note,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first sentence calls the song''s paradise silly. The second gives the exact details: stew, lemonade, and sunshine. "Specifically" moves from the general idea to the details.

Why the others are wrong
B: "Regardless" says that the first point does not matter, but the lyrics support it.
C: The details have not been stated before.
D: The second sentence stays on the same topic.',
  'published', 'transitions');

-- Q55 · Aldi
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q55', 'expression_of_ideas',
  'Aware that abundant choices can perplex consumers rather than offering a pleasing sense of variety, some popular supermarkets rely largely on in-house brands with limited, well-curated options. Aldi, one such chain, normally stocks only two varieties of dishwashing soap; ______ a typical Aldi store only offers two or three types of mayonnaise, mostly under brands developed by Aldi itself.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 64% of its users answer it correctly, in 35s on average; the middle half of correct answers take 24s to 53s.',
  '[
    {"label": "A", "body": "consequently,"},
    {"label": "B", "body": "similarly,"},
    {"label": "C", "body": "for example,"},
    {"label": "D", "body": "alternately,"}
  ]'::jsonb,
  'B', 'Why B is correct: Aldi sells few kinds of soap and few kinds of mayonnaise. The second fact matches the first, so "similarly" fits.

Why the others are wrong
A: The short list of mayonnaise is not a result of the short list of soap.
C: Mayonnaise is not an example of dishwashing soap. It is a second, equal example.
D: "Alternately" offers a different option, but both facts show the same thing.',
  'published', 'transitions');

-- Q56 · Kennedy sharks
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q56', 'expression_of_ideas',
  'NASA''s Kennedy Space Center in Florida is associated primarily with the rocket launches that have defined space exploration in the 20th and 21st centuries—not with research involving sharks. Still, projects on the 18 known shark species near the center have thrived, often with NASA''s assistance. Marine biologists have collaborated with NASA to ensure that rocket takeoffs do not disturb the sharks'' ecosystem and, ______ have deployed NASA''s unmanned glider drones to carefully monitor shark movements.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 77% of its users answer it correctly, in 41s on average; the middle half of correct answers take 29s to 60s.',
  '[
    {"label": "A", "body": "more broadly,"},
    {"label": "B", "body": "furthermore,"},
    {"label": "C", "body": "however,"},
    {"label": "D", "body": "for example,"}
  ]'::jsonb,
  'B', 'Why B is correct: The biologists protected the sharks'' ecosystem and also used gliders to watch the sharks. "Furthermore" adds the second activity.

Why the others are wrong
A: Using gliders is a specific activity, not a broader point.
C: The two activities go together and do not contrast.
D: Tracking sharks with gliders is not an example of limiting harm from rockets.',
  'published', 'transitions');

-- Q57 · Snakeskin bookmark
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q57', 'expression_of_ideas',
  'While examining a Persian-Arabic dictionary, book conservation technician Linnea Vegh discovered an unusual bookmark—a piece of snakeskin. It is easy to assume that using dried reptile skin in this manner was an infrequent practice. ______ Vegh''s further research indicates that Asian readers, at least in the 1800s, relied on snakeskin bookmarks rather commonly.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 33s on average; the middle half of correct answers take 23s to 49s.',
  '[
    {"label": "A", "body": "In the same spirit,"},
    {"label": "B", "body": "Of course,"},
    {"label": "C", "body": "Nevertheless,"},
    {"label": "D", "body": "Lastly,"}
  ]'::jsonb,
  'C', 'Why C is correct: People assume that snakeskin bookmarks were rare, but Vegh''s research says that they were common. "Nevertheless" marks this contrast.

Why the others are wrong
A: The research goes against the assumption, not along with it.
B: "Of course" presents the point as expected, but it is a surprise.
D: "Lastly" ends a list, and there is no list here.',
  'published', 'transitions');

-- Q58 · Japanese beetles
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q58', 'expression_of_ideas',
  'Japanese beetles are drawn to warmth and sunlight. ______ you should expect to most readily find these insects in the open during the summer months, particularly on hot afternoons when the sun is directly overhead.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 15s on average; the middle half of correct answers take 10s to 25s.',
  '[
    {"label": "A", "body": "Regardless,"},
    {"label": "B", "body": "First,"},
    {"label": "C", "body": "By this logic,"},
    {"label": "D", "body": "However,"}
  ]'::jsonb,
  'C', 'Why C is correct: Beetles like heat and sun, so it makes sense to look for them on hot afternoons. "By this logic" draws that conclusion.

Why the others are wrong
A: "Regardless" drops the first point, but the advice depends on it.
B: "First" begins a list, and no list follows.
D: The advice agrees with the first sentence, so there is no contrast.',
  'published', 'transitions');

-- Q59 · Aoua Keita
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q59', 'expression_of_ideas',
  'Within her native country of Mali, activist Aoua Keita was a trailblazing figure, creating a trade union for women in 1956 and winning election to Mali''s parliament in 1959. ______ her spirit of initiative would extend well beyond Mali''s borders: in 1962, she worked with leaders from across the continent to establish the influential Pan-African Women''s Organization.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 27s on average; the middle half of correct answers take 17s to 45s.',
  '[
    {"label": "A", "body": "On the one hand,"},
    {"label": "B", "body": "Previously,"},
    {"label": "C", "body": "In summary,"},
    {"label": "D", "body": "Eventually,"}
  ]'::jsonb,
  'D', 'Why D is correct: Keita''s early work took place in Mali. Her work across Africa came later, in 1962. "Eventually" shows this order.

Why the others are wrong
A: "On the one hand" sets up two opposing sides, which the passage does not have.
B: "Previously" would put the 1962 event before the earlier ones.
C: The sentence adds a new event and does not sum up.',
  'published', 'transitions');

-- Q60 · Mary Cassatt
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q60', 'expression_of_ideas',
  'In 1890, a substantial showcase of Japanese woodblock prints arrived in Paris''s École des Beaux-Arts gallery. Among the attendees was Mary Cassatt, an American artist who was deeply inspired by the stark forms of the woodblock figures. Many of the prints and paintings that Cassatt produced from 1891 onwards would, ______ exhibit stylistic similarities to the Japanese prints; some even alluded to specific woodblock images.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 28s on average; the middle half of correct answers take 14s to 50s.',
  '[
    {"label": "A", "body": "however,"},
    {"label": "B", "body": "in consequence,"},
    {"label": "C", "body": "that said,"},
    {"label": "D", "body": "firstly,"}
  ]'::jsonb,
  'B', 'Why B is correct: Cassatt was deeply inspired by the Japanese prints, and so her own work came to look like them. "In consequence" marks this result.

Why the others are wrong
A: The similarity is expected after the inspiration, so there is no contrast.
C: "That said" also marks a contrast, which does not fit.
D: "Firstly" begins a list, and no list follows.',
  'published', 'transitions');

-- Q61 · Phantom Tollbooth
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q61', 'expression_of_ideas',
  'A love of learning is one of the qualities that Norton Juster''s novel The Phantom Tollbooth seeks to cultivate. ______ the book transports its protagonist to a fantasy city called Dictionopolis—where words and knowledge of word histories inspire joy and adventure, not boredom.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 57% of its users answer it correctly, in 26s on average; the middle half of correct answers take 16s to 44s.',
  '[
    {"label": "A", "body": "In summary,"},
    {"label": "B", "body": "By contrast,"},
    {"label": "C", "body": "For instance,"},
    {"label": "D", "body": "However,"}
  ]'::jsonb,
  'C', 'Why C is correct: The novel aims to build a love of learning. Dictionopolis, where words bring joy, is one example, so "for instance" fits.

Why the others are wrong
A: The sentence gives one detail and does not sum up.
B: The detail supports the first sentence and does not contrast with it.
D: "However" also marks a contrast, which does not fit.',
  'published', 'transitions');

-- Q62 · Placebos
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q62', 'expression_of_ideas',
  'Placebos classically assume the form of sugar pills administered during experiments to gauge the efficacy of actual medications by contrast, though other placebo types exist. ______ Gebran Khneizer and Roshani Desai note in a 2022 paper that performing a simulated surgery under experimental conditions counts as a placebo.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 36s on average; the middle half of correct answers take 23s to 59s.',
  '[
    {"label": "A", "body": "By analogy,"},
    {"label": "B", "body": "However,"},
    {"label": "C", "body": "Conversely,"},
    {"label": "D", "body": "In fact,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence says that other kinds of placebo exist. The second backs this up with a real case, simulated surgery. "In fact" introduces supporting evidence.

Why the others are wrong
A: The surgery is itself a placebo. It is not being compared to one.
B: The second sentence supports the first and does not go against it.
C: "Conversely" introduces an opposite, but the two sentences agree.',
  'published', 'transitions');

-- Q63 · Carver and Lish
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q63', 'expression_of_ideas',
  'American short story writer Raymond Carver worked closely with editor Gordon Lish, who frequently eliminated large portions of Carver''s narratives, facilitating the minimalistic style that became Carver''s trademark. For example, Lish recommended considerable reductions to a story originally titled "Beginners," though this text, ______ assumed a much longer title in its final version: "What We Talk About When We Talk About Love."',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 42s on average; the middle half of correct answers take 27s to 64s.',
  '[
    {"label": "A", "body": "in addition,"},
    {"label": "B", "body": "naturally,"},
    {"label": "C", "body": "ironically,"},
    {"label": "D", "body": "likewise,"}
  ]'::jsonb,
  'C', 'Why C is correct: Lish was known for cutting text, yet this story ended up with a longer title. That is the opposite of what we expect, so "ironically" fits.

Why the others are wrong
A: The longer title goes against the pattern. It is not one more cut.
B: "Naturally" would mean that the longer title was expected.
D: "Likewise" would mean that the title was cut too, but it grew.',
  'published', 'transitions');

-- Q64 · Magpie spikes
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q64', 'expression_of_ideas',
  'Clever, resourceful birds such as magpies and crows incorporate a variety of human-made materials—bits of string, fragments of plastic, and, ______ arrays of metal spikes meant to repel birds—when building their nests. These spikes help magpies both to structure other nesting materials and to ward off other bird species.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 71% of its users answer it correctly, in 28s on average; the middle half of correct answers take 18s to 44s.',
  '[
    {"label": "A", "body": "conversely,"},
    {"label": "B", "body": "in contrast,"},
    {"label": "C", "body": "ironically,"},
    {"label": "D", "body": "more broadly,"}
  ]'::jsonb,
  'C', 'Why C is correct: The spikes were made to keep birds away, yet birds build nests with them. That is the opposite of their purpose, so "ironically" fits.

Why the others are wrong
A: The spikes are one more item in the list, not the opposite of the others.
B: The spikes are human-made like the other items, so they do not contrast with them.
D: Spikes are a specific item, not a broader idea.',
  'published', 'transitions');

-- Q65 · Pepsi Challenge
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q65', 'expression_of_ideas',
  'In the 1975 Pepsi Challenge, a Pepsi representative would present a consumer with unmarked taste-test samples of Pepsi and Coca-Cola and then ask the consumer''s preference. Coca-Cola is bitter rather than sweet in small doses; Pepsi, ______ delivers a highly sugary taste that, in tiny sips, can seem much more appealing. The Challenge exploited these features, giving Pepsi a rather easy win.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 90% of its users answer it correctly, in 23s on average; the middle half of correct answers take 15s to 37s.',
  '[
    {"label": "A", "body": "similarly,"},
    {"label": "B", "body": "in contrast,"},
    {"label": "C", "body": "in other words,"},
    {"label": "D", "body": "for instance,"}
  ]'::jsonb,
  'B', 'Why B is correct: The passage sets the taste of Coca-Cola against the sugary taste of Pepsi. "In contrast" marks the difference.

Why the others are wrong
A: "Similarly" would mean that the two taste alike.
C: The sentence about Pepsi does not repeat the one about Coca-Cola.
D: Pepsi is not an example of Coca-Cola''s taste.',
  'published', 'transitions');

-- Q66 · Helium
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q66', 'expression_of_ideas',
  'Not necessarily a resource facing impending shortages, helium still experiences supply constraints contingent upon its primary means of sourcing (extraction from natural gas wells). ______ in apportioning helium, those who harvest this gas for somewhat frivolous reasons (inflating birthday party balloons) are liable to criticisms from those whose uses (medical equipment operation) seem more exigent.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 43s on average; the middle half of correct answers take 28s to 66s.',
  '[
    {"label": "A", "body": "Eventually,"},
    {"label": "B", "body": "To that end,"},
    {"label": "C", "body": "Conversely,"},
    {"label": "D", "body": "Thus,"}
  ]'::jsonb,
  'D', 'Why D is correct: The supply of helium is limited. As a result, people argue about who should use it. "Thus" marks this result.

Why the others are wrong
A: "Eventually" is about time, but the passage explains a cause and its effect.
B: "To that end" introduces a step toward a goal, and no goal is named.
C: "Conversely" introduces an opposite, but the criticism follows from the limited supply.',
  'published', 'transitions');

-- Q67 · Christensen electric cars
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q67', 'expression_of_ideas',
  'Innovative, industry-shaping products can have their genesis in small-scale concepts. Decades ago, for instance, management expert Clayton Christensen floated the idea that electric cars could be used primarily to help first-time drivers slowly master the roads; ______ this would be a worthwhile purpose, but hardly a foreshadowing of the expansive electric car industry of today.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 67% of its users answer it correctly, in 39s on average; the middle half of correct answers take 27s to 61s.',
  '[
    {"label": "A", "body": "in particular,"},
    {"label": "B", "body": "likewise,"},
    {"label": "C", "body": "granted,"},
    {"label": "D", "body": "nonetheless,"}
  ]'::jsonb,
  'C', 'Why C is correct: The author admits that the idea was worthwhile and then says that it did not foresee today''s industry. "Granted" introduces a point that is admitted before a "but."

Why the others are wrong
A: The sentence judges the idea and does not give a detail of it.
B: "Likewise" joins two matching points, but this is a comment on one idea.
D: The idea and its worth do not contrast. The contrast comes later, with "but."',
  'published', 'transitions');

-- Q68 · Janka ratings
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q68', 'expression_of_ideas',
  'Janka ratings indicate the hardness of a particular type of wood, thus aiding artisans in determining the best options for a given project. Higher Janka ratings indicate harder woods appropriate for durable items that would require strenuous carvings; ______ it would be best to use a lower-rated wood for an item that is easy to craft but less likely to last.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 50% of its users answer it correctly, in 36s on average; the middle half of correct answers take 24s to 54s.',
  '[
    {"label": "A", "body": "conversely,"},
    {"label": "B", "body": "for example,"},
    {"label": "C", "body": "similarly,"},
    {"label": "D", "body": "subsequently,"}
  ]'::jsonb,
  'A', 'Why A is correct: Hard woods suit items that must last, and softer woods suit easier items that may not. "Conversely" introduces the opposite case.

Why the others are wrong
B: Low-rated wood is not an example of high-rated wood.
C: The two cases are opposites, so they are not similar.
D: "Subsequently" shows time order, but no order of events is given.',
  'published', 'transitions');

-- Q69 · Call and response
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q69', 'expression_of_ideas',
  'Jazz music depends on a format known as "call and response," which involves promptings ("calls") by one instrument or group of instruments that then lead to creative melodies or improvisations ("responses") by another. ______ a particular set of "call" notes by a saxophonist may lead to a "response" by other musicians in a jazz quartet.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 27s on average; the middle half of correct answers take 18s to 44s.',
  '[
    {"label": "A", "body": "That having been said,"},
    {"label": "B", "body": "For instance,"},
    {"label": "C", "body": "Nonetheless,"},
    {"label": "D", "body": "Repeatedly,"}
  ]'::jsonb,
  'B', 'Why B is correct: The first sentence explains call and response. The second shows one case, with a saxophonist and a quartet. "For instance" introduces an example.

Why the others are wrong
A: "That having been said" marks a contrast, but the example fits the definition.
C: "Nonetheless" also marks a contrast, which does not fit.
D: The passage describes one case and does not say how often it happens.',
  'published', 'transitions');

-- Q70 · Lincolniana
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q70', 'expression_of_ideas',
  'One might naturally assume that a library collection devoted to a US president would comprise a few hundred items. The Alfred Whital Stern Collection of "Lincolniana" at the Library of Congress is much larger; ______ the collection consists of over 11,000 items, all of them somehow related to the life of one of the most beloved presidents—Abraham Lincoln.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 26s on average; the middle half of correct answers take 17s to 43s.',
  '[
    {"label": "A", "body": "granted,"},
    {"label": "B", "body": "that being said,"},
    {"label": "C", "body": "by comparison,"},
    {"label": "D", "body": "in fact,"}
  ]'::jsonb,
  'D', 'Why D is correct: The collection is "much larger" than expected. The figure of over 11,000 items proves the point, so "in fact" fits.

Why the others are wrong
A: "Granted" admits a point on the other side, but the figure supports the claim.
B: "That being said" marks a contrast, which does not fit.
C: The sentence gives the size of the same collection and makes no new comparison.',
  'published', 'transitions');

-- Q71 · Norman Lewis
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q71', 'expression_of_ideas',
  'In 1935, Norman Lewis created a group of pastel-on-sandpaper images of African artifacts, including animal figurines and carved masks. ______ in the 1940s and 1950s, this innovative African American artist crafted very different works—paintings such as City Night (1949), which depicts American urban life with a network of ominous, nearly abstract patterns.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 94% of its users answer it correctly, in 21s on average; the middle half of correct answers take 14s to 34s.',
  '[
    {"label": "A", "body": "Later on,"},
    {"label": "B", "body": "Similarly,"},
    {"label": "C", "body": "In conclusion,"},
    {"label": "D", "body": "For this reason,"}
  ]'::jsonb,
  'A', 'Why A is correct: The passage moves from 1935 to the 1940s and 1950s. "Later on" shows the order in time.

Why the others are wrong
B: The later works are "very different," so "similarly" does not fit.
C: The sentence brings in new works and does not end an argument.
D: Nothing says that the early images caused the later change.',
  'published', 'transitions');

-- Q72 · Owl ears
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q72', 'expression_of_ideas',
  'Owls appear to have perfectly symmetrical heads and faces; ______ a closer look at the ear positioning of some owl species reveals an underlying asymmetry. Unevenly positioned ears—one higher than the other—enable owls to intercept slightly different sound signals and thus locate prey more effectively.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 91% of its users answer it correctly, in 17s on average; the middle half of correct answers take 11s to 30s.',
  '[
    {"label": "A", "body": "secondly,"},
    {"label": "B", "body": "however,"},
    {"label": "C", "body": "in consequence,"},
    {"label": "D", "body": "previously,"}
  ]'::jsonb,
  'B', 'Why B is correct: Owls look symmetrical, but their ears are not. "However" marks this contrast.

Why the others are wrong
A: "Secondly" continues a list, and there is no list.
C: The uneven ears are not a result of the even face.
D: "Previously" is about time, which does not matter here.',
  'published', 'transitions');

-- Q73 · Dryden and Johnson
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q73', 'expression_of_ideas',
  'In frequently employing the heroic couplet—that is, a structure consisting of two rhymed lines approximating the effect of a cogent saying—John Dryden''s heroic plays prove at most intermittently ironic or subversive. ______ Samuel Johnson''s deployment of such couplets expressly undermines "heroic" pretensions in The Vanity of Human Wishes.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 62% of its users answer it correctly, in 44s on average; the middle half of correct answers take 29s to 66s.',
  '[
    {"label": "A", "body": "By contrast,"},
    {"label": "B", "body": "Thus,"},
    {"label": "C", "body": "From there,"},
    {"label": "D", "body": "Likewise,"}
  ]'::jsonb,
  'A', 'Why A is correct: The couplets in Dryden''s plays are rarely ironic, while Johnson''s openly mock "heroic" ideas. "By contrast" marks the difference.

Why the others are wrong
B: Johnson''s use of couplets is not presented as a result of Dryden''s.
C: "From there" moves to a next step, but the passage compares two poets.
D: The two poets differ, so "likewise" does not fit.',
  'published', 'transitions');

-- Q74 · WOX13
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q74', 'expression_of_ideas',
  'Plant regeneration begins with sending out new shoots or extensions, a process that can be inhibited by a gene known as WOX13. As researchers from Japan''s Nara Institute of Science and Technology have discovered, this gene can be suppressed; WOX13-inhibited plants will send forth shoots more easily and will, ______ regenerate more readily.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 89% of its users answer it correctly, in 29s on average; the middle half of correct answers take 19s to 46s.',
  '[
    {"label": "A", "body": "as a result,"},
    {"label": "B", "body": "contrarily,"},
    {"label": "C", "body": "for instance,"},
    {"label": "D", "body": "besides,"}
  ]'::jsonb,
  'A', 'Why A is correct: Plants without the gene grow shoots more easily, and so they regenerate more easily. "As a result" marks this effect.

Why the others are wrong
B: Growing shoots and regenerating go together, so there is no contrast.
C: Regenerating is the effect of sending out shoots, not an example of it.
D: "Besides" adds a separate point, but the second point follows from the first.',
  'published', 'transitions');

-- Q75 · Columbus and Vespucci
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q75', 'expression_of_ideas',
  'During the Age of Exploration, explorers from one Catholic-dominated country (including Spain, Portugal, and Italy) would lend their services to the monarchs of another. Christopher Columbus, ______ came from Italy but completed his voyages under Spanish patronage; Amerigo Vespucci similarly hailed from Italy and was sponsored by the Spanish monarchy.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 63% of its users answer it correctly, in 30s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "for one,"},
    {"label": "B", "body": "speaking more broadly,"},
    {"label": "C", "body": "likewise,"},
    {"label": "D", "body": "that being said,"}
  ]'::jsonb,
  'A', 'Why A is correct: Explorers often served the rulers of other countries. Columbus is the first of two examples, so "for one" fits.

Why the others are wrong
B: Columbus is a specific case, not a broader statement.
C: "Likewise" needs an earlier example to match, and Columbus is the first one.
D: "That being said" marks a contrast, but Columbus fits the pattern.',
  'published', 'transitions');

-- Q76 · Hydractinia
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q76', 'expression_of_ideas',
  'Biomedical researchers are well aware that marine arthropods can help to develop medical treatments—that the blood of horseshoe crabs can be used to gauge drug safety in medical trials, ______ Now, however, scientists interested in the medicine of longevity are turning to an adjacent organism: Hydractinia symbiolongicarpus, a tiny, tubular invertebrate that regenerates rapidly and is found on the shells of hermit crabs.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 67% of its users answer it correctly, in 36s on average; the middle half of correct answers take 23s to 58s.',
  '[
    {"label": "A", "body": "in general."},
    {"label": "B", "body": "for instance."},
    {"label": "C", "body": "for this reason."},
    {"label": "D", "body": "in comparison."}
  ]'::jsonb,
  'B', 'Why B is correct: The blood of horseshoe crabs is one case of a marine animal helping medicine. "For instance" marks it as an example.

Why the others are wrong
A: "In general" does not fit a single, specific case.
C: The use of the blood is an example of the idea, not a result of it.
D: Nothing is being compared in this sentence.',
  'published', 'transitions');

-- Q77 · Matter and antimatter
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q77', 'expression_of_ideas',
  'A new theory posits that a violation of balance or "parity" between matter and antimatter was central to the origins of the cosmos. Just after the formative event known as the Big Bang, matter and antimatter were held in balance, but, with a disruption of this symmetry, matter became more prevalent. ______ the universe as we know it came into being.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 96% of its users answer it correctly, in 25s on average; the middle half of correct answers take 19s to 36s.',
  '[
    {"label": "A", "body": "As a result,"},
    {"label": "B", "body": "Likewise,"},
    {"label": "C", "body": "Conversely,"},
    {"label": "D", "body": "Moreover,"}
  ]'::jsonb,
  'A', 'Why A is correct: The balance broke and matter became more common. The universe as we know it came from this change. "As a result" marks the effect.

Why the others are wrong
B: "Likewise" joins two matching events, but the second comes from the first.
C: "Conversely" introduces an opposite, and nothing is opposite here.
D: "Moreover" adds a separate point, but the universe came from the change just described.',
  'published', 'transitions');

-- Q78 · Taniwha
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q78', 'expression_of_ideas',
  'Legends maintain that giant serpent-like creatures known as taniwha once lurked in waterways of New Zealand—and perhaps still do. ______ large and intimidating animals like the longfin eel glide through New Zealand''s rivers and have done so for generations, and the presence of these eels, perhaps, inspired the first taniwha myths long ago.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 35s on average; the middle half of correct answers take 22s to 55s.',
  '[
    {"label": "A", "body": "From there,"},
    {"label": "B", "body": "For instance,"},
    {"label": "C", "body": "In reality,"},
    {"label": "D", "body": "As a result,"}
  ]'::jsonb,
  'C', 'Why C is correct: The passage turns from legends about taniwha to real animals, the eels. "In reality" marks this move from story to fact.

Why the others are wrong
A: "From there" shows a next step in time or place, which does not fit.
B: Real eels are not an example of the serpents in the legends.
D: The eels may have inspired the legends. They were not a result of them.',
  'published', 'transitions');

-- Q79 · Mohenjo-daro
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q79', 'expression_of_ideas',
  'Regularized criteria for constructing new buildings and extensive infrastructure define modern cities—but the metropolis of Mohenjo-daro in Pakistan is by no means modern. ______ it is a 4500-year-old site that fascinates today''s archaeologists, who have determined that Mohenjo-daro boasted standardized dimensions for the bricks used in city buildings, an orderly grid-like layout for city blocks, and an extensive sewer and drainage system.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 86% of its users answer it correctly, in 26s on average; the middle half of correct answers take 17s to 43s.',
  '[
    {"label": "A", "body": "To this end,"},
    {"label": "B", "body": "Otherwise,"},
    {"label": "C", "body": "Regardless,"},
    {"label": "D", "body": "In fact,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence says that Mohenjo-daro is not modern at all. The second makes the point stronger with its age. "In fact" fits.

Why the others are wrong
A: "To this end" introduces a step toward a goal, and no goal is named.
B: "Otherwise" introduces a different case, but the sentence is about the same city.
C: "Regardless" drops the first point, but the city''s age supports it.',
  'published', 'transitions');

-- Q80 · Dickinson and Woodhull
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q80', 'expression_of_ideas',
  'The female reformers of the 1800s did not readily achieve one of their central collective goals—ensuring women''s suffrage in the United States. ______ several of these voting rights proponents rose to national prominence, sometimes reaching different milestones in women''s rights. Suffragist Anna Elizabeth Dickinson commanded audiences as a lecturer, earning the equivalent of almost $500,000 a year in today''s dollars. Activist Victoria Woodhull, for her part, ran for president in 1872.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 68% of its users answer it correctly, in 37s on average; the middle half of correct answers take 23s to 57s.',
  '[
    {"label": "A", "body": "In general,"},
    {"label": "B", "body": "Nonetheless,"},
    {"label": "C", "body": "Afterwards,"},
    {"label": "D", "body": "Furthermore,"}
  ]'::jsonb,
  'B', 'Why B is correct: The reformers did not quickly win the vote, but some of them became famous anyway. "Nonetheless" marks this contrast.

Why the others are wrong
A: "In general" moves to a broad statement, but the next sentence is about certain people.
C: Their success did not come after the failure. The two happened in the same period.
D: "Furthermore" adds a similar point, but success is the opposite of failure.',
  'published', 'transitions');

-- Q81 · Postage stamps
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q81', 'expression_of_ideas',
  'Some tiny modifications to US postage stamps do not invalidate the stamps themselves. ______ a stamp can still be used if its edges have been slightly altered (perhaps trimmed for neatness or to fit the edge of an envelope). More dramatic modifications, however, render a stamp unusable.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 62% of its users answer it correctly, in 23s on average; the middle half of correct answers take 14s to 38s.',
  '[
    {"label": "A", "body": "That being said,"},
    {"label": "B", "body": "By contrast,"},
    {"label": "C", "body": "For instance,"},
    {"label": "D", "body": "To repeat,"}
  ]'::jsonb,
  'C', 'Why C is correct: The first sentence says that tiny changes do not spoil a stamp. The second shows one such change, trimmed edges. "For instance" introduces an example.

Why the others are wrong
A: "That being said" marks a contrast, but the example supports the rule.
B: "By contrast" does not fit for the same reason. The contrast comes later, with "however."
D: The sentence gives a new detail and does not repeat the first one.',
  'published', 'transitions');

-- Q82 · Mule deer
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q82', 'expression_of_ideas',
  'While monitoring migratory mule deer in the Wyoming desert, researchers from the United States Geological Survey observed that deer will reach key sites at the same time regardless of whether the deer start early, late, or at the expected time in the migration season, with late-starting deer speeding up their pace and early-starting deer slowing theirs. ______ start time does not meaningfully determine a mule deer''s date of arrival.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 32s on average; the middle half of correct answers take 23s to 45s.',
  '[
    {"label": "A", "body": "Furthermore,"},
    {"label": "B", "body": "Meanwhile,"},
    {"label": "C", "body": "In contrast,"},
    {"label": "D", "body": "In short,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence describes the study at length. The last sentence gives its main point in a few words. "In short" introduces a brief summary.

Why the others are wrong
A: "Furthermore" adds a new point, but the last sentence sums up the same one.
B: "Meanwhile" means "at the same time," which is not the link here.
C: The last sentence agrees with the finding, so there is no contrast.',
  'published', 'transitions');

-- Q83 · Paid journalism
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q83', 'expression_of_ideas',
  'Media and communications specialists Neil Thurman and Bartosz Wilczek have investigated the mechanisms behind paid digital journalism. Many otherwise conscientious and engaged readers, the researchers found, are simply unaware of revenue declines at media outlets. ______ simply alerting these readers to the revenue drops and to the possibility that quality informative or investigative journalism will be compromised could lead to donations.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 81% of its users answer it correctly, in 40s on average; the middle half of correct answers take 25s to 62s.',
  '[
    {"label": "A", "body": "Nonetheless,"},
    {"label": "B", "body": "Therefore,"},
    {"label": "C", "body": "Similarly,"},
    {"label": "D", "body": "Secondly,"}
  ]'::jsonb,
  'B', 'Why B is correct: Readers do not know that news outlets are losing money. It follows that telling them could lead to donations. "Therefore" marks this conclusion.

Why the others are wrong
A: The second idea follows from the first and does not go against it.
C: The two ideas are cause and effect, not two matching facts.
D: "Secondly" continues a list, and there is no list.',
  'published', 'transitions');

-- Q84 · Rope
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q84', 'expression_of_ideas',
  'In the cinematic technique known as a tracking shot, a single camera follows a character''s movements for an extended, uninterrupted period. This is a difficult technique to sustain, in part because a true tracking shot must follow a single unbroken "take" of a scene. ______ one of the few films formatted to seem like a single tracking shot, Alfred Hitchcock''s Rope (1948), is really ten tracking shots spliced together to create the illusion of continuity.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 37s on average; the middle half of correct answers take 25s to 56s.',
  '[
    {"label": "A", "body": "Rather,"},
    {"label": "B", "body": "Nonetheless,"},
    {"label": "C", "body": "In fact,"},
    {"label": "D", "body": "To some extent,"}
  ]'::jsonb,
  'C', 'Why C is correct: The passage says that a long tracking shot is hard to sustain. Even a film famous for seeming to have one is really ten shots. "In fact" introduces this strong support.

Why the others are wrong
A: "Rather" replaces an idea that was rejected, and nothing was rejected.
B: Rope supports the point about difficulty, so there is no contrast.
D: "To some extent" weakens a claim, but the example makes the claim stronger.',
  'published', 'transitions');

-- Q85 · Sea toads
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q85', 'expression_of_ideas',
  'Fish species known as sea toads or coffinfish can be found on the ocean floor, at depths of nearly two miles below the surface. ______ these fish propel themselves by pushing their paddle-like fins against rocks and gravel, appearing to "walk" along the bottom of the sea.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 71% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 34s.',
  '[
    {"label": "A", "body": "For contrast,"},
    {"label": "B", "body": "That being said,"},
    {"label": "C", "body": "By comparison,"},
    {"label": "D", "body": "There,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence names a place, the ocean floor. The second says what the fish do in that place. "There" links the two.

Why the others are wrong
A: No contrast is made between the two sentences.
B: "That being said" also marks a contrast, which does not fit.
C: The sentence is about the same fish, and nothing is being compared.',
  'published', 'transitions');

-- Q86 · Stonehenge
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q86', 'expression_of_ideas',
  'It seems natural to assume that Stonehenge—the iconic ancient site in Wiltshire, England—was constructed in a single stage based on a coherent plan. ______ Stonehenge was built gradually, over five stages that extended from 3000 to 1520 BCE.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 76% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 35s.',
  '[
    {"label": "A", "body": "There,"},
    {"label": "B", "body": "Consequently,"},
    {"label": "C", "body": "Actually,"},
    {"label": "D", "body": "In other words,"}
  ]'::jsonb,
  'C', 'Why C is correct: People assume that Stonehenge was built all at once, but it was built in stages. "Actually" corrects the mistaken idea.

Why the others are wrong
A: "There" would only point to the place, but the passage needs to correct an assumption.
B: The slow building was not a result of the assumption.
D: The second sentence says the opposite of the first and does not restate it.',
  'published', 'transitions');

-- Q87 · Pineapples
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q87', 'expression_of_ideas',
  'Up to the first decades of the 1800s, pineapples were valuable commodities in Europe, due in part to the difficulty of importing well-preserved pineapples from warm regions of North and South America. ______ pineapples successfully grown in Europe itself were rare enough to be valued at 8,000 to 14,000 dollars in today''s money.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 32s on average; the middle half of correct answers take 21s to 50s.',
  '[
    {"label": "A", "body": "In comparison,"},
    {"label": "B", "body": "More broadly,"},
    {"label": "C", "body": "Subsequently,"},
    {"label": "D", "body": "In fact,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence says that pineapples were valuable. The second gives striking prices to prove it. "In fact" introduces this support.

Why the others are wrong
A: The second sentence backs up the first and does not set up a comparison.
B: Exact prices are narrower than the first claim, not broader.
C: "Subsequently" means "later," but both sentences describe the same period.',
  'published', 'transitions');

-- Q88 · Fantasy solar system
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q88', 'expression_of_ideas',
  'Around 2014, astronomer Sean Raymond proposed a "fantasy" solar system with 36 Earth-like planets in its habitable zone. ______ such a configuration of carefully synchronized planets is unlikely to ever exist. Still, in its own whimsical way, Raymond''s model provokes bold ideas about the limits of planetary formation.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 23s on average; the middle half of correct answers take 14s to 39s.',
  '[
    {"label": "A", "body": "In conclusion,"},
    {"label": "B", "body": "For instance,"},
    {"label": "C", "body": "Rather,"},
    {"label": "D", "body": "In reality,"}
  ]'::jsonb,
  'D', 'Why D is correct: The model is a "fantasy," and such a system is unlikely to exist. "In reality" marks the move from the imagined to the real.

Why the others are wrong
A: The passage goes on after this sentence, so it is not a conclusion.
B: The sentence judges the model and does not give an example of it.
C: "Rather" replaces a rejected idea, but the first sentence only describes the model.',
  'published', 'transitions');

-- Q89 · Sisters with Transistors
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q89', 'expression_of_ideas',
  'Director Lisa Rovner could have focused on only a few realms of musical expression in Sisters with Transistors, her 2020 documentary surveying the role of women in electronic music. ______ she decided to span genres, formats, and media, profiling everyone from theremin player Clara Rockmore to composer Wendy Carlos, who contributed electronic music to the film scores of The Shining and A Clockwork Orange.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 74% of its users answer it correctly, in 29s on average; the middle half of correct answers take 18s to 46s.',
  '[
    {"label": "A", "body": "More broadly,"},
    {"label": "B", "body": "Indeed,"},
    {"label": "C", "body": "To that end,"},
    {"label": "D", "body": "Instead,"}
  ]'::jsonb,
  'D', 'Why D is correct: Rovner could have kept to a few areas, but she covered many. "Instead" shows the choice that she made in place of the other.

Why the others are wrong
A: "More broadly" widens a claim, but here one option replaces another.
B: "Indeed" makes the first point stronger, but the second sentence goes the other way.
C: "To that end" introduces a step toward a goal, but a narrow focus was not her goal.',
  'published', 'transitions');

-- Q90 · STOMP
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q90', 'expression_of_ideas',
  'STOMP, a musical showcase that premiered in 1991, incorporates brooms, boxes, trashcan lids, and other everyday objects into fast-paced, physically intense percussion routines.

______ the show faces limitations: regular performers must rest frequently, and finding a rehearsal space in an area where noise will not disturb people nearby is another obstacle.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 58% of its users answer it correctly, in 37s on average; the middle half of correct answers take 22s to 59s.',
  '[
    {"label": "A", "body": "Still, as a result of its longevity,"},
    {"label": "B", "body": "Naturally, with this format,"},
    {"label": "C", "body": "In fact, due to this formlessness,"},
    {"label": "D", "body": "However, in rare cases,"}
  ]'::jsonb,
  'B', 'Why B is correct: The show is fast, physical, and loud. Tired performers and noise problems are to be expected from a show like this. "Naturally, with this format" makes that link.

Why the others are wrong
A: The passage does not say that the limits come from the show''s long run.
C: The routines are planned percussion, so the show is not formless.
D: Performers rest "frequently," so the limits are not rare.',
  'published', 'transitions');

-- Q91 · Octopus pain
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q91', 'expression_of_ideas',
  'In a series of experiments reviewed by Alexandra Schnell and colleagues, octopuses, crabs, and other sea creatures were subjected to stimuli known to induce mild pain in mammals. Octopuses in particular exhibited sensitive responses and critical thinking: these intelligent cephalopods learned to quickly withdraw from harmful scenarios and, ______ to seek out ways to alleviate any harmful effects already incurred.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 80% of its users answer it correctly, in 35s on average; the middle half of correct answers take 24s to 53s.',
  '[
    {"label": "A", "body": "before then,"},
    {"label": "B", "body": "regardless,"},
    {"label": "C", "body": "moreover,"},
    {"label": "D", "body": "for this reason,"}
  ]'::jsonb,
  'C', 'Why C is correct: The octopuses did two things: they left harmful situations and looked for ways to ease the harm. "Moreover" adds the second to the first.

Why the others are wrong
A: Easing harm that has already happened cannot come before leaving it.
B: "Regardless" drops the first point, but the two actions support each other.
D: Looking for relief is a second sign of skill, not a result of leaving.',
  'published', 'transitions');

-- Q92 · Third spaces
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q92', 'expression_of_ideas',
  'The idea of "third spaces"—welcoming social venues distinct from work and home—has recently stimulated enormous interest. ______ the concept is not new: sociologist Ray Oldenburg pioneered the discussion of "third spaces" in his 1989 book The Great Good Place.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 36s.',
  '[
    {"label": "A", "body": "Nonetheless,"},
    {"label": "B", "body": "In addition,"},
    {"label": "C", "body": "Next,"},
    {"label": "D", "body": "Furthermore,"}
  ]'::jsonb,
  'A', 'Why A is correct: Interest in third spaces is recent, but the idea dates from 1989. "Nonetheless" marks this contrast.

Why the others are wrong
B: "In addition" adds a similar point, but the second point goes against the first.
C: "Next" shows a later step, but 1989 is earlier.
D: "Furthermore" also adds a similar point, which does not fit.',
  'published', 'transitions');

-- Q93 · Gerda Taro
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q93', 'expression_of_ideas',
  'Remarkably talented at capturing scenes of unpretentious emotion, photojournalist Gerda Taro provided astute coverage of the daily realities of the Spanish Civil War. Many of her images were almost lost to history after her untimely death in 1937; ______ Csiki Weisz, who ran Robert Capa''s darkroom, rescued hundreds of Taro''s negatives, preserving her legacy.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 94% of its users answer it correctly, in 28s on average; the middle half of correct answers take 19s to 44s.',
  '[
    {"label": "A", "body": "as previously explained,"},
    {"label": "B", "body": "fortunately,"},
    {"label": "C", "body": "in other words,"},
    {"label": "D", "body": "likewise,"}
  ]'::jsonb,
  'B', 'Why B is correct: Taro''s images were almost lost, but her negatives were saved. That is good news, so "fortunately" fits.

Why the others are wrong
A: The rescue has not been explained earlier in the passage.
C: Saving the images is the opposite of losing them, so it is not a restatement.
D: "Likewise" joins two matching ideas, but these two are opposites.',
  'published', 'transitions');

-- Q94 · Quantum biology
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q94', 'expression_of_ideas',
  'Quantum biology borrows concepts from quantum physics, the study of extremely small particles and their anomalous behavior, in multiple respects. As quantum biologist Clarice Aiello explains, her field is dedicated to minuscule cellular and organic units. ______ she explains, quantum biologists are interested in how phenomena in classic quantum physics affect minute biological processes, such as the replication of DNA.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 86% of its users answer it correctly, in 31s on average; the middle half of correct answers take 21s to 49s.',
  '[
    {"label": "A", "body": "Moreover,"},
    {"label": "B", "body": "Regardless,"},
    {"label": "C", "body": "Increasingly,"},
    {"label": "D", "body": "Finally,"}
  ]'::jsonb,
  'A', 'Why A is correct: Aiello makes one point about the field and then adds another. "Moreover" introduces the added point.

Why the others are wrong
B: "Regardless" drops the first point, but the second one builds on it.
C: "Increasingly" describes growth over time, which the passage does not mention.
D: "Finally" ends a longer list, but there are only two points.',
  'published', 'transitions');

-- Q95 · Paywalls
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q95', 'expression_of_ideas',
  'Jason Schmitt, a Clarkson University professor, has argued that the liabilities of charging readers to access specialist-produced research extend beyond the obvious detriments to intellectual exchange. For Schmitt, paywalling research indeed drives away interested yet cost-averse readers; ______ paywalls enrich publishers at the expense of universities, which divert funding from actual research in order to remove paywalls for students.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 39% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 83s.',
  '[
    {"label": "A", "body": "in consequence,"},
    {"label": "B", "body": "regardless,"},
    {"label": "C", "body": "in other words,"},
    {"label": "D", "body": "moreover,"}
  ]'::jsonb,
  'D', 'Why D is correct: Schmitt names two problems with paywalls: they drive readers away, and they take money from universities. "Moreover" adds the second problem.

Why the others are wrong
A: The cost to universities is not a result of losing readers.
B: "Regardless" drops the first point, but both points support his view.
C: The second problem is new and does not restate the first.',
  'published', 'transitions');

-- Q96 · Wide Sargasso Sea
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q96', 'expression_of_ideas',
  'Jean Rhys''s Wide Sargasso Sea employs two main narrators, each of whom depicts events that transpire in Jamaica, Dominica, and England during the 1830s and 1840s. ______ the novel presents events from the perspective of Antoinette Cosway, who grows up in the Caribbean. Rhys''s narration then switches over to Antoinette''s husband, who hails from Europe.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 30s on average; the middle half of correct answers take 19s to 49s.',
  '[
    {"label": "A", "body": "Initially,"},
    {"label": "B", "body": "Nevertheless,"},
    {"label": "C", "body": "Likewise,"},
    {"label": "D", "body": "Alternately,"}
  ]'::jsonb,
  'A', 'Why A is correct: The novel begins with Antoinette''s voice and then "switches over" to her husband''s. "Initially" marks the first stage.

Why the others are wrong
B: The sentence explains the two narrators and does not go against that idea.
C: "Likewise" needs an earlier example to match, and Antoinette is the first.
D: "Alternately" needs an earlier option, but none has been given yet.',
  'published', 'transitions');

-- Q97 · Climate refugia
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q97', 'expression_of_ideas',
  'Environmental scientists Toni Lyn Morelli and Diana Stralberg study "climate change refugia," places where the effects of rising global temperatures are less pronounced—for instance, specific meadows in the Sierra Nevada mountain range. ______ Belding''s ground squirrel—a species often threatened by habitat loss—thrives in conditions offered by "refugia."',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 70% of its users answer it correctly, in 33s on average; the middle half of correct answers take 21s to 55s.',
  '[
    {"label": "A", "body": "Nevertheless,"},
    {"label": "B", "body": "From then on,"},
    {"label": "C", "body": "In any case,"},
    {"label": "D", "body": "There,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence names a place, mountain meadows. The second says which animal thrives in it. "There" links the two.

Why the others are wrong
A: The squirrel''s success is what we expect from a safe place, so there is no contrast.
B: "From then on" is about time, and no starting time is given.
C: "In any case" drops the first point, but the second depends on it.',
  'published', 'transitions');

-- Q98 · Giant Pacific octopus
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q98', 'expression_of_ideas',
  'The nervous system of the giant Pacific octopus (Enteroctopus dofleini) has a fascinating structure. ______ this animal possesses a central brain and eight secondary "brains" that govern the movements of its limbs, presenting a contrast to the nervous systems of many other animals.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 94% of its users answer it correctly, in 15s on average; the middle half of correct answers take 10s to 26s.',
  '[
    {"label": "A", "body": "Specifically,"},
    {"label": "B", "body": "In conclusion,"},
    {"label": "C", "body": "Regardless,"},
    {"label": "D", "body": "Later on,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first sentence says that the nervous system is fascinating. The second gives the details: one brain and eight more. "Specifically" introduces details.

Why the others are wrong
B: The second sentence describes the animal and does not end an argument.
C: "Regardless" drops the first point, but the second explains it.
D: "Later on" is about time, which does not matter here.',
  'published', 'transitions');

-- Q99 · Older weightlifters
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q99', 'expression_of_ideas',
  'Media stories of older men performing amazing weightlifting feats have given rise to the idea that men''s bodies become stronger with age, yet, writing on the website The Conversation, professors Philip Atherton and Daniel Wilkinson of the University of Nottingham argue that such accounts are anomalies. ______ they cite the case of 96-year-old weightlifter Charles Eugster, whose remarkable physical condition is an exception to the tendency of men''s bodies to lose strength beyond the age of 40.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 28s on average; the middle half of correct answers take 18s to 45s.',
  '[
    {"label": "A", "body": "Finally,"},
    {"label": "B", "body": "Increasingly,"},
    {"label": "C", "body": "Normally,"},
    {"label": "D", "body": "Specifically,"}
  ]'::jsonb,
  'D', 'Why D is correct: The authors say that such accounts are rare exceptions. They then point to one man''s case. "Specifically" moves from the claim to a detail.

Why the others are wrong
A: "Finally" ends a list, and there is no list.
B: "Increasingly" describes growth over time, which does not fit one case.
C: Eugster''s strength is an exception, so it is not what "normally" happens.',
  'published', 'transitions');

-- Q100 · Italian cities
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q100', 'expression_of_ideas',
  'What explains the relative homogeneity of architectural style within a single Italian city? In the past, a powerful Renaissance family would undertake a building initiative that regularized a given city''s building style. More recent adjustments are also crucial: ______ Italian cities maintain rigorous preservation programs to maintain large numbers of edifices.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 76% of its users answer it correctly, in 35s on average; the middle half of correct answers take 22s to 55s.',
  '[
    {"label": "A", "body": "by analogy,"},
    {"label": "B", "body": "nonetheless,"},
    {"label": "C", "body": "at present,"},
    {"label": "D", "body": "instead,"}
  ]'::jsonb,
  'C', 'Why C is correct: The passage moves from the past to "more recent" changes. "At present" matches this move to today.

Why the others are wrong
A: "By analogy" compares two things that are alike, but this is a second reason.
B: The programs also explain the matching style, so there is no contrast.
D: The programs add to the earlier cause and do not replace it.',
  'published', 'transitions');

-- Q101 · Oxygen molecules
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q101', 'expression_of_ideas',
  'Some of the most prevalent substances in our atmosphere exist not in free-floating atoms but in the form of bonded molecules. ______ Earth-bound oxygen forms molecules that are both diatomic (made up of two atoms) and homoatomic (made up of a single type of atom) because it is too unstable to exist in large quantities of uncoupled atoms.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 72% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 48s.',
  '[
    {"label": "A", "body": "Nevertheless,"},
    {"label": "B", "body": "In addition,"},
    {"label": "C", "body": "In particular,"},
    {"label": "D", "body": "By contrast,"}
  ]'::jsonb,
  'C', 'Why C is correct: The first sentence is about common substances in general. The second looks at one of them, oxygen. "In particular" marks this move.

Why the others are wrong
A: Oxygen fits the general statement, so there is no contrast.
B: Oxygen is an example of the first point, not a separate point.
D: "By contrast" does not fit, since oxygen is one of the bonded molecules described.',
  'published', 'transitions');

-- Q102 · Kurosawa
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q102', 'expression_of_ideas',
  'Akira Kurosawa''s 1950 film Rashomon transports its viewers to a time of lawlessness in ancient Japan, using frequent close-ups and pounding music in a manner that verges on melodrama. Two years later, Kurosawa released Ikiru, a drama that, ______ quietly conveys the everyday disappointments of a middle-class, middle-aged man as he contemplates the direction of his life.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 58% of its users answer it correctly, in 28s on average; the middle half of correct answers take 16s to 49s.',
  '[
    {"label": "A", "body": "likewise,"},
    {"label": "B", "body": "furthermore,"},
    {"label": "C", "body": "in contrast,"},
    {"label": "D", "body": "in other words,"}
  ]'::jsonb,
  'C', 'Why C is correct: Rashomon is loud and dramatic, while Ikiru is quiet and everyday. "In contrast" marks the difference.

Why the others are wrong
A: "Likewise" would mean that the two films are alike.
B: "Furthermore" adds a similar point, but the films differ.
D: Ikiru is a different film, not a restatement of the first.',
  'published', 'transitions');

-- Q103 · Violin tuning
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q103', 'expression_of_ideas',
  'Tuning an instrument like a violin requires a few steps. ______ use a tuning fork or other instrument to adjust a single string based on a reference note. Then, coordinate the tuning of the other strings by playing two notes at a time.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 95% of its users answer it correctly, in 18s on average; the middle half of correct answers take 11s to 33s.',
  '[
    {"label": "A", "body": "Next,"},
    {"label": "B", "body": "In the end,"},
    {"label": "C", "body": "To begin,"},
    {"label": "D", "body": "By way of contrast,"}
  ]'::jsonb,
  'C', 'Why C is correct: The passage lists the steps in order, and this is the first one. "Then" comes in the next sentence. "To begin" fits.

Why the others are wrong
A: "Next" needs an earlier step, and there is none.
B: "In the end" marks the last step, but another step follows.
D: The step explains how to tune and does not contrast with anything.',
  'published', 'transitions');

-- Q104 · Mowing
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q104', 'expression_of_ideas',
  'Mowing a lawn seems like a necessity for many homeowners. ______ not mowing a lawn can be beneficial. As explained by ecological scientist Alexandra Contosta, leaving some areas unmowed or infrequently mowed allows important pollinators such as bees to thrive.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 82% of its users answer it correctly, in 17s on average; the middle half of correct answers take 11s to 27s.',
  '[
    {"label": "A", "body": "In addition,"},
    {"label": "B", "body": "As a result,"},
    {"label": "C", "body": "Still,"},
    {"label": "D", "body": "What''s more,"}
  ]'::jsonb,
  'C', 'Why C is correct: Mowing seems necessary, but not mowing can help. "Still" marks this contrast.

Why the others are wrong
A: "In addition" adds a similar point, but the second point goes the other way.
B: The benefit of not mowing does not result from people''s belief in mowing.
D: "What''s more" also adds a similar point, which does not fit.',
  'published', 'transitions');

-- Q105 · Elizabeth Costello
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q105', 'expression_of_ideas',
  'Naming a work of fiction after its principal character was a common practice in the eighteenth and nineteenth centuries but has become a rare convention in the present day. ______ there are fairly recent examples of this practice, such as J.M. Coetzee''s 2003 novel Elizabeth Costello.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 68% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 37s.',
  '[
    {"label": "A", "body": "However,"},
    {"label": "B", "body": "In addition,"},
    {"label": "C", "body": "By analogy,"},
    {"label": "D", "body": "Until then,"}
  ]'::jsonb,
  'A', 'Why A is correct: The practice is rare today, but recent examples exist. "However" marks this contrast.

Why the others are wrong
B: "In addition" adds a similar point, but the examples go against "rare."
C: "By analogy" compares two things that are alike, which the passage does not do.
D: "Until then" needs a point in time to refer to, and it would not fit "there are."',
  'published', 'transitions');

-- Q106 · Nocturnal insects
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q106', 'expression_of_ideas',
  'Nocturnal insects enjoy special advantages for a variety of reasons. Predators that may be active during the day could be more likely to be sleeping at night. ______ as Cristen Hemingway Jaynes notes, some insects feed upon plants that bloom at night.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 55% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 46s.',
  '[
    {"label": "A", "body": "In addition,"},
    {"label": "B", "body": "Contrastingly,"},
    {"label": "C", "body": "In summary,"},
    {"label": "D", "body": "That being said,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first advantage is that hunters may be asleep. The second is that some plants bloom at night. "In addition" adds the second.

Why the others are wrong
B: Both facts are advantages, so there is no contrast.
C: The sentence gives a new advantage and does not sum up.
D: "That being said" also marks a contrast, which does not fit.',
  'published', 'transitions');

-- Q107 · Architects and fashion
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q107', 'expression_of_ideas',
  'Several famous architects have collaborated with fashion brands. For instance, architect Ma Yansong contributed his sense of form to a line of Fendi handbags. ______ architect Oki Sato designed various items in partnership with the brand Louis Vuitton.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 20s on average; the middle half of correct answers take 13s to 32s.',
  '[
    {"label": "A", "body": "In other words,"},
    {"label": "B", "body": "In particular,"},
    {"label": "C", "body": "Regardless,"},
    {"label": "D", "body": "Similarly,"}
  ]'::jsonb,
  'D', 'Why D is correct: Ma Yansong worked with one fashion brand, and Oki Sato worked with another. "Similarly" joins the two matching examples.

Why the others are wrong
A: The second example is about a different person and does not restate the first.
B: Oki Sato''s work is not a detail of Ma Yansong''s work.
C: "Regardless" drops the first point, but both examples support the same idea.',
  'published', 'transitions');

-- Q108 · Cruz Foam
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q108', 'expression_of_ideas',
  'Engineer John Felts co-founded the sustainable materials company Cruz Foam to create quality alternatives to single-use plastics. So far, the company''s signature invention is a packing foam that incorporates discarded shrimp shells. The choice seems strange; ______ shrimp shells biodegrade easily and are rich in chitin, a polymer that gives packing foam necessary strength and structure.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 80% of its users answer it correctly, in 30s on average; the middle half of correct answers take 20s to 48s.',
  '[
    {"label": "A", "body": "in addition,"},
    {"label": "B", "body": "hence,"},
    {"label": "C", "body": "however,"},
    {"label": "D", "body": "increasingly,"}
  ]'::jsonb,
  'C', 'Why C is correct: Shrimp shells seem a strange choice, but there are good reasons for it. "However" marks this contrast.

Why the others are wrong
A: "In addition" adds a similar point, but the reasons go against "strange."
B: The shells'' useful qualities are not a result of the choice seeming strange.
D: "Increasingly" describes growth over time, which the passage does not mention.',
  'published', 'transitions');

-- Q109 · Schottische
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q109', 'expression_of_ideas',
  'Hailing from Bohemia (a region mostly consisting of territory in the modern Czech Republic), the dance known as the Schottische requires its participants to complete a pattern of steps and hops. ______ this dynamism explains some of the Schottische''s adaptability to other dance traditions—such as US-based jazz—reliant on successions of lively movements.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 68% of its users answer it correctly, in 31s on average; the middle half of correct answers take 20s to 49s.',
  '[
    {"label": "A", "body": "All the same,"},
    {"label": "B", "body": "Ultimately,"},
    {"label": "C", "body": "Nonetheless,"},
    {"label": "D", "body": "Separately,"}
  ]'::jsonb,
  'B', 'Why B is correct: The passage describes the lively steps and then draws out what they lead to: the dance mixes well with others. "Ultimately" introduces this final point.

Why the others are wrong
A: "All the same" marks a contrast, but the second sentence builds on the first.
C: "Nonetheless" also marks a contrast, which does not fit.
D: "Separately" starts an unrelated point, but "this dynamism" refers back to the steps.',
  'published', 'transitions');

-- Q110 · Locke
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q110', 'expression_of_ideas',
  'For the Enlightenment philosopher John Locke, the mind of an infant could be understood as a tabula rasa ("blank slate") awaiting basic information. ______ under Locke''s conception of knowledge and experience, a child''s identity would be formed largely through guidance absorbed over time and would be free of any influences independent of these inputs.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 28s on average; the middle half of correct answers take 17s to 47s.',
  '[
    {"label": "A", "body": "Hence,"},
    {"label": "B", "body": "Before then,"},
    {"label": "C", "body": "In summary,"},
    {"label": "D", "body": "By way of contradiction,"}
  ]'::jsonb,
  'A', 'Why A is correct: If the mind starts blank, then a child''s identity must come from what is learned. "Hence" marks this conclusion.

Why the others are wrong
B: "Before then" is about time, but the passage explains a line of reasoning.
C: The sentence draws out a further idea and does not just repeat the first.
D: The second sentence follows from the first and does not contradict it.',
  'published', 'transitions');

-- Q111 · Nielsen
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q111', 'expression_of_ideas',
  'To spur higher rates of participation in its surveys, the media and television assessment company Nielsen often sends prospective participants direct monetary incentives. Mailed Nielsen survey forms often include a few dollars in cash. ______ recipients who feel that this money is sufficient compensation for their time are more likely to complete the survey.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 34s on average; the middle half of correct answers take 22s to 55s.',
  '[
    {"label": "A", "body": "In other words,"},
    {"label": "B", "body": "On the contrary,"},
    {"label": "C", "body": "Accordingly,"},
    {"label": "D", "body": "Nonetheless,"}
  ]'::jsonb,
  'C', 'Why C is correct: Nielsen sends money, and so people who find it enough are more likely to answer. "Accordingly" marks this result.

Why the others are wrong
A: The sentence gives the effect of the money and does not restate that it is sent.
B: The effect is what Nielsen hopes for, so nothing is opposite.
D: "Nonetheless" marks a contrast, which does not fit.',
  'published', 'transitions');

-- Q112 · Redwood stumps
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q112', 'expression_of_ideas',
  'Several massive, centuries-old redwood trees were cut down in northern California in the early 1900s. ______ the stumps of 23 of these trees have furnished earth and environmental scientists with useful evidence. In 2022, researchers from the United States Geological Survey investigated these gigantic tree stumps to better understand a 1906 earthquake that impacted several of the redwoods.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 71% of its users answer it correctly, in 26s on average; the middle half of correct answers take 14s to 46s.',
  '[
    {"label": "A", "body": "Before then,"},
    {"label": "B", "body": "More recently,"},
    {"label": "C", "body": "Similarly,"},
    {"label": "D", "body": "For example,"}
  ]'::jsonb,
  'B', 'Why B is correct: The trees were cut in the early 1900s, and the stumps were studied in 2022. "More recently" marks this move forward in time.

Why the others are wrong
A: The study came after the cutting, not before.
C: Cutting trees and studying stumps are not similar events.
D: The study is not an example of cutting down trees.',
  'published', 'transitions');

-- Q113 · Kongo and Igbo
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q113', 'expression_of_ideas',
  'Historically, some African civilizations such as the Kongo Kingdom (about 1390-1914) revolved around hereditary heads of state and centralized government. However, sophisticated political structures also developed from less hierarchical approaches. The Igbo clans of West Africa represent one instance of a loose federation; ______ the landlocked villages of the Congo Basin represented a decentralized model very different from the seaside Kongo Kingdom''s.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 37% of its users answer it correctly, in 43s on average; the middle half of correct answers take 29s to 66s.',
  '[
    {"label": "A", "body": "by contrast,"},
    {"label": "B", "body": "for example,"},
    {"label": "C", "body": "similarly,"},
    {"label": "D", "body": "as a result,"}
  ]'::jsonb,
  'C', 'Why C is correct: The Igbo clans are one case of a less central system, and the Congo Basin villages are another. "Similarly" joins the two.

Why the others are wrong
A: The villages contrast with the Kongo Kingdom, but the link here is to the Igbo clans, which they resemble.
B: The villages are not an example of the Igbo clans.
D: Nothing says that one system caused the other.',
  'published', 'transitions');

-- Q114 · Big Bounce
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q114', 'expression_of_ideas',
  'Recently, physicists have been intrigued by a theory known as the "Big Bounce," which indicates that the universe emerged in a five-dimensional space and that time has no single origin. ______ the older theory of the "Big Bang" remains more popular among these experts.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 23s on average; the middle half of correct answers take 15s to 38s.',
  '[
    {"label": "A", "body": "Even so,"},
    {"label": "B", "body": "Consequently,"},
    {"label": "C", "body": "In other words,"},
    {"label": "D", "body": "Likewise,"}
  ]'::jsonb,
  'A', 'Why A is correct: The new theory has drawn interest, but the older one is still more popular. "Even so" marks this contrast.

Why the others are wrong
B: The older theory''s popularity is not a result of interest in the new one.
C: The second sentence is about a different theory and does not restate the first.
D: "Likewise" joins two matching points, but these two pull in opposite directions.',
  'published', 'transitions');

-- Q115 · Harrison Bergeron
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q115', 'expression_of_ideas',
  'Equality has frequently been construed as a fundamental principle of justice and progress. ______ Kurt Vonnegut''s futuristic satire "Harrison Bergeron" imagines how pursuing equality—in a corrupted form—can cause suffering.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 72% of its users answer it correctly, in 22s on average; the middle half of correct answers take 15s to 36s.',
  '[
    {"label": "A", "body": "However,"},
    {"label": "B", "body": "Similarly,"},
    {"label": "C", "body": "For instance,"},
    {"label": "D", "body": "Likewise,"}
  ]'::jsonb,
  'A', 'Why A is correct: Equality is usually seen as good, but Vonnegut''s story shows it causing harm. "However" marks this contrast.

Why the others are wrong
B: "Similarly" would mean that the story agrees with the usual view.
C: The story goes against the usual view, so it is not an example of it.
D: "Likewise" also joins matching ideas, which does not fit.',
  'published', 'transitions');

-- Q116 · Nuragic people
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q116', 'expression_of_ideas',
  'The Italian island of Sardinia was once inhabited by the Nuragic people, whose civilization flourished around 1800 B.C.E. This group did not leave written records of any sort. Historians, ______ have an abundance of other evidence concerning Nuragic customs, culture, and architecture, from the meticulously detailed metal figurines that Nuragic artisans crafted to the Nuragic stone structures that dot Sardinia''s landscape today.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 24s on average; the middle half of correct answers take 16s to 39s.',
  '[
    {"label": "A", "body": "then,"},
    {"label": "B", "body": "likewise,"},
    {"label": "C", "body": "though,"},
    {"label": "D", "body": "lastly,"}
  ]'::jsonb,
  'C', 'Why C is correct: The Nuragic people left no writing, but they left plenty of other evidence. "Though" marks this contrast.

Why the others are wrong
A: "Then" shows a next step or a result, which does not fit.
B: "Likewise" joins matching points, but having evidence is the opposite of lacking it.
D: "Lastly" ends a list, and there is no list.',
  'published', 'transitions');

-- Q117 · Neoclassical architecture
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q117', 'expression_of_ideas',
  'Neoclassical architecture in the early US represents a broad-based movement but is associated with a few major innovators. Perhaps most famously, president Thomas Jefferson designed significant Neoclassical works. ______ churches, houses, and assembly halls by architect Benjamin Henry Latrobe—who collaborated with Jefferson—also played a guiding role.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 30s on average; the middle half of correct answers take 19s to 48s.',
  '[
    {"label": "A", "body": "More plausibly,"},
    {"label": "B", "body": "In other words,"},
    {"label": "C", "body": "For instance,"},
    {"label": "D", "body": "In addition,"}
  ]'::jsonb,
  'D', 'Why D is correct: The passage names one innovator, Jefferson, and then another, Latrobe, who "also" played a part. "In addition" adds the second.

Why the others are wrong
A: "More plausibly" replaces a doubtful claim, but Jefferson''s role is not in doubt.
B: Latrobe''s work is new information and does not restate Jefferson''s.
C: Latrobe''s buildings are not an example of Jefferson''s designs.',
  'published', 'transitions');

-- Q118 · Better Call Saul
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q118', 'expression_of_ideas',
  'Some television shows use black-and-white footage for a character''s memories and color footage for recent events in a character''s life. ______ the award-winning drama Better Call Saul portrays its protagonist''s memories in color and his more recent conflicts in black-and-white.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 74% of its users answer it correctly, in 22s on average; the middle half of correct answers take 15s to 35s.',
  '[
    {"label": "A", "body": "By contrast,"},
    {"label": "B", "body": "Therefore,"},
    {"label": "C", "body": "Additionally,"},
    {"label": "D", "body": "Next,"}
  ]'::jsonb,
  'A', 'Why A is correct: Some shows use black-and-white for memories. This one does the opposite. "By contrast" marks the difference.

Why the others are wrong
B: The show''s choice is not a result of what other shows do.
C: "Additionally" adds a similar point, but this show reverses the pattern.
D: "Next" shows order, and no order is given.',
  'published', 'transitions');

-- Q119 · P-3 Orion
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q119', 'expression_of_ideas',
  'Aeronautic technologies have evolved considerably over the past fifty years. ______ several of the technologies that surveillance planes use to detect submersibles have changed relatively little. One such plane, the P-3 Orion, entered service in 1962 and to this day continues to spot underwater objects in high-stakes scenarios.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 35s.',
  '[
    {"label": "A", "body": "Additionally,"},
    {"label": "B", "body": "Still,"},
    {"label": "C", "body": "Furthermore,"},
    {"label": "D", "body": "Before then,"}
  ]'::jsonb,
  'B', 'Why B is correct: Aircraft technology has changed a lot, but some of it has changed little. "Still" marks this contrast.

Why the others are wrong
A: "Additionally" adds a similar point, but the second point goes the other way.
C: "Furthermore" also adds a similar point, which does not fit.
D: "Before then" is about an earlier time, but both sentences cover the same period.',
  'published', 'transitions');

-- Q120 · IceCube
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q120', 'expression_of_ideas',
  'Rather than detecting visible light signatures, the IceCube Observatory specializes in detecting neutrinos, interstellar particles that are normally invisible but that can help scientists to produce images of galaxies and nebulae. The Observatory is situated at the South Pole; ______ the Observatory''s array of neutrino-detecting sensors runs underneath the solid ice of the terrain.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 87% of its users answer it correctly, in 27s on average; the middle half of correct answers take 18s to 45s.',
  '[
    {"label": "A", "body": "there,"},
    {"label": "B", "body": "granted,"},
    {"label": "C", "body": "conversely,"},
    {"label": "D", "body": "nevertheless,"}
  ]'::jsonb,
  'A', 'Why A is correct: The first part names a place, the South Pole. The second says what is under the ice in that place. "There" links the two.

Why the others are wrong
B: "Granted" admits a point on the other side, but no argument is being made.
C: "Conversely" introduces an opposite, and nothing is opposite here.
D: Sensors under the ice are what we expect at the South Pole, so there is no contrast.',
  'published', 'transitions');

-- Q121 · Polynesian contact
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q121', 'expression_of_ideas',
  'Scholars have cited the exchange of specific types of goods to support the theory that Polynesian explorers reached South America before Spanish and Portuguese explorers did. Excavations of Polynesian settlements have revealed the remains of sweet potatoes, which were likely imported from the Americas. ______ the presence of chicken bones in excavations of South American sites suggests trade with Polynesians, who could have introduced chickens to parts of the continent.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 30s on average; the middle half of correct answers take 18s to 49s.',
  '[
    {"label": "A", "body": "In general,"},
    {"label": "B", "body": "Similarly,"},
    {"label": "C", "body": "Regardless,"},
    {"label": "D", "body": "In other words,"}
  ]'::jsonb,
  'B', 'Why B is correct: Sweet potatoes in Polynesia point to contact, and chicken bones in South America point to it too. "Similarly" joins the two pieces of evidence.

Why the others are wrong
A: The chicken bones are a specific find, not a general statement.
C: "Regardless" drops the first point, but both finds support the theory.
D: The bones are a new piece of evidence and do not restate the first.',
  'published', 'transitions');

-- Q122 · Forest biomass
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q122', 'expression_of_ideas',
  'Determining the total biomass of a forest is a matter of determining which measurements actually correlate with biomass and which, in contrast, at first seem useful but are actually uninformative. As plant biologists Marie Antoine and Steve Sillett explain, assessing individual trees'' near-the-ground diameters to estimate a forest''s total biomass is a questionable method; ______ measuring the trunk volumes of individual trees provides useful inferences of biomass.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 83% of its users answer it correctly, in 36s on average; the middle half of correct answers take 25s to 53s.',
  '[
    {"label": "A", "body": "more broadly,"},
    {"label": "B", "body": "in addition,"},
    {"label": "C", "body": "instead,"},
    {"label": "D", "body": "by this logic,"}
  ]'::jsonb,
  'C', 'Why C is correct: One method is questionable, and another one works better. "Instead" puts the better method in place of the poor one.

Why the others are wrong
A: The second method is a different option, not a wider version of the first.
B: "In addition" would put the two methods side by side, but only one is useful.
D: The value of the second method does not follow from the weakness of the first.',
  'published', 'transitions');

-- Q123 · Only in Spain
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q123', 'expression_of_ideas',
  'Nellie Bennett''s memoir Only in Spain records its author''s desire to immerse herself in the challenges of Spain''s flamenco dancing scene. ______ Bennett acknowledges that she is a cultural outsider. She is not Spanish but Australian, and she took up flamenco as a reprieve from her normal routines.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 61% of its users answer it correctly, in 24s on average; the middle half of correct answers take 14s to 43s.',
  '[
    {"label": "A", "body": "In other words,"},
    {"label": "B", "body": "Likewise,"},
    {"label": "C", "body": "Still,"},
    {"label": "D", "body": "For this very reason,"}
  ]'::jsonb,
  'C', 'Why C is correct: Bennett wants to dive into flamenco, but she admits that she is an outsider. "Still" marks this contrast.

Why the others are wrong
A: Being an outsider does not restate her wish to join in.
B: "Likewise" joins matching points, but these two pull in opposite directions.
D: Her wish to join in is not the reason that she is an outsider.',
  'published', 'transitions');

-- Q124 · Superconductors
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q124', 'expression_of_ideas',
  'Superconductors are substances that enable the flow of electricity with maximum efficiency and no resistance, but many of these materials (which include metal compounds such as copper oxide) only exhibit their superconducting properties at extremely low temperatures. ______ material scientists and engineers are searching for ways to create superconductors that are not so situation specific.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 74% of its users answer it correctly, in 29s on average; the middle half of correct answers take 20s to 45s.',
  '[
    {"label": "A", "body": "By contrast,"},
    {"label": "B", "body": "In theory,"},
    {"label": "C", "body": "As noted,"},
    {"label": "D", "body": "Accordingly,"}
  ]'::jsonb,
  'D', 'Why D is correct: Many superconductors work only in extreme cold. Because of this problem, scientists are looking for better ones. "Accordingly" marks the result.

Why the others are wrong
A: The search is a response to the problem and does not contrast with it.
B: The search is really happening, so "in theory" does not fit.
C: The search has not been mentioned before.',
  'published', 'transitions');

-- Q125 · Glen Rose Formation
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q125', 'expression_of_ideas',
  'Areas that were once covered by oceans but now are dry often abound in fossil deposits. ______ paleontologists have focused their energies on sites like the Glen Rose Formation in Central Texas, which was underwater during the Cretaceous Period and is now the location of many marine life fossils.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 23s on average; the middle half of correct answers take 15s to 38s.',
  '[
    {"label": "A", "body": "Nevertheless,"},
    {"label": "B", "body": "Oddly enough,"},
    {"label": "C", "body": "For this reason,"},
    {"label": "D", "body": "In contrast,"}
  ]'::jsonb,
  'C', 'Why C is correct: Areas once under water are rich in fossils. That is why paleontologists work at such sites. "For this reason" marks the result.

Why the others are wrong
A: The choice of site is expected, so there is no contrast.
B: Nothing is odd about looking for fossils where they are common.
D: The site fits the first sentence and does not contrast with it.',
  'published', 'transitions');

-- Q126 · Marshmallow planet
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q126', 'expression_of_ideas',
  'Much attention has been paid to the most stunningly dense bodies scattered throughout the universe, from black holes to neutron stars. ______ incredibly low-density celestial objects such as TOI-3757 b, a "marshmallow planet" that would (hypothetically at least) float in water, have recently garnered interest among astronomers.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 43% of its users answer it correctly, in 32s on average; the middle half of correct answers take 21s to 50s.',
  '[
    {"label": "A", "body": "Nonetheless,"},
    {"label": "B", "body": "Repeatedly,"},
    {"label": "C", "body": "More specifically,"},
    {"label": "D", "body": "As a result,"}
  ]'::jsonb,
  'A', 'Why A is correct: The densest objects get much attention, but very light ones have drawn interest too. "Nonetheless" marks this contrast.

Why the others are wrong
B: The passage does not say that the interest came again and again.
C: Light objects are the opposite of dense ones, not a specific kind of them.
D: Interest in light objects is not a result of interest in dense ones.',
  'published', 'transitions');

-- Q127 · Kuala Lumpur
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q127', 'expression_of_ideas',
  'Kuala Lumpur began its existence in 1857 as a river outpost for a few dozen tin miners. The home of 1400-foot skyscrapers and Malaysia''s capital, the Kuala Lumpur of today does not bear many obvious physical signs of such humble origins. It does hold onto its past, ______ by virtue of its name: "Kuala Lumpur" means "muddy confluence" in Malay.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 64% of its users answer it correctly, in 35s on average; the middle half of correct answers take 22s to 56s.',
  '[
    {"label": "A", "body": "nonetheless,"},
    {"label": "B", "body": "in addition,"},
    {"label": "C", "body": "by this logic,"},
    {"label": "D", "body": "in summary,"}
  ]'::jsonb,
  'A', 'Why A is correct: The city shows few signs of its past, but its name still recalls it. "Nonetheless" marks this contrast.

Why the others are wrong
B: Keeping the past in the name goes against the first point and does not add to it.
C: The second point does not follow from the first.
D: The name is a new detail and does not sum up.',
  'published', 'transitions');

-- Q128 · Machu Picchu
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q128', 'expression_of_ideas',
  'Machu Picchu, an architectural marvel of the vanished Inca Empire, has garnered much attention for its position high in the Andes Mountains. ______ it is not by any means the Inca site located at the greatest height above sea level. The remains of Cusco, the Inca capital, can be found 3,000 feet above Machu Picchu.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 23s on average; the middle half of correct answers take 14s to 39s.',
  '[
    {"label": "A", "body": "Nonetheless,"},
    {"label": "B", "body": "In consequence,"},
    {"label": "C", "body": "For example,"},
    {"label": "D", "body": "Next,"}
  ]'::jsonb,
  'A', 'Why A is correct: Machu Picchu is famous for being high up, but it is not the highest Inca site. "Nonetheless" marks this contrast.

Why the others are wrong
B: Being lower than Cusco is not a result of being famous.
C: The sentence limits the first point and does not give an example of it.
D: "Next" shows order, and no order is given.',
  'published', 'transitions');

-- Q129 · Allen Ginsberg
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q129', 'expression_of_ideas',
  'Allen Ginsberg''s poetry reads as the writing of a self-deprecating author—a man refreshingly capable of admitting his own weaknesses. ______ much of the imagery surrounding Ginsberg construes him as a powerful visionary, as exemplified by one photograph of Ginsberg reading his works to a large assembly of admirers.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 33s on average; the middle half of correct answers take 20s to 55s.',
  '[
    {"label": "A", "body": "That being said,"},
    {"label": "B", "body": "To demonstrate,"},
    {"label": "C", "body": "Repeatedly,"},
    {"label": "D", "body": "For once,"}
  ]'::jsonb,
  'A', 'Why A is correct: Ginsberg''s poems show a man who admits weakness, but pictures show a powerful figure. "That being said" marks this contrast.

Why the others are wrong
B: The pictures do not demonstrate his weakness. They show the opposite.
C: "Repeatedly" says how often something happens and does not link the two ideas.
D: "For once" means "just this time," but the passage speaks of "much of the imagery."',
  'published', 'transitions');

-- Q130 · Sodium metabisulfite
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q130', 'expression_of_ideas',
  'Sodium metabisulfite can be applied to fruits in order to prevent bacterial growth. ______ this substance also causes skin irritation and allergic reactions for some people.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 18s on average; the middle half of correct answers take 12s to 30s.',
  '[
    {"label": "A", "body": "Similarly,"},
    {"label": "B", "body": "In other words,"},
    {"label": "C", "body": "Unfortunately,"},
    {"label": "D", "body": "As a result,"}
  ]'::jsonb,
  'C', 'Why C is correct: The substance has a benefit, but it also harms some people. "Unfortunately" introduces the bad news.

Why the others are wrong
A: A benefit and a harm are not similar.
B: The harm is a new fact and does not restate the benefit.
D: The irritation is not a result of preventing bacteria.',
  'published', 'transitions');

-- Q131 · Qasida
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q131', 'expression_of_ideas',
  'In traditional Arabic verse, the form known as a qasida may serve a variety of purposes. This sort of long poem can revolve around sarcastic or humorous themes. ______ a qasida can also fulfill a different and more idealistic purpose, such as praising the beauties of life in the desert.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 22s on average; the middle half of correct answers take 14s to 36s.',
  '[
    {"label": "A", "body": "However,"},
    {"label": "B", "body": "As a result,"},
    {"label": "C", "body": "Before then,"},
    {"label": "D", "body": "In consequence,"}
  ]'::jsonb,
  'A', 'Why A is correct: A qasida can be funny, but it can also have a "different and more idealistic" purpose. "However" marks this difference.

Why the others are wrong
B: The second purpose is not a result of the first.
C: "Before then" is about time, and no order is given.
D: "In consequence" also marks a result, which does not fit.',
  'published', 'transitions');

-- Q132 · Spotting satellites
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q132', 'expression_of_ideas',
  'Those who routinely observe the night sky can use several clues to distinguish orbiting satellites (such as those used in telecommunications) from stars and comets. ______ unlike stars, satellites move across the sky. Second, satellites give off more distinct light and move more rapidly than comets do.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 72% of its users answer it correctly, in 25s on average; the middle half of correct answers take 16s to 40s.',
  '[
    {"label": "A", "body": "On the other hand,"},
    {"label": "B", "body": "Regardless,"},
    {"label": "C", "body": "First,"},
    {"label": "D", "body": "In contrast,"}
  ]'::jsonb,
  'C', 'Why C is correct: The passage promises several clues. This is the first, and the next sentence begins with "Second." "First" fits.

Why the others are wrong
A: The sentence gives one of the clues and does not contrast with them.
B: "Regardless" drops the first point, but the clue supports it.
D: The words "unlike stars" already show the contrast. The link needed is the start of a list.',
  'published', 'transitions');

-- Q133 · Medical expenses
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q133', 'expression_of_ideas',
  'Certain medical procedures are believed to be in high demand regardless of economic conditions, but the reality is more complicated. ______ many people reduce their medical expenses during economic downturns.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 81% of its users answer it correctly, in 18s on average; the middle half of correct answers take 12s to 31s.',
  '[
    {"label": "A", "body": "Next,"},
    {"label": "B", "body": "In summary,"},
    {"label": "C", "body": "By contrast,"},
    {"label": "D", "body": "In fact,"}
  ]'::jsonb,
  'D', 'Why D is correct: The first sentence says that the reality is "more complicated." The second supports this: people do cut medical costs. "In fact" introduces the support.

Why the others are wrong
A: "Next" shows order, and no order is given.
B: The second sentence adds a new fact and does not sum up.
C: The second sentence agrees with "the reality is more complicated," so there is no contrast.',
  'published', 'transitions');

-- Q134 · Michigan jellyfish
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q134', 'expression_of_ideas',
  'What''s the best way to study jellyfish in Michigan—a state without a seaside? The answer to this question, for researchers at Eastern Michigan University, is twofold: seek out the lesser-known freshwater jellyfish in Michigan''s lakes, then investigate these creatures through an intensive lab-based course. ______ notes biology professor Cara Shillington, such work gives students "a better idea of what it means to be a scientist" through local resourcefulness.',
  null,
  'Which choice completes the text with the most logical transition?',
  'hard', 'OnePrep rates this hard: 75% of its users answer it correctly, in 38s on average; the middle half of correct answers take 27s to 56s.',
  '[
    {"label": "A", "body": "Indeed,"},
    {"label": "B", "body": "Nevertheless,"},
    {"label": "C", "body": "Finally,"},
    {"label": "D", "body": "For example,"}
  ]'::jsonb,
  'A', 'Why A is correct: The course studies jellyfish from nearby lakes. The professor''s words support this approach. "Indeed" makes the point stronger.

Why the others are wrong
B: The professor praises the approach, so there is no contrast.
C: "Finally" ends a list of steps, but her comment is not a step.
D: Her comment is about the value of the work and is not an example of it.',
  'published', 'transitions');

-- Q135 · Thankfulness exercises
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q135', 'expression_of_ideas',
  'Voicing a growing consensus within psychology, Jennifer Cheavens and David Cregg of Ohio State University have asserted that thankfulness exercises do not primarily benefit the person giving thanks. Writers of thank-you notes exhibit trifling increases in personal happiness, for instance. Cheavens and Cregg claim that there is value, ______ to such exercises, which can strengthen social relationships and raise the happiness of the person being thanked.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 46% of its users answer it correctly, in 41s on average; the middle half of correct answers take 25s to 66s.',
  '[
    {"label": "A", "body": "nonetheless,"},
    {"label": "B", "body": "furthermore,"},
    {"label": "C", "body": "in other words,"},
    {"label": "D", "body": "more specifically,"}
  ]'::jsonb,
  'A', 'Why A is correct: The exercises do little for the person giving thanks, but they still have value for others. "Nonetheless" marks this contrast.

Why the others are wrong
B: "Furthermore" adds a similar point, but the value goes against the small effect.
C: Having value does not restate having little effect.
D: The value is a different point, not a detail of the small effect.',
  'published', 'transitions');

-- Q136 · Dances for a Variable Population
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q136', 'expression_of_ideas',
  'Conceived by choreographer and dance teacher Naomi Goldberg Haas in 2005, the troupe Dances for a Variable Population (DVP) promotes classes and performances by older adults without formal dance training. Professional dancers are not automatically excluded; ______ their contributions are valued alongside those of DVP''s core of senior participants.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 79% of its users answer it correctly, in 26s on average; the middle half of correct answers take 17s to 44s.',
  '[
    {"label": "A", "body": "subsequently,"},
    {"label": "B", "body": "regardless,"},
    {"label": "C", "body": "similarly,"},
    {"label": "D", "body": "instead,"}
  ]'::jsonb,
  'D', 'Why D is correct: Professional dancers are not shut out. The opposite happens: their work is valued. "Instead" puts what does happen in place of what does not.

Why the others are wrong
A: "Subsequently" means "later," but no order of events is given.
B: "Regardless" drops the first point, but the second completes it.
C: The second part gives the opposite of being shut out, not something similar to it.',
  'published', 'transitions');

-- Q137 · Nobel and Pulitzer
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q137', 'expression_of_ideas',
  'Two of the most significant awards in modern writing—the Nobel Prize and the Pulitzer Prize—bear the names of individuals who would not live to see the first awards be issued. Celebrated chemist Alfred Nobel died in 1896, and the first Nobel Prize for Literature was issued in 1901. ______ Joseph Pulitzer died in 1911, and the first several Pulitzer Prizes in history and journalism were themselves awarded roughly half a decade later, in 1917.',
  null,
  'Which choice completes the text with the most logical transition?',
  'medium', 'OnePrep rates this medium: 90% of its users answer it correctly, in 28s on average; the middle half of correct answers take 18s to 46s.',
  '[
    {"label": "A", "body": "Instead,"},
    {"label": "B", "body": "Nonetheless,"},
    {"label": "C", "body": "Likewise,"},
    {"label": "D", "body": "Nevertheless,"}
  ]'::jsonb,
  'C', 'Why C is correct: Nobel died before the first prize in his name, and so did Pulitzer. "Likewise" joins the two matching cases.

Why the others are wrong
A: Pulitzer''s case is added to Nobel''s and does not replace it.
B: The two cases match, so there is no contrast.
D: "Nevertheless" also marks a contrast, which does not fit.',
  'published', 'transitions');

-- Q138 · Mavis Staples
perform seed_bank_item(
  'ENG-PRACTICE-TRA-Q138', 'expression_of_ideas',
  'Soul and gospel singer Mavis Staples felt that her music could be valuable to the Civil Rights Movement''s mission of fighting discrimination. ______ in 1965, she recorded and released the song "Freedom Highway," inspired in part by the marches for racial equality then taking place in Selma, Alabama.',
  null,
  'Which choice completes the text with the most logical transition?',
  'easy', 'OnePrep rates this easy: 89% of its users answer it correctly, in 21s on average; the middle half of correct answers take 13s to 36s.',
  '[
    {"label": "A", "body": "Generally,"},
    {"label": "B", "body": "Thus,"},
    {"label": "C", "body": "By contrast,"},
    {"label": "D", "body": "Meanwhile,"}
  ]'::jsonb,
  'B', 'Why B is correct: Staples believed that her music could help the movement, and so she recorded a song for it. "Thus" marks this result.

Why the others are wrong
A: One song in one year is specific, not general.
C: The song fits her belief, so there is no contrast.
D: "Meanwhile" means "at the same time," but the song came from her belief.',
  'published', 'transitions');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-TRA-Q%';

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
    'ENG-PRACTICE-TRA-Q1',
    'ENG-PRACTICE-TRA-Q2',
    'ENG-PRACTICE-TRA-Q3',
    'ENG-PRACTICE-TRA-Q4',
    'ENG-PRACTICE-TRA-Q5',
    'ENG-PRACTICE-TRA-Q6',
    'ENG-PRACTICE-TRA-Q7',
    'ENG-PRACTICE-TRA-Q8',
    'ENG-PRACTICE-TRA-Q9',
    'ENG-PRACTICE-TRA-Q10',
    'ENG-PRACTICE-TRA-Q12',
    'ENG-PRACTICE-TRA-Q13',
    'ENG-PRACTICE-TRA-Q14',
    'ENG-PRACTICE-TRA-Q15',
    'ENG-PRACTICE-TRA-Q16',
    'ENG-PRACTICE-TRA-Q17',
    'ENG-PRACTICE-TRA-Q18',
    'ENG-PRACTICE-TRA-Q19',
    'ENG-PRACTICE-TRA-Q20',
    'ENG-PRACTICE-TRA-Q22',
    'ENG-PRACTICE-TRA-Q23',
    'ENG-PRACTICE-TRA-Q24',
    'ENG-PRACTICE-TRA-Q25',
    'ENG-PRACTICE-TRA-Q26',
    'ENG-PRACTICE-TRA-Q27',
    'ENG-PRACTICE-TRA-Q28',
    'ENG-PRACTICE-TRA-Q29',
    'ENG-PRACTICE-TRA-Q30',
    'ENG-PRACTICE-TRA-Q31',
    'ENG-PRACTICE-TRA-Q32',
    'ENG-PRACTICE-TRA-Q33',
    'ENG-PRACTICE-TRA-Q34',
    'ENG-PRACTICE-TRA-Q35',
    'ENG-PRACTICE-TRA-Q36',
    'ENG-PRACTICE-TRA-Q37',
    'ENG-PRACTICE-TRA-Q38',
    'ENG-PRACTICE-TRA-Q39',
    'ENG-PRACTICE-TRA-Q40',
    'ENG-PRACTICE-TRA-Q41',
    'ENG-PRACTICE-TRA-Q42',
    'ENG-PRACTICE-TRA-Q43',
    'ENG-PRACTICE-TRA-Q44',
    'ENG-PRACTICE-TRA-Q45',
    'ENG-PRACTICE-TRA-Q46',
    'ENG-PRACTICE-TRA-Q47',
    'ENG-PRACTICE-TRA-Q48',
    'ENG-PRACTICE-TRA-Q49',
    'ENG-PRACTICE-TRA-Q50',
    'ENG-PRACTICE-TRA-Q51',
    'ENG-PRACTICE-TRA-Q52',
    'ENG-PRACTICE-TRA-Q53',
    'ENG-PRACTICE-TRA-Q54',
    'ENG-PRACTICE-TRA-Q55',
    'ENG-PRACTICE-TRA-Q56',
    'ENG-PRACTICE-TRA-Q57',
    'ENG-PRACTICE-TRA-Q58',
    'ENG-PRACTICE-TRA-Q59',
    'ENG-PRACTICE-TRA-Q60',
    'ENG-PRACTICE-TRA-Q61',
    'ENG-PRACTICE-TRA-Q62',
    'ENG-PRACTICE-TRA-Q63',
    'ENG-PRACTICE-TRA-Q64',
    'ENG-PRACTICE-TRA-Q65',
    'ENG-PRACTICE-TRA-Q66',
    'ENG-PRACTICE-TRA-Q67',
    'ENG-PRACTICE-TRA-Q68',
    'ENG-PRACTICE-TRA-Q69',
    'ENG-PRACTICE-TRA-Q70',
    'ENG-PRACTICE-TRA-Q71',
    'ENG-PRACTICE-TRA-Q72',
    'ENG-PRACTICE-TRA-Q73',
    'ENG-PRACTICE-TRA-Q74',
    'ENG-PRACTICE-TRA-Q75',
    'ENG-PRACTICE-TRA-Q76',
    'ENG-PRACTICE-TRA-Q77',
    'ENG-PRACTICE-TRA-Q78',
    'ENG-PRACTICE-TRA-Q79',
    'ENG-PRACTICE-TRA-Q80',
    'ENG-PRACTICE-TRA-Q81',
    'ENG-PRACTICE-TRA-Q82',
    'ENG-PRACTICE-TRA-Q83',
    'ENG-PRACTICE-TRA-Q84',
    'ENG-PRACTICE-TRA-Q85',
    'ENG-PRACTICE-TRA-Q86',
    'ENG-PRACTICE-TRA-Q87',
    'ENG-PRACTICE-TRA-Q88',
    'ENG-PRACTICE-TRA-Q89',
    'ENG-PRACTICE-TRA-Q90',
    'ENG-PRACTICE-TRA-Q91',
    'ENG-PRACTICE-TRA-Q92',
    'ENG-PRACTICE-TRA-Q93',
    'ENG-PRACTICE-TRA-Q94',
    'ENG-PRACTICE-TRA-Q95',
    'ENG-PRACTICE-TRA-Q96',
    'ENG-PRACTICE-TRA-Q97',
    'ENG-PRACTICE-TRA-Q98',
    'ENG-PRACTICE-TRA-Q99',
    'ENG-PRACTICE-TRA-Q100',
    'ENG-PRACTICE-TRA-Q101',
    'ENG-PRACTICE-TRA-Q102',
    'ENG-PRACTICE-TRA-Q103',
    'ENG-PRACTICE-TRA-Q104',
    'ENG-PRACTICE-TRA-Q105',
    'ENG-PRACTICE-TRA-Q106',
    'ENG-PRACTICE-TRA-Q107',
    'ENG-PRACTICE-TRA-Q108',
    'ENG-PRACTICE-TRA-Q109',
    'ENG-PRACTICE-TRA-Q110',
    'ENG-PRACTICE-TRA-Q111',
    'ENG-PRACTICE-TRA-Q112',
    'ENG-PRACTICE-TRA-Q113',
    'ENG-PRACTICE-TRA-Q114',
    'ENG-PRACTICE-TRA-Q115',
    'ENG-PRACTICE-TRA-Q116',
    'ENG-PRACTICE-TRA-Q117',
    'ENG-PRACTICE-TRA-Q118',
    'ENG-PRACTICE-TRA-Q119',
    'ENG-PRACTICE-TRA-Q120',
    'ENG-PRACTICE-TRA-Q121',
    'ENG-PRACTICE-TRA-Q122',
    'ENG-PRACTICE-TRA-Q123',
    'ENG-PRACTICE-TRA-Q124',
    'ENG-PRACTICE-TRA-Q125',
    'ENG-PRACTICE-TRA-Q126',
    'ENG-PRACTICE-TRA-Q127',
    'ENG-PRACTICE-TRA-Q128',
    'ENG-PRACTICE-TRA-Q129',
    'ENG-PRACTICE-TRA-Q130',
    'ENG-PRACTICE-TRA-Q131',
    'ENG-PRACTICE-TRA-Q132',
    'ENG-PRACTICE-TRA-Q133',
    'ENG-PRACTICE-TRA-Q134',
    'ENG-PRACTICE-TRA-Q135',
    'ENG-PRACTICE-TRA-Q136',
    'ENG-PRACTICE-TRA-Q137',
    'ENG-PRACTICE-TRA-Q138'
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

-- All 136 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-TRA-Q1',
    'ENG-PRACTICE-TRA-Q2',
    'ENG-PRACTICE-TRA-Q3',
    'ENG-PRACTICE-TRA-Q4',
    'ENG-PRACTICE-TRA-Q5',
    'ENG-PRACTICE-TRA-Q6',
    'ENG-PRACTICE-TRA-Q7',
    'ENG-PRACTICE-TRA-Q8',
    'ENG-PRACTICE-TRA-Q9',
    'ENG-PRACTICE-TRA-Q10',
    'ENG-PRACTICE-TRA-Q12',
    'ENG-PRACTICE-TRA-Q13',
    'ENG-PRACTICE-TRA-Q14',
    'ENG-PRACTICE-TRA-Q15',
    'ENG-PRACTICE-TRA-Q16',
    'ENG-PRACTICE-TRA-Q17',
    'ENG-PRACTICE-TRA-Q18',
    'ENG-PRACTICE-TRA-Q19',
    'ENG-PRACTICE-TRA-Q20',
    'ENG-PRACTICE-TRA-Q22',
    'ENG-PRACTICE-TRA-Q23',
    'ENG-PRACTICE-TRA-Q24',
    'ENG-PRACTICE-TRA-Q25',
    'ENG-PRACTICE-TRA-Q26',
    'ENG-PRACTICE-TRA-Q27',
    'ENG-PRACTICE-TRA-Q28',
    'ENG-PRACTICE-TRA-Q29',
    'ENG-PRACTICE-TRA-Q30',
    'ENG-PRACTICE-TRA-Q31',
    'ENG-PRACTICE-TRA-Q32',
    'ENG-PRACTICE-TRA-Q33',
    'ENG-PRACTICE-TRA-Q34',
    'ENG-PRACTICE-TRA-Q35',
    'ENG-PRACTICE-TRA-Q36',
    'ENG-PRACTICE-TRA-Q37',
    'ENG-PRACTICE-TRA-Q38',
    'ENG-PRACTICE-TRA-Q39',
    'ENG-PRACTICE-TRA-Q40',
    'ENG-PRACTICE-TRA-Q41',
    'ENG-PRACTICE-TRA-Q42',
    'ENG-PRACTICE-TRA-Q43',
    'ENG-PRACTICE-TRA-Q44',
    'ENG-PRACTICE-TRA-Q45',
    'ENG-PRACTICE-TRA-Q46',
    'ENG-PRACTICE-TRA-Q47',
    'ENG-PRACTICE-TRA-Q48',
    'ENG-PRACTICE-TRA-Q49',
    'ENG-PRACTICE-TRA-Q50',
    'ENG-PRACTICE-TRA-Q51',
    'ENG-PRACTICE-TRA-Q52',
    'ENG-PRACTICE-TRA-Q53',
    'ENG-PRACTICE-TRA-Q54',
    'ENG-PRACTICE-TRA-Q55',
    'ENG-PRACTICE-TRA-Q56',
    'ENG-PRACTICE-TRA-Q57',
    'ENG-PRACTICE-TRA-Q58',
    'ENG-PRACTICE-TRA-Q59',
    'ENG-PRACTICE-TRA-Q60',
    'ENG-PRACTICE-TRA-Q61',
    'ENG-PRACTICE-TRA-Q62',
    'ENG-PRACTICE-TRA-Q63',
    'ENG-PRACTICE-TRA-Q64',
    'ENG-PRACTICE-TRA-Q65',
    'ENG-PRACTICE-TRA-Q66',
    'ENG-PRACTICE-TRA-Q67',
    'ENG-PRACTICE-TRA-Q68',
    'ENG-PRACTICE-TRA-Q69',
    'ENG-PRACTICE-TRA-Q70',
    'ENG-PRACTICE-TRA-Q71',
    'ENG-PRACTICE-TRA-Q72',
    'ENG-PRACTICE-TRA-Q73',
    'ENG-PRACTICE-TRA-Q74',
    'ENG-PRACTICE-TRA-Q75',
    'ENG-PRACTICE-TRA-Q76',
    'ENG-PRACTICE-TRA-Q77',
    'ENG-PRACTICE-TRA-Q78',
    'ENG-PRACTICE-TRA-Q79',
    'ENG-PRACTICE-TRA-Q80',
    'ENG-PRACTICE-TRA-Q81',
    'ENG-PRACTICE-TRA-Q82',
    'ENG-PRACTICE-TRA-Q83',
    'ENG-PRACTICE-TRA-Q84',
    'ENG-PRACTICE-TRA-Q85',
    'ENG-PRACTICE-TRA-Q86',
    'ENG-PRACTICE-TRA-Q87',
    'ENG-PRACTICE-TRA-Q88',
    'ENG-PRACTICE-TRA-Q89',
    'ENG-PRACTICE-TRA-Q90',
    'ENG-PRACTICE-TRA-Q91',
    'ENG-PRACTICE-TRA-Q92',
    'ENG-PRACTICE-TRA-Q93',
    'ENG-PRACTICE-TRA-Q94',
    'ENG-PRACTICE-TRA-Q95',
    'ENG-PRACTICE-TRA-Q96',
    'ENG-PRACTICE-TRA-Q97',
    'ENG-PRACTICE-TRA-Q98',
    'ENG-PRACTICE-TRA-Q99',
    'ENG-PRACTICE-TRA-Q100',
    'ENG-PRACTICE-TRA-Q101',
    'ENG-PRACTICE-TRA-Q102',
    'ENG-PRACTICE-TRA-Q103',
    'ENG-PRACTICE-TRA-Q104',
    'ENG-PRACTICE-TRA-Q105',
    'ENG-PRACTICE-TRA-Q106',
    'ENG-PRACTICE-TRA-Q107',
    'ENG-PRACTICE-TRA-Q108',
    'ENG-PRACTICE-TRA-Q109',
    'ENG-PRACTICE-TRA-Q110',
    'ENG-PRACTICE-TRA-Q111',
    'ENG-PRACTICE-TRA-Q112',
    'ENG-PRACTICE-TRA-Q113',
    'ENG-PRACTICE-TRA-Q114',
    'ENG-PRACTICE-TRA-Q115',
    'ENG-PRACTICE-TRA-Q116',
    'ENG-PRACTICE-TRA-Q117',
    'ENG-PRACTICE-TRA-Q118',
    'ENG-PRACTICE-TRA-Q119',
    'ENG-PRACTICE-TRA-Q120',
    'ENG-PRACTICE-TRA-Q121',
    'ENG-PRACTICE-TRA-Q122',
    'ENG-PRACTICE-TRA-Q123',
    'ENG-PRACTICE-TRA-Q124',
    'ENG-PRACTICE-TRA-Q125',
    'ENG-PRACTICE-TRA-Q126',
    'ENG-PRACTICE-TRA-Q127',
    'ENG-PRACTICE-TRA-Q128',
    'ENG-PRACTICE-TRA-Q129',
    'ENG-PRACTICE-TRA-Q130',
    'ENG-PRACTICE-TRA-Q131',
    'ENG-PRACTICE-TRA-Q132',
    'ENG-PRACTICE-TRA-Q133',
    'ENG-PRACTICE-TRA-Q134',
    'ENG-PRACTICE-TRA-Q135',
    'ENG-PRACTICE-TRA-Q136',
    'ENG-PRACTICE-TRA-Q137',
    'ENG-PRACTICE-TRA-Q138'
     ])
     and q.skill = 'transitions'
     and q.status = 'published';
  if n <> 136 then
    raise exception 'Transitions practice questions: % of 136 in the English pool', n;
  end if;
end $check$;
