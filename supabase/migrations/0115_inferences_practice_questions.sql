-- ============================================================================
--  0115 — 21 Inferences questions for the practice pool (first batch)
--
--  The third OnePrep set, after Cross-Text Connections (0065) and Text
--  Structure and Purpose (0113). These 21 go into the English practice
--  pool — 6 easy, 7 medium, 8 hard.
--
--  WHERE THEY COME FROM. Screenshots and the Info panel text of OnePrep's
--  question bank, Reading & Writing → Information and Ideas → Inferences,
--  108 questions, sent in December 2026. This first batch is Q1–Q22; Q11 had
--  not been sent. They are numbered as OnePrep numbers them. Later batches
--  follow in their own migrations with the same source_ref pattern.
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
--  CORRECTIONS. OnePrep's text has mistakes. These are fixed here, and the
--  answer to every question is unchanged:
--    * Q1   no Persian Empire around 1000 BCE: "architects in ancient Persia";
--    * Q2   Araucarioxylon arizonicum is one extinct conifer, not all
--           petrified wood;
--    * Q5   the Ecuador amber held midges, not mosquitoes, and the study points
--           to a humid forest with fresh water nearby;
--    * Q7   hoatzins can fly, if barely;
--    * Q8   Karen Lloyd's 2018 remark was about the deep subsurface, not the
--           rhizosphere (passage, stem and choices);
--    * Q9   Laurence Maslon, his real words, from a 2014 essay; 1927–1969;
--    * Q10  rival chiefdoms, not towns, before Shaka;
--    * Q12  the Glacier Park Lodge stands at the edge of the park;
--    * Q13  elasipodids walk on tube feet;
--    * Q15  the Frick is not on Museum Mile; the Jewish Museum is;
--    * Q16  the journal's real name;
--    * Q17  no Lichtenstein painting of Monroe could be found, so the passage
--           compares Warhol and Rosenquist only;
--    * Q18  the Aztecs lived in central Mexico; Evans is an archaeologist;
--    * Q20  octopuses live in dens, not nests;
--    * Q22  HR is human resources; "small business owners".
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q1 · Qanats
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q01', 'information_and_ideas',
  'Around 1000 BCE, architects in ancient Persia devised infrastructure capable of carrying and cooling considerable quantities of water without necessitating daily intervention on the part of builders or workers. These structures—the ancient qanats—transported water from underground aquifers to settlements that, sometimes, were kilometers away from the water''s source, operating entirely through the force of gravity to regulate water flow. Qanats survive today, continuing to fulfill aspects of their original design; this fact is indicated by the work of supervisory groups known as qanat councils, which ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 55% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 42s to 1:41.',
  '[
    {"label": "A", "body": "maintain the qanats with a minimum of engineering and preservation activity."},
    {"label": "B", "body": "routinely replenish the aquifers and other water sources for the qanats."},
    {"label": "C", "body": "have restructured some of the qanats to more effectively direct water flow to regions of increasing population density."},
    {"label": "D", "body": "primarily rely on the qanats for cooling stationary water deposits."}]'::jsonb,
  'A', 'Why A is correct: The qanats were designed to carry water "without necessitating daily intervention" and run "entirely through the force of gravity." The text says they still fulfill "aspects of their original design" and that the councils'' work shows this. Councils that keep the qanats running with little engineering or upkeep would show the original low-maintenance design still at work.

Why the others are wrong
B: Qanats draw on underground aquifers; nothing says the councils refill them, and constant refilling would be the kind of daily intervention the design avoids.
C: Restructuring the qanats would show them being changed, not continuing to work as originally designed.
D: The text describes qanats moving water to settlements. Nothing suggests their main use today is cooling still water, and that would not show the original design at work.',
  'published', 'inferences');

-- Q2 · Petrified wood
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q02', 'information_and_ideas',
  'Petrified wood (such as that of the extinct conifer Araucarioxylon arizonicum) technically does not contain plant material; instead, such "wood" is a type of fossil found in sedimentary rocks and near volcanic deposits. When a tree dies and is quickly buried by mud, silt, or volcanic ash, it does not receive oxygen that allows for its decomposition. As water or mud with a variety of minerals seeps through the wood, ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 48% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 40s to 1:38.',
  '[
    {"label": "A", "body": "the wood hardens and gradually regains its ability to absorb oxygen."},
    {"label": "B", "body": "the tree breaks down and the wood itself is replaced with silica and other minerals."},
    {"label": "C", "body": "silica and similar minerals already in the tree soften so that they meld together with the wood."},
    {"label": "D", "body": "the tree''s shape is stabilized by a high-pressure chemical reaction that toughens the wood fiber."}]'::jsonb,
  'B', 'Why B is correct: The text says petrified wood "does not contain plant material" and is a fossil. The buried tree gets no oxygen, so it does not simply rot, and water carrying minerals seeps through it. The logical result is that the wood breaks down and the minerals take its place, which is why no plant material is left.

Why the others are wrong
A: The text says the buried tree is cut off from oxygen, so it would not regain an ability to absorb it. Hardened wood would also still be plant material.
C: The minerals arrive in the water that seeps in; they are not already in the tree. Minerals melded with wood would also leave plant material behind.
D: The text mentions no high-pressure reaction, and toughened wood fiber would still be plant material, which petrified wood does not contain.',
  'published', 'inferences');

-- Q3 · Rockoff indexes
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q03', 'information_and_ideas',
  'Economist Hugh Rockoff''s article "On the Controversies Behind the Origins of the Federal Economic Statistics" calls attention to the fact that commonly accepted benchmarks for national economic health have a long prehistory. Though Rockoff ultimately posits that currently recognizable forms of tools such as price indexes emerged mostly in the twentieth century, the prehistory of these tools stretches back. For instance, Rockoff describes the "price index" that an Italian statistician contrived in the eighteenth century. If other statistical tools such as unemployment indexes follow similar histories, then students and professors researching the history of economics would expect to find ______.',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 59% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 48s to 1:56.',
  '[
    {"label": "A", "body": "the emergence of tools resembling unemployment indexes before the twentieth century."},
    {"label": "B", "body": "correlations between a country''s economic performance and its use of price indexes."},
    {"label": "C", "body": "the presence of now-unrecognizable economic tools dating to distant centuries."},
    {"label": "D", "body": "incompatibilities between the prototypes of price indexes and the very different prototypes of unemployment indexes."}]'::jsonb,
  'A', 'Why A is correct: Rockoff says modern price indexes took shape mostly in the twentieth century, but their prehistory "stretches back": an Italian statistician made a "price index" in the eighteenth century. If unemployment indexes "follow similar histories," researchers would expect to find early tools resembling them before the twentieth century.

Why the others are wrong
B: The text never links a country''s economic performance to its use of price indexes.
C: The eighteenth-century example is recognizable enough to be called a "price index," so the parallel is with tools that resemble modern ones, not unrecognizable ones. This choice also says nothing about unemployment indexes.
D: The text assumes the two kinds of index have similar histories; it never compares their early forms or says they were incompatible.',
  'published', 'inferences');

-- Q4 · Wealth of Nations
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q04', 'information_and_ideas',
  'Prior to the publication of Adam Smith''s The Wealth of Nations (1776), economics existed not as a coherent academic discipline but as a loose body of thought about production, finance, trade, and relevant issues in social ethics. Those who studied economics consulted a miscellany of texts, including Aristotle''s Politics (circa 350 BCE) and Thomas Mun''s England''s Treasure by Foreign Trade (1664). In the early 1800s, however, economics began to mature into a field that considered the influence of population growth on the provision of natural resources and the extent to which sociopolitical forces determine prices and wages. This progression is suggestive of ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 41% of its users answer it correctly, in 1:20 on average; the middle half of correct answers take 40s to 2:12.',
  '[
    {"label": "A", "body": "gradual disregard for international trade as a significant realm of economic study in favor of an increased emphasis on the connection between economic growth and ethical concerns."},
    {"label": "B", "body": "resistance on the part of some economists to the idea that the study of texts across historical eras could be replaced by a coherent analytical framework premised upon The Wealth of Nations."},
    {"label": "C", "body": "an intermediary period between the initial appearance of The Wealth of Nations and the time when an increasing formalization of economic study took place."},
    {"label": "D", "body": "a brief era of vigorous transformation that yielded several forms of economic analysis meant to overturn the discipline''s earlier tendency to conflate financial and societal interests."}]'::jsonb,
  'C', 'Why C is correct: The Wealth of Nations appeared in 1776, but the text says economics began to "mature into a field" only in the early 1800s. So there was a gap between the book''s appearance and the field''s formalization, which is an intermediary period.

Why the others are wrong
A: The text never says trade was dropped as a subject. The later field focused on population, resources, prices and wages, not on ethics.
B: The text mentions no economists resisting the new approach.
D: Nothing says the change was brief or meant to separate financial from social concerns. The later field still studied how "sociopolitical forces" shape prices and wages.',
  'published', 'inferences');

-- Q5 · Ecuador amber
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q05', 'information_and_ideas',
  'While excavating a quarry in Ecuador, paleoentomologist Xavier Delclòs and his colleagues unearthed a series of amber deposits that could yield new insights about the paleocontinent of Gondwana. Amber—fossilized tree resin that takes on a honey-colored appearance—preserves the bodies of insects exceptionally well, and Delclòs''s team located specimens of ancient caddisflies, midges, beetles, and wasps in the Ecuador-based deposits. Since several of these insects, particularly the caddisflies and midges, are related to present-day insects whose young live in fresh water, their presence suggests to Delclòs that this region of Gondwana was a humid forest near streams or lakes rather than a dry landscape.',
  null,
  'Based on the text, what is true about the insect specimens uncovered by Delclòs and colleagues?',
  'hard', 'OnePrep rates this hard: 44% of its users answer it correctly, in 1:33 on average; the middle half of correct answers take 1:01 to 2:16.',
  '[
    {"label": "A", "body": "Many of these insect specimens were similarly well preserved despite differences in species and habitat."},
    {"label": "B", "body": "The species represented by these specimens were common in the marshy ecosystems that covered much of Gondwana."},
    {"label": "C", "body": "A few of the insects represented by these specimens adapted to arid environments."},
    {"label": "D", "body": "Some of these specimens closely resemble living species that would not necessarily be associated with arid ecosystems."}]'::jsonb,
  'D', 'Why D is correct: The text says several of the insects, especially the caddisflies and midges, are related to present-day insects whose young live in fresh water, and that this points to a humid forest rather than a dry landscape. So some specimens resemble living species that are not associated with arid ecosystems.

Why the others are wrong
A: The text says amber preserves insects well in general. It does not compare how well these specimens were preserved or say they came from different habitats.
B: The text draws a conclusion about one region of Gondwana. It never says marshes covered much of the continent or that these species were common there.
C: The evidence points the other way: the insects suggest a wet environment, and none are said to be adapted to dry ones.',
  'published', 'inferences');

-- Q6 · Digital art
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q06', 'information_and_ideas',
  'Digital art—or art composed of computer software, computerized hardware, televisions, or other electronic media—has proven difficult for even well-funded institutions such as the Guggenheim Museum in New York City and the Art Institute of Chicago to conserve. For example, Sun Yuan and Peng Yu''s Can''t Help Myself (2016), which is housed at the Guggenheim, consists of a large robotic arm that sweeps dark fluid over a gallery floor. This work could prove difficult to set up, store, and maintain. Early works of digital art, such as Nam June Paik''s Family of Robot (1986) figures, consist of fragile old-model televisions. Indeed, successful conservation of digital art is likely to require ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 35% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 51s to 1:50.',
  '[
    {"label": "A", "body": "methods tailored to the physical attributes of works from different decades."},
    {"label": "B", "body": "an increased focus on the preservation of older and relatively fragile technologies."},
    {"label": "C", "body": "additional funding to help institutions address unforeseen obstacles in maintaining a variety of items."},
    {"label": "D", "body": "dialogue between artists and institutions in order to anticipate conservation measures for specific works."}]'::jsonb,
  'A', 'Why A is correct: The text gives two examples from different times. Can''t Help Myself (2016) is a robotic arm that is hard to set up, store and maintain; Paik''s Family of Robot figures (1986) are made of fragile old-model televisions. Works from different decades pose different physical problems, so conserving them requires methods tailored to each.

Why the others are wrong
B: The newer robotic work is also hard to keep, so focusing only on older, fragile technology would not solve the problem.
C: The text says even "well-funded institutions" struggle, so it does not present more money as the answer.
D: The text never mentions artists working with museums on conservation.',
  'published', 'inferences');

-- Q7 · Hoatzin
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q07', 'information_and_ideas',
  'Native to South America, hoatzin birds can barely fly—a fact that those who have mostly seen pictures of these birds might find surprising. Hoatzins possess the large wings of birds that can cover large distances while airborne. What makes these wings useless, at least for sustained flight, is the structure of a hoatzin''s chest muscles: the birds have large digestive systems that take up considerable body space and that, thus, precluded the evolution of muscle mass necessary for flight. Even then, ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 77% of its users answer it correctly, in 47s on average; the middle half of correct answers take 27s to 1:17.',
  '[
    {"label": "A", "body": "this absence of flight-based muscles for hoatzins did not rule out the evolution of wings that give the impression of functionality."},
    {"label": "B", "body": "it is likely that hoatzins will eventually develop the wing structures necessary for sustained flight."},
    {"label": "C", "body": "hoatzins can become airborne more easily than several other South American bird species."},
    {"label": "D", "body": "the muscles in a hoatzin''s chest are configured in a way that remains difficult to explain."}]'::jsonb,
  'A', 'Why A is correct: Hoatzins have "the large wings of birds that can cover large distances," yet their chest muscles are too small for sustained flight. "Even then" introduces the surprising result: the lack of flight muscles did not stop the evolution of wings that look as if they work.

Why the others are wrong
B: The text makes no prediction about how hoatzins will evolve.
C: The text compares hoatzins with no other bird species, and it says they can barely fly.
D: The text explains the chest muscles: the large digestive system takes up the space the muscles would need.',
  'published', 'inferences');

-- Q8 · Deep subsurface
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q08', 'information_and_ideas',
  'Frequently, scientists speak of the deep reaches of the world''s oceans as largely unexplored ecosystems. However, biomes subjected to similarly incomplete investigation exist below ground level, in the deep subsurface far beneath the roots of plants. Biologist Karen Lloyd, in a series of 2018 comments, observed that exploring the deep subsurface is akin to "finding a whole new reservoir of life on Earth," given that the organisms within these subsurface strata represent both a high level of microbial biodiversity and a group of behaviors, such as the extended dormancy that some archaea microbes enter into to survive for thousands of years, frequently unparalleled in other environments.',
  null,
  'What does the text suggest about scientists'' current knowledge of the deep subsurface?',
  'hard', 'OnePrep rates this hard: 54% of its users answer it correctly, in 1:37 on average; the middle half of correct answers take 1:00 to 2:20.',
  '[
    {"label": "A", "body": "Despite recent initiatives to more effectively catalogue the biodiversity of the deep subsurface, biome-specific behaviors such as extended dormancy remain difficult to explain."},
    {"label": "B", "body": "Despite the similarly incomplete documentation of deep ocean ecosystems and of the deep subsurface, the latter of these environments could be much easier to comprehensively examine."},
    {"label": "C", "body": "Scientists have discovered deep-subsurface organisms that exhibit behaviors that are rare in other ecosystems."},
    {"label": "D", "body": "Scientists have yet to categorize the full range of deep-subsurface microorganisms despite exhaustively documenting the soil organisms that live closer to the surface."}]'::jsonb,
  'C', 'Why C is correct: Lloyd says the organisms of the deep subsurface show "a group of behaviors, such as the extended dormancy that some archaea microbes enter into," that are "frequently unparalleled in other environments." So scientists have already found deep-subsurface organisms with behaviors that are rare elsewhere.

Why the others are wrong
A: The text mentions no recent cataloguing initiatives, and it presents dormancy as a known survival strategy, not as something unexplained.
B: The text says both environments are similarly unexplored. It never says the deep subsurface would be easier to study.
D: The text never says the soil organisms nearer the surface have been fully documented.',
  'published', 'inferences');

-- Q9 · Maslon musicals
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q09', 'information_and_ideas',
  'In organizing the anthology American Musicals: 1927–1969 for the Library of America, editor Laurence Maslon prioritized musicals that would reveal their merits in a printed script format. His central criterion was that a musical could delight readers even when "devoid of its music, its dancing, and its performance components," as he explained in a 2014 essay. Maslon tellingly excluded the 1957 classic West Side Story from his compilation, in an indication that this American musical ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 49% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 38s to 1:34.',
  '[
    {"label": "A", "body": "is already so popular that Maslon sees republication of its script as unnecessary."},
    {"label": "B", "body": "in Maslon''s opinion relies on live performance for its appeal."},
    {"label": "C", "body": "fails to fulfill Maslon''s standards of excellence in music and dance."},
    {"label": "D", "body": "is not in Maslon''s view a formative work of American musical theater."}]'::jsonb,
  'B', 'Why B is correct: Maslon''s test was whether a musical could delight readers "devoid of its music, its dancing, and its performance components." Leaving out West Side Story "tellingly" shows that, in his view, it fails that test: its appeal depends on being performed.

Why the others are wrong
A: The text says nothing about the musical''s popularity; Maslon''s test is how a script reads on the page.
C: The test removes the music and dancing, so West Side Story was not judged on them. Nothing says Maslon finds them poor.
D: The text gives a reason for the exclusion (how the script reads), not a judgment about the musical''s place in theater history.',
  'published', 'inferences');

-- Q10 · Zulu
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q10', 'information_and_ideas',
  'During the series of 1879 hostilities now known as the Zulu War, fighting forces recruited from the agricultural communities of the Zulu Empire (located in present-day South Africa) confronted British troops. At the start of the nineteenth century, the eventual Zulu civilization existed primarily as a grouping of autonomous adjacent chiefdoms, several of which were adversarial to one another; unification only took place around 1820 under the leadership of Shaka, a chieftain who made significant refinements to the training and weaponry of the Zulu army as well. If the British had encroached upon Zulu land one hundred years before the actual Zulu War, they would plausibly have encountered ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 56% of its users answer it correctly, in 1:22 on average; the middle half of correct answers take 52s to 2:04.',
  '[
    {"label": "A", "body": "groups of Zulu warriors whose antagonistic relationships would most likely have hampered unified resistance to the British."},
    {"label": "B", "body": "Zulu communities with a greater ability to adhere to long-term strategies than was possible under Shaka''s model of unification."},
    {"label": "C", "body": "weaponry inferior to that used under Shaka and his successors despite the increasing unity of Zulu peoples during this time period."},
    {"label": "D", "body": "several communities that could resist British encroachment with unusual efficacy due to the mutual distrust among Zulu societies at this time."}]'::jsonb,
  'A', 'Why A is correct: One hundred years before 1879 is 1779, before unification "around 1820." At that time the Zulu lived in "autonomous adjacent chiefdoms, several of which were adversarial to one another." The British would have met separate, rival groups whose hostility to one another would likely have hampered unified resistance.

Why the others are wrong
B: In 1779 there was no unified Zulu state, and the text says nothing about anyone''s ability to follow long-term strategies.
C: The weaponry may well have been weaker before Shaka''s reforms, but the choice claims "increasing unity" at that time, which contradicts the text: unification came only around 1820.
D: Mutual distrust among the groups would weaken their resistance, not make it unusually effective.',
  'published', 'inferences');

-- Q12 · Parkitecture
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q12', 'information_and_ideas',
  'Writer Ann Shields has called attention to "parkitecture," the unofficial architectural style of the US National Park Service. Structures found in national parks embrace a rugged style, relying on stonework and massive wooden beams and columns to recall the outdoors. For Shields, the Glacier Park Lodge embodies parkitecture traits. Found at the edge of Montana''s Glacier National Park, the Lodge serves today as a luxury hotel but relies on natural motifs: its lobby features columns made from the trunks of massive Douglas fir trees, each column still covered with rough bark.',
  null,
  'What does the text suggest about the Glacier Park Lodge?',
  'easy', 'OnePrep rates this easy: 87% of its users answer it correctly, in 57s on average; the middle half of correct answers take 37s to 1:26.',
  '[
    {"label": "A", "body": "The Lodge does not feature many luxuries."},
    {"label": "B", "body": "Shields sees the Lodge as a noteworthy example of parkitecture."},
    {"label": "C", "body": "Visitors dislike the Lodge''s rugged style."},
    {"label": "D", "body": "The Lodge''s Douglas fir columns are impressive but difficult to maintain."}]'::jsonb,
  'B', 'Why B is correct: The text says that, for Shields, the Glacier Park Lodge "embodies parkitecture traits," and then describes its bark-covered Douglas fir columns. So Shields sees the Lodge as a noteworthy example of parkitecture.

Why the others are wrong
A: The text says the Lodge "serves today as a luxury hotel."
C: The text says nothing about how visitors feel about the Lodge.
D: The text never mentions maintaining the columns.',
  'published', 'inferences');

-- Q13 · Sea cucumbers
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q13', 'information_and_ideas',
  'Sea cucumbers, or animals of the Holothuroidea class, exhibit different degrees of mobility. Some sea cucumbers are very mobile: members of the Elasipodida order float through the ocean or use carefully coordinated tube feet to stride across the ocean floor. Others, particularly the large sea cucumbers of the Synallactida grouping, move quite slowly. Thus, it would be unexpected to find ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 78% of its users answer it correctly, in 42s on average; the middle half of correct answers take 25s to 1:09.',
  '[
    {"label": "A", "body": "a highly mobile sea cucumber in the Synallactida grouping."},
    {"label": "B", "body": "massive sea cucumbers in the Synallactida grouping."},
    {"label": "C", "body": "cucumbers of different sizes in the Elasipodida order."},
    {"label": "D", "body": "a floating sea cucumber in the Elasipodida order."}]'::jsonb,
  'A', 'Why A is correct: The text says Synallactida sea cucumbers "move quite slowly." So it would be unexpected, or surprising, to find one that is highly mobile.

Why the others are wrong
B: The text calls the Synallactida "large," so massive ones are expected, not surprising.
C: The text says nothing about the sizes of Elasipodida sea cucumbers, so nothing makes different sizes unexpected.
D: Members of the Elasipodida "float through the ocean," so a floating one is just what the text leads us to expect.',
  'published', 'inferences');

-- Q14 · Geobacter
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q14', 'information_and_ideas',
  'Unicellular organisms of the various Geobacter species fulfill a variety of important niches, some of which were devised by humans. Surveying the roles played by Geobacter communities in a 2011 publication, Derek R. Lovley, Toshiyuki Ueki, and colleagues note that these microorganisms can help to purify soil and groundwater, targeting contaminants ranging from aromatic hydrocarbons to uranium. These same microbes are also notable for their presence in highly controlled laboratory experiments as "model organisms" with readily monitored genetic properties; indeed, Geobacter species ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 41% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 38s to 1:40.',
  '[
    {"label": "A", "body": "could be genetically modified to process and eliminate contaminants even more efficiently."},
    {"label": "B", "body": "proliferate due to their ability to harvest nutrients from substances that would be harmful to most other organisms."},
    {"label": "C", "body": "can be highly useful without being released directly into the environment."},
    {"label": "D", "body": "possess genetic profiles that are simpler than those of other microorganisms."}]'::jsonb,
  'C', 'Why C is correct: Geobacter does two kinds of work: cleaning soil and groundwater, which means being out in the environment, and serving as "model organisms" in "highly controlled laboratory experiments." "Indeed" adds a point that follows from the second use: these microbes can be highly useful without being released into the environment.

Why the others are wrong
A: The text never mentions genetically modifying Geobacter; its genetic properties are studied, not changed.
B: The text does not say how Geobacter feeds or why it multiplies, and this choice does not follow from the point about laboratory use.
D: The text says Geobacter''s genetic properties are "readily monitored," not that they are simpler than other microbes''.',
  'published', 'inferences');

-- Q15 · Museum Mile
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q15', 'information_and_ideas',
  'New York City''s "Museum Mile" consists of several city blocks with a high density of museums. The Metropolitan Museum of Art, the Guggenheim Museum, the Neue Galerie, the Jewish Museum, and numerous smaller galleries all call this area home. Many other cities have lively museum scenes, but no other major US city features so many major museums in such a concentrated area. It is therefore true that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 75% of its users answer it correctly, in 35s on average; the middle half of correct answers take 22s to 56s.',
  '[
    {"label": "A", "body": "the Metropolitan Museum of Art is the most famous \"Museum Mile\" destination."},
    {"label": "B", "body": "many US cities have areas that are almost identical to the \"Museum Mile.\""},
    {"label": "C", "body": "small galleries are gradually disappearing from the \"Museum Mile.\""},
    {"label": "D", "body": "the \"Museum Mile\" is a unique feature of art and culture in New York."}]'::jsonb,
  'D', 'Why D is correct: The text says "no other major US city features so many major museums in such a concentrated area." "Therefore" introduces the conclusion this supports: the Museum Mile is a unique feature of art and culture in New York.

Why the others are wrong
A: The text lists several museums but never ranks them by fame.
B: This contradicts the text, which says no other major US city has anything like it.
C: The text says "numerous smaller galleries" are there and says nothing about them disappearing.',
  'published', 'inferences');

-- Q16 · Memes
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q16', 'information_and_ideas',
  'Memes, which often take the form of clever images accompanied by short texts, have recently been promoted as a learning tool by some educators within literature departments. Writing in the Journal of the Assembly for Expanded Perspectives on Learning, Pamela Hartman, Jessica Berg, and colleagues recorded the results of one project of this sort. Students devised their own memes based on themes and character perspectives present in Kate Chopin''s nineteenth-century text "The Story of an Hour." This project can rightly be seen as successful, indicating that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 95% of its users answer it correctly, in 47s on average; the middle half of correct answers take 33s to 1:10.',
  '[
    {"label": "A", "body": "memes are more relevant to nineteenth-century literature than to literature from other periods."},
    {"label": "B", "body": "students find memes entertaining but difficult to connect to specific writings."},
    {"label": "C", "body": "memes could be useful in understanding the viewpoints and topics present in literature."},
    {"label": "D", "body": "literature departments find the use of memes distracting."}]'::jsonb,
  'C', 'Why C is correct: The students made memes "based on themes and character perspectives" in "The Story of an Hour," and the project "can rightly be seen as successful." This suggests memes can help readers understand the viewpoints and topics in literature.

Why the others are wrong
A: The project used one nineteenth-century story and made no comparison with literature from other periods.
B: The students did connect their memes to a specific story, and the project succeeded, so this contradicts the text.
D: The project was successful, and the text says memes are being "promoted" by educators, not found distracting.',
  'published', 'inferences');

-- Q17 · Pop art and Monroe
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q17', 'information_and_ideas',
  'The American multimedia artists who participated in the Pop Art movement created posters, prints, and paintings of famous actors, including film icon Marilyn Monroe. Works by Andy Warhol and James Rosenquist both feature her image, but within different media. While Warhol produced silkscreen prints of Monroe, repeating a single publicity photograph, Rosenquist created a painting—a disorienting collage-like depiction that sets fragments of her face, upside down, among scraps of lettering. These depictions are evidence that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 86% of its users answer it correctly, in 54s on average; the middle half of correct answers take 35s to 1:23.',
  '[
    {"label": "A", "body": "Rosenquist was unfamiliar with Marilyn Monroe''s work in film."},
    {"label": "B", "body": "painting was more popular than printmaking among Pop Artists."},
    {"label": "C", "body": "Warhol and Rosenquist worked together to depict Marilyn Monroe."},
    {"label": "D", "body": "Pop Artists used various styles and media even to portray the same subject."}]'::jsonb,
  'D', 'Why D is correct: Warhol and Rosenquist both depicted Monroe, but "within different media": Warhol made silkscreen prints from one photograph, while Rosenquist painted a disorienting, collage-like image. These depictions show Pop artists using different styles and media even for the same subject.

Why the others are wrong
A: The text says nothing about whether Rosenquist knew Monroe''s films.
B: The text gives one example of each medium; it never says which was more popular among Pop artists.
C: The text describes separate works by each artist, not a collaboration.',
  'published', 'inferences');

-- Q18 · Aztec gardens
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q18', 'information_and_ideas',
  'Archaeologist Susan Toby Evans argues that there are parallels between the sprawling botanical gardens planted by the rulers of European nations and those of the Aztecs of central Mexico. Across these contexts, the motivations for creating such parks appear to have been similar: projecting power, creating luxurious leisure spaces, and facilitating botanical studies were all goals that the Aztecs most likely had, as did wealthy and politically connected Europeans. Yet in terms of flower, tree, and shrub species, Aztec gardens were fundamentally different from many European botanical gardens. Apparently, ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 42% of its users answer it correctly, in 50s on average; the middle half of correct answers take 28s to 1:26.',
  '[
    {"label": "A", "body": "Europeans were unaware of the way in which the Aztec botanical gardens combined different plant types."},
    {"label": "B", "body": "the Aztecs planted relatively few botanical gardens."},
    {"label": "C", "body": "botanical gardens could be created for similar purposes even when their plant species differed."},
    {"label": "D", "body": "large botanical gardens, in both European and Aztec contexts, were most suitable for exhibiting only a few types of plants."}]'::jsonb,
  'C', 'Why C is correct: The text says the motivations for the gardens "appear to have been similar" (power, leisure and botanical study), but "yet" the Aztec gardens were "fundamentally different" in their plant species. "Apparently" introduces the conclusion: gardens could serve similar purposes even when their species differed.

Why the others are wrong
A: The text never says what Europeans knew about Aztec gardens.
B: The text says nothing about how many gardens the Aztecs planted; it calls them "sprawling."
D: The text never says either kind of garden held only a few types of plants; it says their species were different.',
  'published', 'inferences');

-- Q19 · Immortal dinner
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q19', 'information_and_ideas',
  'For most literary scholars, a dinner party may seem like an oddly confining topic. However, for literary historian Penelope Hughes-Hallett, a single dinner in the early nineteenth century revealed much about a consequential period in poetry and criticism. Hughes-Hallett wrote The Immortal Dinner in part as a study of an 1817 meal that brought together poets John Keats and William Wordsworth, essayist Charles Lamb, and painter B.R. Haydon (who hosted the event). The interest of the so-called immortal dinner extends well beyond the mere fact that these men gathered in a single place; indeed, Hughes-Hallett''s book emphasizes ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 43% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 45s to 1:45.',
  '[
    {"label": "A", "body": "the remarkable fact that two significant poets attended a single event."},
    {"label": "B", "body": "Haydon''s role in organizing the details of the Immortal Dinner."},
    {"label": "C", "body": "some of the reported conversation topics that the participants in the Immortal Dinner raised."},
    {"label": "D", "body": "broader intellectual issues connected to the work of Wordsworth, Lamb, and Keats."}]'::jsonb,
  'D', 'Why D is correct: The text says the dinner "revealed much about a consequential period in poetry and criticism" and that its interest "extends well beyond the mere fact that these men gathered in a single place." So the book must emphasize the wider intellectual issues tied to the guests'' work.

Why the others are wrong
A: The text says the dinner''s interest goes beyond "the mere fact" that these men gathered, so this is what the book moves past, not what it emphasizes.
B: Haydon''s arrangements are a detail of the event itself, not its broader significance.
C: The text never mentions the conversation, and reported table talk would still be a detail of the evening rather than the wider period it reveals.',
  'published', 'inferences');

-- Q20 · Gloomy octopus
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q20', 'information_and_ideas',
  'Regardless of the advanced cognitive abilities exhibited by octopuses, we naturally resist attributing certain hallmarks of human intellect—among them, the ability to alter lived environments and the further ability to bequeath those alterations to successive generations—to these cephalopods. Observations of the gloomy octopus (Octopus tetricus) now challenge this set of assumptions. Near Australia''s Jervis Bay, a community of O. tetricus has cohered around shared resources—here, the scallop shells that provide material for individual O. tetricus dens—in groups that tend to number just over a dozen individuals, lending support to a conception of octopuses as ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 52% of its users answer it correctly, in 1:27 on average; the middle half of correct answers take 52s to 2:11.',
  '[
    {"label": "A", "body": "inclined to pool resources from one generation to the next in a manner at least somewhat reminiscent of human tendencies."},
    {"label": "B", "body": "able to alter their natural environment in a purposeful way but averse to direct interactions by which one generation benefits succeeding generations."},
    {"label": "C", "body": "alert to the benefits of resource sharing approaches that alter lived environments but unaware of the drawbacks of such approaches."},
    {"label": "D", "body": "cautious about sharing resources beyond a small group of individuals from a single generation."}]'::jsonb,
  'A', 'Why A is correct: The text says we resist crediting octopuses with altering their environment and passing those changes to "successive generations," and that observations of the gloomy octopus "now challenge" this. A community that has cohered around shared shells used for dens supports seeing octopuses as pooling resources across generations, somewhat as humans do.

Why the others are wrong
B: This repeats the assumption the observations challenge, that octopuses do not pass benefits to later generations.
C: The text mentions no drawbacks of sharing resources.
D: The group size is an observation, not a sign of caution, and the text never limits the sharing to a single generation.',
  'published', 'inferences');

-- Q21 · Rhinos
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q21', 'information_and_ideas',
  'Contrary to their names, black rhinoceroses and white rhinoceroses cannot actually be distinguished by color: both of these rhino species are grayish in color. There are indeed several differences, though. Black rhinos are solitary, relatively defensive mammals that eat twigs and leaves. White rhinos move in groups, are less aggressive, and consume grasses. Given these facts, an observer could rather confidently classify a rhino as a black rhino if the animal in question is ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 84% of its users answer it correctly, in 51s on average; the middle half of correct answers take 36s to 1:12.',
  '[
    {"label": "A", "body": "traveling through a grassy area but not actually eating any grass."},
    {"label": "B", "body": "seen eating the branches of a leafy plant, with no other rhinos in sight."},
    {"label": "C", "body": "found accompanied by several smaller rhinos."},
    {"label": "D", "body": "determined to have a grayish coloring, not a pronounced whitish tint to its skin."}]'::jsonb,
  'B', 'Why B is correct: The text says black rhinos are "solitary" and "eat twigs and leaves," while white rhinos "move in groups" and "consume grasses." A rhino eating the branches of a leafy plant with no other rhinos around matches both black-rhino traits.

Why the others are wrong
A: Not eating grass is weak evidence; the rhino is not shown eating anything, and being in grassland fits a white rhino as well.
C: Being with several other rhinos fits white rhinos, which move in groups.
D: Both species are "grayish in color," so color cannot tell them apart.',
  'published', 'inferences');

-- Q22 · Small business HR
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q22', 'information_and_ideas',
  'The owners of small companies are often required to perform a variety of tasks. As one such entrepreneur recently joked, "I''m part CEO and part intern: both the one who writes the paychecks and the one who goes on coffee runs when nobody else will." Versatility of this sort, though, cannot always solve the knotty interpersonal problems that fall to human resources (HR) in a relatively small workplace. Rather than "winging it," an entrepreneur should hire an experienced HR professional on a freelance basis so that ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 42% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 48s to 1:48.',
  '[
    {"label": "A", "body": "small business owners can prioritize product innovation instead of addressing complex managerial tasks."},
    {"label": "B", "body": "employers can avoid the stresses of multitasking while expanding into new business endeavors."},
    {"label": "C", "body": "workplace complaints can be handled in a competent manner, regardless of a business''s scale."},
    {"label": "D", "body": "a business can recruit prospective employees who are comfortable with multitasking."}]'::jsonb,
  'C', 'Why C is correct: The text says an owner''s versatility "cannot always solve the knotty interpersonal problems" of HR in a small workplace and recommends hiring an experienced HR professional instead of "winging it." "So that" introduces the purpose: workplace complaints can be handled competently even in a small business.

Why the others are wrong
A: The text says nothing about product innovation.
B: The text''s concern is HR problems, not the stress of multitasking or expanding into new ventures.
D: The freelancer is hired to handle HR problems, not to recruit employees who like multitasking.',
  'published', 'inferences');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-INF-Q%';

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
    'ENG-PRACTICE-INF-Q01',
    'ENG-PRACTICE-INF-Q02',
    'ENG-PRACTICE-INF-Q03',
    'ENG-PRACTICE-INF-Q04',
    'ENG-PRACTICE-INF-Q05',
    'ENG-PRACTICE-INF-Q06',
    'ENG-PRACTICE-INF-Q07',
    'ENG-PRACTICE-INF-Q08',
    'ENG-PRACTICE-INF-Q09',
    'ENG-PRACTICE-INF-Q10',
    'ENG-PRACTICE-INF-Q12',
    'ENG-PRACTICE-INF-Q13',
    'ENG-PRACTICE-INF-Q14',
    'ENG-PRACTICE-INF-Q15',
    'ENG-PRACTICE-INF-Q16',
    'ENG-PRACTICE-INF-Q17',
    'ENG-PRACTICE-INF-Q18',
    'ENG-PRACTICE-INF-Q19',
    'ENG-PRACTICE-INF-Q20',
    'ENG-PRACTICE-INF-Q21',
    'ENG-PRACTICE-INF-Q22'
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

-- All 21 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-INF-Q01',
    'ENG-PRACTICE-INF-Q02',
    'ENG-PRACTICE-INF-Q03',
    'ENG-PRACTICE-INF-Q04',
    'ENG-PRACTICE-INF-Q05',
    'ENG-PRACTICE-INF-Q06',
    'ENG-PRACTICE-INF-Q07',
    'ENG-PRACTICE-INF-Q08',
    'ENG-PRACTICE-INF-Q09',
    'ENG-PRACTICE-INF-Q10',
    'ENG-PRACTICE-INF-Q12',
    'ENG-PRACTICE-INF-Q13',
    'ENG-PRACTICE-INF-Q14',
    'ENG-PRACTICE-INF-Q15',
    'ENG-PRACTICE-INF-Q16',
    'ENG-PRACTICE-INF-Q17',
    'ENG-PRACTICE-INF-Q18',
    'ENG-PRACTICE-INF-Q19',
    'ENG-PRACTICE-INF-Q20',
    'ENG-PRACTICE-INF-Q21',
    'ENG-PRACTICE-INF-Q22'
     ])
     and q.skill = 'inferences'
     and q.status = 'published';
  if n <> 21 then
    raise exception 'Inferences practice questions (batch 1): % of 21 in the English pool', n;
  end if;
end $check$;
