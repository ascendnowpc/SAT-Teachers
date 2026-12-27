-- ============================================================================
--  0116 — 86 Inferences questions for the practice pool (second batch)
--
--  The rest of the OnePrep Inferences set begun in 0115. These 86 go into
--  the English practice pool — 16 easy, 39 medium, 31 hard.
--
--  WHERE THEY COME FROM. Screenshots and the Info panel text of OnePrep's
--  question bank, Reading & Writing → Information and Ideas → Inferences,
--  108 questions, sent in December 2026. This batch is Q23–Q108, numbered as
--  OnePrep numbers them. Q11 is locked on OnePrep, so it is left out.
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
--  answer letter of every question is unchanged:
--    * Q23  mobbing birds "are common", not "proliferate";
--    * Q24  congestion pricing does not generally seek to change which
--           vehicles people own; D reworded;
--    * Q25  Dalí's real images: ants on a watch, elephants on stilt-like legs;
--    * Q26  olo is "what they consider a new color"; cones and rods put right;
--    * Q27  the window tax: England and Wales from 1696, later Scotland;
--    * Q28  the table is labelled as illustrative figures;
--    * Q29  pythons removed; "about 34 million years ago";
--    * Q30  35 minerals, not 38; uranium "present";
--    * Q31, Q36, Q37, Q41, Q49, Q54 claims softened or tidied;
--    * Q32  the Qing limited foreign contact only "at times";
--    * Q33  Paris got a network of boulevards, not a grid;
--    * Q34  Chronicle of a Summer (1961) was by Rouch and Edgar Morin;
--    * Q35  "her father's only child";
--    * Q38  Soto wrote of the San Joaquin Valley, not the Southwest;
--    * Q39  gharials have roughly 110 teeth; northern India and Nepal;
--    * Q40  the camera tracks moving targets; no composite images;
--    * Q42, Q46, Q47 typos and punctuation only;
--    * Q43  the ads were seen too briefly, not too small;
--    * Q44  344 genes, in parrots and other long-lived birds; a 2018 study;
--    * Q45  wrappers red, silver and blue; past tense for Gonzalez-Torres;
--    * Q48  The Presentation of Self is from 1956; Stigma is a later book;
--    * Q50  a career of about 50 years, not 60;
--    * Q51  East Asian calligraphy, not Japanese;
--    * Q52  "notes", not "footnotes";
--    * Q53  Pokémon began with video games, not cards;
--    * Q55  leopard cats had vanished centuries before domestic cats came, so
--           they were not displaced: ending and all four choices rewritten;
--    * Q56  the Carnegie Unit dates from 1906 and counts class time;
--    * Q57  "at least 100 million years"; gas;
--    * Q58  García Márquez spelled with his accents;
--    * Q59  the threshold model is from 2020, not 2018;
--    * Q60  lucid dreaming defined more tightly; "from 2008 onwards" removed;
--    * Q61  "2025 video game"; a character's age removed;
--    * Q62  persimmons hold compounds the body turns into vitamin A;
--    * Q63  uncoined silver, so no "coinage"; Ming dates;
--    * Q64  limited to the fish sounds actually studied;
--    * Q65  "hundreds of dollars a jar"; contents "painstakingly measured";
--    * Q66  Macpherson borrowed from real Gaelic ballads;
--    * Q67  the 2025 paper is a review of existing studies;
--    * Q68  Mildred Bailey's disputed birth details removed;
--    * Q69  the US parallel is the separation of powers;
--    * Q70  New Comedy is from around 300 BCE, not 200;
--    * Q71  a museum quotation that could not be found, replaced by a real
--           one;
--    * Q73  the story behind the name is only "popularly believed";
--    * Q74  the Gallaudet Eleven were deaf men from the college, not all of
--           them students; the US Navy took part;
--    * Q75  Sprinkle was a Pentagon mathematician, not an electrical engineer;
--    * Q76  the Díaz government was at times hostile to Indigenous
--           communities;
--    * Q77  "water-intensive" trees, not large ones; a quotation removed;
--    * Q78  18 bottles a uniform and almost 2 billion in all (2014 figures); C
--           is 8 to 11 bottles;
--    * Q79  the Altair had no keyboard or screen;
--    * Q80  Whitehead's essay is "How to Write";
--    * Q82  capture theories were proposed, not popular;
--    * Q83  Atlantic bluefin only; Pacific bluefin is another species;
--    * Q84  the piñata stick stands for virtue, not love;
--    * Q85  "dichotomy of control" is a modern name;
--    * Q86  the 1998 canvas could not be found: now hypothetical;
--    * Q87  the Toba isopod was already full-grown when it stopped eating; D
--           is about enduring food shortages;
--    * Q88  the mother narrates and gives Maggie the quilts; B has the sisters
--           swapped;
--    * Q89  the Mexica are not "long-vanished"; Nahuatl is still spoken;
--    * Q90  "possibility", not "likelihood"; the parasite theory added;
--    * Q91  Ray Stevens removed; parody only "may" be fair use;
--    * Q92  the study was of soil moisture in the southern Great Plains;
--    * Q93  dodecahedrons come mainly from the northwest of the empire;
--    * Q94  Somadi Sosrohadi's real name;
--    * Q95  water hyacinth cuts light and oxygen; floodwaters carry it;
--    * Q96  goldfish are a species, not a breed;
--    * Q97  the figures are writers, merchants and beggars, not actors;
--    * Q98  the film's full title, year and country;
--    * Q99  lines cut or reordered in Hamlet, restored;
--    * Q100 "narrower focus": no earlier assumptions are described;
--    * Q101 the study was of memory and included 7-year-olds; its real words;
--    * Q102 Treptow is at the Brooklyn Museum; "figures", not "practices";
--    * Q103 over 2 billion USD uncollected; the 20 billion total removed;
--    * Q104 sessions end after inactivity;
--    * Q106 structural color is behind blues, not deep reds;
--    * Q107 not every reader of novels was from the leisure class;
--    * Q108 craters date a surface, not always the whole planet.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q23 · Mobbing
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q23', 'information_and_ideas',
  'To ward off hawks, owls, and other avian predators, smaller birds band together in "mobbing" behaviors. Several of the bird species that engage in mobbing (crows, blackbirds, jays, and starlings) are common; they use such ploys to protect their eggs and hatchlings. Birdwatchers recognize these tactics—which can involve dozens of smaller birds diving towards and pecking at a single larger one—in part because they signal that an otherwise elusive bird of prey is nearby. In accordance with this information, mobbing could ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 43% of its users answer it correctly, in 1:30 on average; the middle half of correct answers take 58s to 2:12.',
  '[
    {"label": "A", "body": "alert birdwatchers to the presence of a rare owl species in the vicinity of the nests of comparatively common birds."},
    {"label": "B", "body": "help birdwatchers to detect the areas frequented by unusual bird species that protect their hatchlings by luring avian predators close to nesting sites."},
    {"label": "C", "body": "offer new insights about the manner in which hawks and owls themselves use diving and pecking as aggressive maneuvers."},
    {"label": "D", "body": "be much more effective at protecting a few larger birds from multiple small birds than it already is at safeguarding small birds."}]'::jsonb,
  'A', 'Why A is correct: The text says mobbing is done by common birds to protect their eggs and hatchlings, and that birdwatchers know it as a signal that "an otherwise elusive bird of prey is nearby." Owls are among the predators being mobbed. So mobbing near the nests of common birds could tell birdwatchers that a rare owl is close by.

Why the others are wrong
B: Mobbing is meant to "ward off" predators, not lure them toward nests. The mobbing birds named in the text are also common, not unusual.
C: The smaller birds do the diving and pecking. The text says nothing about hawks or owls using these moves.
D: This reverses the roles. Mobbing protects the smaller birds and their young from larger predators; it does not protect the larger birds.',
  'published', 'inferences');

-- Q24 · Congestion pricing
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q24', 'information_and_ideas',
  'Cities implement congestion pricing—higher tolls on vehicular traffic at specific times of the day, as well as higher fees for parked vehicles to access spots within busy regions—in an attempt to reduce potential problems that range from air pollution to noise pollution to higher incidence of prolonged road congestion by the vehicles themselves. Nonetheless, while designed to mitigate these issues, congestion pricing does not generally seek to change preferences in terms of vehicle ownership. A congestion pricing toll for a four-door sedan may be twice that of a motorbike or motorcycle, yet ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 80% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 37s to 1:37.',
  '[
    {"label": "A", "body": "the number of motorbikes in areas that rely upon congestion pricing is substantially greater than the number of motorcycles due to different tolls in areas that do not embrace congestion pricing."},
    {"label": "B", "body": "drivers of four-door sedans systematically avoid areas that utilize congestion pricing to control traffic."},
    {"label": "C", "body": "congestion pricing becomes most pronounced in areas where vehicular traffic has most successfully been reduced over short periods of time."},
    {"label": "D", "body": "cars continue to considerably outnumber motorcycles in metropolitan areas that have embraced congestion pricing, with no clear evidence that drivers are giving up cars in favor of motorcycles."}]'::jsonb,
  'D', 'Why D is correct: The text says congestion pricing "does not generally seek to change preferences in terms of vehicle ownership." "Yet" signals a contrast with the toll gap: a motorcycle may cost half as much to bring in, so people might be expected to switch. The logical contrast is that they have not: cars still far outnumber motorcycles, with no clear sign of drivers swapping one for the other.

Why the others are wrong
A: The text groups motorbikes and motorcycles together under the same lower toll, so it gives no reason for one to outnumber the other.
B: Sedan drivers avoiding these areas would be an expected result of the higher toll, not a contrast with it. The text never says they do so.
C: The text does not say where congestion pricing is strongest, and this choice has nothing to do with the different tolls for sedans and motorcycles.',
  'published', 'inferences');

-- Q25 · Italian Brainrot
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q25', 'information_and_ideas',
  'Commentators on trends in entertainment have compared a recent group of digitally generated personages—the so-called "Italian Brainrot" characters—to the creations of artists such as Salvador Dalí. But is the connection intentional? Dalí''s paintings create bizarre images out of animals and everyday objects, such as a pocket watch covered in ants or elephants on stilt-like legs. A typical Italian Brainrot character may take the form of, say, a shark wearing athletic sneakers or a ballerina with a cappuccino cup for a head. Still, purposeful comparison to Dalí''s work becomes problematic if it is true that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 53% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 42s to 1:41.',
  '[
    {"label": "A", "body": "forms of art other than Dalí''s meaningfully influenced Italian Brainrot."},
    {"label": "B", "body": "the originators of Italian Brainrot have not been exposed to Dalí''s art or that of any of Dalí''s followers."},
    {"label": "C", "body": "Italian Brainrot prioritizes animal-like personages to an extent that Dalí''s art does not."},
    {"label": "D", "body": "modern viewers more readily recognize Dalí''s artistic style than the artistic style of Italian Brainrot."}]'::jsonb,
  'B', 'Why B is correct: The text asks whether the connection between Italian Brainrot and Dalí is "intentional." For the characters'' creators to echo Dalí on purpose, they would need to know his work, directly or through artists who followed him. If they have never been exposed to either, the likeness cannot be deliberate, so the idea of a purposeful link breaks down.

Why the others are wrong
A: Other influences would not rule out Dalí''s. The creators could have drawn on several kinds of art, including his.
C: A difference in how much each uses animal-like figures does not show that the likeness is accidental. Artists can borrow from a source and still change the emphasis.
D: What viewers recognize today says nothing about what the creators of Italian Brainrot knew or intended.',
  'published', 'inferences');

-- Q26 · Olo
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q26', 'information_and_ideas',
  'The experience of a particular color can hinge upon precise conditions, from the lighting of an ambient environment to the cones and rods in the eyes of the person perceiving the color. Just how intense such dependency can become was demonstrated by researchers led by electrical engineer Ren Ng. Together, these specialists enabled a handful of people to perceive what they consider a new color, dubbed "olo" and described as an extraordinarily saturated blue-green, or teal. However, the researchers caution, olo can only be approximated outside of a laboratory: a participant must use a specialized laser setup to truly "see" olo, demonstrating that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 70% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 42s to 1:34.',
  '[
    {"label": "A", "body": "other colors could be made more vivid under laboratory conditions."},
    {"label": "B", "body": "lighting is more important than the structure of the human eye in the perception of color."},
    {"label": "C", "body": "this one color is based entirely on conditions that must be finely controlled."},
    {"label": "D", "body": "colors resembling olo could be perceived using another specialized technology."}]'::jsonb,
  'C', 'Why C is correct: The text opens by saying that seeing a color "can hinge upon precise conditions" and offers olo as a case of how intense that dependency can be. Olo can only be approximated outside a laboratory, and truly seeing it takes a specialized laser setup. This shows that experiencing olo depends entirely on finely controlled conditions.

Why the others are wrong
A: The text discusses only olo. It gives no evidence about making other colors more vivid.
B: The text names both lighting and the cones and rods of the eye as conditions that matter. It never ranks one above the other.
D: The text says a participant "must use" the laser setup to truly see olo. It mentions no other specialized technology.',
  'published', 'inferences');

-- Q27 · Window tax
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q27', 'information_and_ideas',
  'The so-called "Window Tax" was notable for longevity. First instituted in England and Wales in 1696 and later extended to Scotland, this tax remained in effect until 1851, though some economists have argued that the tax did not serve its intended purpose. The window tax was designed to glean tax revenue from wealthy homeowners who might install windows as a gesture of prestige, not a necessity for ventilation or sanitation; these economists assert that the burden of the tax instead fell upon ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 88% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 41s to 1:41.',
  '[
    {"label": "A", "body": "a few prominent households that paid a disproportionate share of the tax."},
    {"label": "B", "body": "households located in countries beyond the reach of British policy."},
    {"label": "C", "body": "less privileged households that required windows as a practical necessity."},
    {"label": "D", "body": "households that reacted to the tax by relocating to dwellings with fewer windows."}]'::jsonb,
  'C', 'Why C is correct: The tax was aimed at "wealthy homeowners" for whom windows were "a gesture of prestige, not a necessity." The economists say it missed that purpose, and "instead" signals that the burden fell on the opposite group: people who were not wealthy and who needed windows for practical reasons such as ventilation and sanitation.

Why the others are wrong
A: Prominent households paying a large share would mean the tax was reaching the wealthy, as intended. "Instead" calls for a different group.
B: Households beyond the reach of British policy would not have paid the tax at all, so its burden could not have fallen on them.
D: Moving to a home with fewer windows would be a way to lower the tax, not a reason to bear its burden. The text never mentions households relocating.',
  'published', 'inferences');

-- Q28 · Shoe sizes (table)
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q28', 'information_and_ideas',
  'Statistics for Women''s Shoe Sizes (illustrative figures)

Shoe Size | Percent of all US sales | Percent of store''s sales
7 | 12–13 | 13
8 | 29–30 | 25
9 | 22–27 | 26
10 | 9–10 | 9

The managers of a large shoe store want their store''s sales to better reflect the percentages of women''s shoes sold in various sizes across the US. Thus, the managers should sell ______',
  null,
  'Which choice most effectively completes the text with relevant and accurate information from the table?',
  'easy', 'OnePrep rates this easy: 67% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 38s to 1:40.',
  '[
    {"label": "A", "body": "a greater percentage of size 7 shoes."},
    {"label": "B", "body": "a greater percentage of size 8 shoes."},
    {"label": "C", "body": "a lower percentage of size 9 shoes."},
    {"label": "D", "body": "a lower percentage of size 10 shoes."}]'::jsonb,
  'B', 'Why B is correct: The managers want the store''s percentages to match the US percentages more closely, so look for a size where the store falls outside the US range. Size 8 makes up 29–30 percent of US sales but only 25 percent of the store''s. Selling a greater percentage of size 8 shoes would close that gap.

Why the others are wrong
A: Size 7 is 13 percent of the store''s sales, already within the US range of 12–13 percent. Selling a greater percentage would push the store above it.
C: Size 9 is 26 percent of the store''s sales, already within the US range of 22–27 percent, so no change is needed.
D: Size 10 is 9 percent of the store''s sales, already at the bottom of the US range of 9–10 percent. Selling a lower percentage would take the store below it.',
  'published', 'inferences');

-- Q29 · Hibernophis
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q29', 'information_and_ideas',
  'Research by Jasmine Croghan, Alessandro Palci, and others promises to reveal new insights about how burrowing, hibernating boa snakes evolved throughout the Americas. At the center of the researchers'' efforts are fossils of Hibernophis breithaupti, a species that lived in temperate regions of North America about 34 million years ago. The specimens considered by Croghan and Palci are especially well-preserved and may reveal much about boa hibernation, since H. breithaupti wintered in underground dens. But it is also possible that the fossils will help researchers to understand how tropical boas evolved in South America, provided that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 67% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 48s to 1:51.',
  '[
    {"label": "A", "body": "it can be demonstrated that modern snakes follow hibernation patterns unlike those of H. breithaupti."},
    {"label": "B", "body": "additional ancient species resembling H. breithaupti are found in North America."},
    {"label": "C", "body": "H. breithaupti was most prevalent exactly 34 million years ago."},
    {"label": "D", "body": "there are meaningful linkages between H. breithaupti and snakes from warmer climates."}]'::jsonb,
  'D', 'Why D is correct: "Provided that" introduces a condition. H. breithaupti lived in temperate North America, while the snakes in question are tropical and South American. Its fossils could shed light on those snakes only if the two are connected in some meaningful way, so a link between H. breithaupti and snakes from warmer climates is the condition needed.

Why the others are wrong
A: A difference in hibernation patterns would not connect H. breithaupti to tropical boas; if anything, it would make the fossils less useful for understanding other snakes.
B: More finds in North America would add to what is known about that region but would not tie the species to South America.
C: The exact date when the species was most common has no bearing on whether it can explain how tropical boas evolved.',
  'published', 'inferences');

-- Q30 · Grand Canyon uranium
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q30', 'information_and_ideas',
  'In 2012, the United States Department of the Interior implemented a 20-year ban on new mining claims for one million acres bordering the Grand Canyon. Nevertheless, in 2018, the same government department published a list of 35 minerals considered to be important to the country''s economy and national security. Among the designated substances was uranium, which is known to be present in many areas near the Grand Canyon and which is instrumental in powering nuclear power stations and nuclear submarines. Despite earlier regulatory efforts, conservationists worried when the list appeared that ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 58% of its users answer it correctly, in 1:14 on average; the middle half of correct answers take 49s to 1:51.',
  '[
    {"label": "A", "body": "the use of uranium in energy production would threaten ecosystems distant from the Grand Canyon."},
    {"label": "B", "body": "publication of a new list of minerals would automatically cancel the 2012 ban on new mining claims near the Grand Canyon."},
    {"label": "C", "body": "current uranium mining had caused irreparable harm to wildlife in the areas bordering the Grand Canyon."},
    {"label": "D", "body": "the public lands near the Grand Canyon might be utilized for uranium mining in the near future."}]'::jsonb,
  'D', 'Why D is correct: The 2012 ban protected land bordering the Grand Canyon, but the 2018 list named uranium, which is found near the canyon, as important to the economy and national security. "Despite earlier regulatory efforts" signals a worry that the protection might not hold. The logical concern is that the land could be opened to uranium mining.

Why the others are wrong
A: The text is about land near the Grand Canyon. It never mentions ecosystems far away.
B: The text calls the list a statement of which minerals are important. Nothing suggests that publishing it would cancel the ban automatically, so this is too strong.
C: The text describes a ban on new claims and a possible future risk. It gives no evidence of harm already done to wildlife.',
  'published', 'inferences');

-- Q31 · Communitas
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q31', 'information_and_ideas',
  'One common element of rites of passage is the use of separation as a way to transform the members of the group. Individuals are secluded from family members for the sake of completion of a ritual—a process used in many cases to create an understanding of the community itself. Ironically, a separation of people often creates some sort of "communitas": a sense of community that arises among the people who are present. Because the participants are all undergoing the ritual, they feel ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 59% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 47s to 1:49.',
  '[
    {"label": "A", "body": "feelings of loneliness that are gradually replaced by a renewed sense of purpose."},
    {"label": "B", "body": "a common drive and need, as societal and emotional forces bind them together."},
    {"label": "C", "body": "a spirit of cooperation that helps to integrate distant communities."},
    {"label": "D", "body": "an urge to form a new community instead of returning to their earlier lifestyle."}]'::jsonb,
  'B', 'Why B is correct: The text defines "communitas" as a sense of community among the people present, and "because" ties the missing feeling to the fact that they are "all undergoing the ritual." A shared experience would give them a common drive and need that binds them together, which is what communitas describes.

Why the others are wrong
A: The text says separation creates a sense of community. It never mentions loneliness or a renewed sense of purpose.
C: The bond described is among the participants themselves. Nothing suggests that it joins distant communities.
D: The ritual is used "to create an understanding of the community itself." The text never says participants want to leave their earlier lives and start a new community.',
  'published', 'inferences');

-- Q32 · China's Postclassical dynasties
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q32', 'information_and_ideas',
  'Prevalent among casual readers of history, the idea that China remained isolated during periods of dynastic rule arises from an undue emphasis on the country''s most recent governing dynasties. It is true that the Qing Dynasty enjoyed a long reign (1644 to 1912 CE) and at times pursued policies aimed at strictly limiting China''s contact with the rest of the world. Yet, the influence of Qing governance on China''s history should not overshadow the influential but sharply contrasting approach of the major dynasties of China''s Postclassical Age (roughly 500 to 1500 CE), as many of these governments ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 60% of its users answer it correctly, in 1:20 on average; the middle half of correct answers take 53s to 2:00.',
  '[
    {"label": "A", "body": "adopted policies that grew more isolationist as the Postclassical Age itself progressed."},
    {"label": "B", "body": "embraced communication with the rest of the world, though this priority was undermined by the frequent replacement of one dynasty with another."},
    {"label": "C", "body": "accepted and in fact often promoted forms of contact between China and other countries."},
    {"label": "D", "body": "pursued isolationism primarily as a means of avoiding conflict with other world powers."}]'::jsonb,
  'C', 'Why C is correct: The text argues against the idea that China was always isolated under its dynasties. It grants that the Qing at times strictly limited outside contact, then says the Postclassical dynasties took a "sharply contrasting approach." The opposite of limiting contact is accepting and promoting it.

Why the others are wrong
A: Growing more isolationist would resemble the Qing approach, not contrast sharply with it.
B: The first half fits, but the text says nothing about changes of dynasty undermining contact, and that point would weaken the contrast the author is drawing.
D: Pursuing isolationism for any reason would make these dynasties similar to the Qing, not sharply different. The text also never mentions avoiding conflict.',
  'published', 'inferences');

-- Q33 · Haussmann's Paris
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q33', 'information_and_ideas',
  'Paris''s current cityscape of cafe-lined avenues and broad thoroughfares was in large part the work of Baron Georges-Eugène Haussmann, the official whom Emperor Napoleon III chose to rebuild the city. Between 1853 and 1870, when he served as France''s influential Prefect of the Seine, Haussmann transformed what had been a city of abundant, dingy, oddly-angled side streets; his new and orderly network of boulevards was accompanied by a modernized system of gutters and sewers. Overall, Haussmann''s vision combined ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 1:22 on average; the middle half of correct answers take 51s to 2:05.',
  '[
    {"label": "A", "body": "infrastructure improvements with easily navigated streets."},
    {"label": "B", "body": "a refined aesthetic sensibility with advanced building technology."},
    {"label": "C", "body": "appreciation for the past with modern theories of urban planning."},
    {"label": "D", "body": "rigorous urban design with an emphasis on leisure and social interaction."}]'::jsonb,
  'A', 'Why A is correct: "Overall" signals a summary of what the text has just described. Haussmann replaced "oddly-angled side streets" with an "orderly network of boulevards," which would be easier to navigate, and he added "a modernized system of gutters and sewers," which is an infrastructure improvement. A names both parts.

Why the others are wrong
B: The text describes streets and sewers. It does not discuss Haussmann''s artistic taste or the technology used in buildings.
C: Haussmann transformed the old city rather than preserving it, so the text shows no appreciation for the past.
D: The orderly boulevards fit rigorous design, but the cafes are only part of a description of Paris today. The text never says that leisure or social interaction was one of Haussmann''s goals.',
  'published', 'inferences');

-- Q34 · Chronicle of a Summer
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q34', 'information_and_ideas',
  'With its basis in casual interviews, Jean Rouch and Edgar Morin''s film Chronicle of a Summer (1961) yields unexpected insights. Using a simple question—"Are you happy?"—the filmmakers succeed in gleaning much personal information from the film''s participants. The initial scenes feature quick sound bites of pedestrians whose names we do not learn. However, they represent a good cross section of French culture: a policeman, an elderly man, and a mechanic and his wife. Because neither the camera nor the interviewers seem intrusive in these scenes, ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 41s to 1:35.',
  '[
    {"label": "A", "body": "the participants frequently interact with one another while the filmmakers are filming."},
    {"label": "B", "body": "several participants decline to provide personal information."},
    {"label": "C", "body": "some of the commentary on happiness is incoherent."},
    {"label": "D", "body": "the reactions of the various participants do not seem coaxed."}]'::jsonb,
  'D', 'Why D is correct: "Because" means the blank must be a result of the camera and interviewers not seeming intrusive. People who do not feel pressed or intruded upon would answer naturally, so their reactions would not seem coaxed, or drawn out of them by pressure.

Why the others are wrong
A: The text describes quick interviews with separate pedestrians. It gives no sign that they interact with one another, and an unobtrusive camera would not cause that.
B: The text says the filmmakers "succeed in gleaning much personal information." Unintrusive interviewers would also make people more willing to share, not less.
C: Nothing in the text suggests that any answers are hard to follow, and an unobtrusive camera would not make them so.',
  'published', 'inferences');

-- Q35 · Doris Duke
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q35', 'information_and_ideas',
  'Doris Duke (1912–1993) was a woman who, in some respects, maintained a very private life. Her father''s only child, Doris was only twelve years old when he died, and many dubbed her "the richest girl in the world" on account of her considerable inheritance. Duke did not believe that a life of financial privilege excused her from involvement in the lives of the less fortunate: she championed environmental conservation, medical research, and child welfare as central to her philanthropic legacy. Unsurprisingly, the Doris Duke Foundation currently ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 58% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 44s to 1:45.',
  '[
    {"label": "A", "body": "provides the public with historical materials that clarify key points of Duke''s life story."},
    {"label": "B", "body": "works to counter misconceptions about the true extent of Duke''s philanthropic projects."},
    {"label": "C", "body": "prioritizes child welfare projects as more feasible and cost efficient than medical research projects."},
    {"label": "D", "body": "endeavors to involve concerned citizens in environmental conservation initiatives."}]'::jsonb,
  'D', 'Why D is correct: "Unsurprisingly" signals that the foundation''s present work follows from what the text has just said. Duke championed "environmental conservation" as central to her philanthropic legacy, so a foundation in her name that involves people in conservation is just what a reader would expect.

Why the others are wrong
A: The text says Duke kept "a very private life" in some respects and never suggests that the foundation shares her life story. Its expected focus is her causes.
B: The text mentions no misconceptions about her giving, so there is nothing for the foundation to counter.
C: The text lists child welfare and medical research side by side as causes she championed. It never ranks them or compares their costs.',
  'published', 'inferences');

-- Q36 · The Anxiety of Influence
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q36', 'information_and_ideas',
  'In his 1973 study The Anxiety of Influence, Harold Bloom investigated questions of poetic style and tradition that had long been of interest to professional literary scholars. To do so, he developed a system of jargon for explaining how poetic inspirations function from poet to poet and from generation to generation. Bloom''s use of an ornate system of specialized terms can be perplexing, especially because Bloom later became famous for popularizing literary classics in thoughtful yet plainspoken essays. Thus, the style of The Anxiety of Influence is best understood as ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 39% of its users answer it correctly, in 1:27 on average; the middle half of correct answers take 58s to 2:08.',
  '[
    {"label": "A", "body": "helpful in expanding Bloom''s readership beyond professional scholars."},
    {"label": "B", "body": "different from the plainspoken style associated with Bloom''s essays on literary classics."},
    {"label": "C", "body": "confusing despite Bloom''s attempts to clarify his terminology."},
    {"label": "D", "body": "central to Bloom''s consistent goal of popularizing literary classics."}]'::jsonb,
  'B', 'Why B is correct: The text sets two styles side by side. The Anxiety of Influence uses "an ornate system of specialized terms," while Bloom''s famous essays are "thoughtful yet plainspoken." "Thus" calls for a conclusion drawn from that contrast: the style of the 1973 study differs from the style of the essays.

Why the others are wrong
A: The text ties the book to questions that interest "professional literary scholars" and calls its terms perplexing. Nothing suggests that its style drew in other readers.
C: The text says the terms "can be perplexing," but it never says that Bloom tried to clarify them.
D: The plainspoken essays are what popularized the classics. The jargon of the 1973 study is presented as a contrast to that work, not as part of it.',
  'published', 'inferences');

-- Q37 · Cooperative mimicry
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q37', 'information_and_ideas',
  'Shi-Mao Wu and Jiang-Yun Gao, two ecology researchers from China''s Yunnan University, reported what may be an unprecedented phenomenon: cooperative mimicry. In a rainforest, a male and a female crab spider were found positioned so that together they resembled a flower; according to Wu and Gao, the spiders may have been cooperating to camouflage themselves and, thus, using a strategy that had not yet been observed in other animals. However, the researchers'' thesis would be disproven if ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 74% of its users answer it correctly, in 59s on average; the middle half of correct answers take 38s to 1:31.',
  '[
    {"label": "A", "body": "cooperative mimicry continues to be observed in the same species of spider."},
    {"label": "B", "body": "the arrangement of the spiders had been accidental rather than intentional."},
    {"label": "C", "body": "the spiders are discovered to be members of a rare species."},
    {"label": "D", "body": "organisms other than animals display cooperative mimicry."}]'::jsonb,
  'B', 'Why B is correct: Wu and Gao''s thesis is that the two spiders were "cooperating to camouflage themselves." Cooperation means that the pair took up their positions as a shared strategy. If the arrangement was only an accident, the spiders were not cooperating, and the thesis fails.

Why the others are wrong
A: Seeing the same behavior again in this species would support the thesis, not disprove it.
C: How rare the species is has no bearing on whether the two spiders were cooperating.
D: The thesis says that the strategy had not been observed in other animals. Finding it in organisms that are not animals would not contradict that claim.',
  'published', 'inferences');

-- Q38 · Gary Soto
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q38', 'information_and_ideas',
  'Gary Soto has spent his career creating meticulously detailed narratives of Mexican American life, especially in California''s San Joaquin Valley. His intensely visceral poetry for adults and his plainspoken short fiction for younger readers have earned him a devoted following, even though his online presence is minimal. In the mid-2020s, the author page garysoto.com featured little more than a mailing address, a few photos, and a link to Soto''s Instagram account—which itself featured only a handful of images. Soto''s limited digital media presence is apparently a ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 61% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 42s to 1:31.',
  '[
    {"label": "A", "body": "significant drawback that will prevent his ideas on fiction and poetry from reaching new readers."},
    {"label": "B", "body": "minor influence on his ability to secure and maintain an audience for his writing."},
    {"label": "C", "body": "liability that Soto himself is likely to address in order to expand his audience of readers."},
    {"label": "D", "body": "core element of Soto''s reputation as a candid observer of everyday life."}]'::jsonb,
  'B', 'Why B is correct: The text says Soto''s writing has "earned him a devoted following, even though his online presence is minimal." If he built and kept that following with so little online, then his digital presence must matter little to his ability to find and hold readers.

Why the others are wrong
A: Soto has a devoted following despite his small online presence, so the text does not support calling it a significant drawback.
C: Nothing in the text suggests that Soto sees his online presence as a problem or plans to change it.
D: The text credits his following to his poetry and fiction. It never ties his reputation to how little he posts online.',
  'published', 'inferences');

-- Q39 · Gharials
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q39', 'information_and_ideas',
  'Related to crocodile species and found in rivers of northern India and Nepal, the gharial deploys its long, thin snout and roughly 110 sharp teeth to catch fish. From the extent of specialization exhibited, a gharial''s snout may seem like a more "evolved" version of a crocodile''s. It is true that a gharial has a somewhat more niche diet than does a typical crocodile, which uses its more massive, thicker snout to apply crushing brute force to prey sources that a gharial could not overcome. Yet gharials and crocodiles diverged from a common ancestor well before either animal developed its current mouth and jaw structures; thus, ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 48s to 1:45.',
  '[
    {"label": "A", "body": "prey sources consumed by gharials are normally shunned by crocodiles."},
    {"label": "B", "body": "crocodiles and gharials should not be seen as related."},
    {"label": "C", "body": "the gharial''s current snout is not a more evolved version of the crocodile''s current snout."},
    {"label": "D", "body": "the geographic range of gharials is much smaller than that of crocodiles."}]'::jsonb,
  'C', 'Why C is correct: The text raises the idea that a gharial''s snout may "seem like a more ''evolved'' version of a crocodile''s," then uses "yet" to push back. The two animals split from a common ancestor "well before either animal developed its current mouth and jaw structures." Each snout therefore developed separately, so one cannot be an improved version of the other.

Why the others are wrong
A: The text says crocodiles can take prey that gharials cannot. It never says that crocodiles avoid the fish that gharials eat.
B: The text says outright that gharials are "related to crocodile species," and a common ancestor confirms it.
D: The text says where gharials live but does not compare ranges, and the timing of the split would not lead to a point about geography.',
  'published', 'inferences');

-- Q40 · Seeing around corners
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q40', 'information_and_ideas',
  'A camera system that can "see around" obstacles such as sharply-angled corners was developed by Genevieve Gariepy and colleagues, though the camera''s dependence on movement limits the sorts of things that can be recorded. As explained in a 2015 article in Nature Photonics, the apparatus sends out a rapid series of laser pulses; by scattering off surfaces such as floors and then off hidden objects, these pulses allow the camera to track moving targets by registering changes in position. By this logic, the camera would not be useful in recording ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 71% of its users answer it correctly, in 59s on average; the middle half of correct answers take 39s to 1:28.',
  '[
    {"label": "A", "body": "an object that a person is moving back and forth in front of the camera."},
    {"label": "B", "body": "two people who are walking around behind a sharp corner."},
    {"label": "C", "body": "a person who is both standing still and obscured by a thick wall."},
    {"label": "D", "body": "an object that is moving in front of the camera and then turns a sharp corner."}]'::jsonb,
  'C', 'Why C is correct: The text says the camera has a "dependence on movement" and tracks targets "by registering changes in position." A person who is standing still does not change position, so the camera would have nothing to register, and the wall means that the person could not simply be seen directly.

Why the others are wrong
A: The object is moving back and forth, so its position changes in the way the camera needs.
B: The people are walking, and seeing around sharp corners is exactly what the camera was built to do.
D: The object keeps moving, and turning a corner does not put it beyond a camera that can "see around" corners.',
  'published', 'inferences');

-- Q41 · Unsold baked goods
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q41', 'information_and_ideas',
  'Charitable organizations play an important role in reducing food waste: fresh food that a business no longer desires to sell can be distributed to those in need. Frequently, bakeries and cafes that sell freshly-baked goods will produce items that they do not manage to sell in a single day. Normally, these businesses will not hold the goods overnight and will opt to bake new bread, rolls, and pastries instead. Rather than throwing out food at the end of a business day, a bakery could readily reduce food waste by ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 93% of its users answer it correctly, in 50s on average; the middle half of correct answers take 34s to 1:16.',
  '[
    {"label": "A", "body": "selling several types of food alongside baked goods."},
    {"label": "B", "body": "allowing a charitable organization to find distribution for unsold baked goods."},
    {"label": "C", "body": "urging its customers to donate to charitable organizations that address a variety of different causes."},
    {"label": "D", "body": "producing more baked goods at substantially higher price points."}]'::jsonb,
  'B', 'Why B is correct: The text opens by saying that charitable organizations help cut food waste by distributing fresh food that a business no longer wants to sell. It then describes bakeries left with unsold goods at the end of the day. Letting a charity distribute those goods applies the opening point directly to the bakery''s problem.

Why the others are wrong
A: Selling other kinds of food would do nothing about the baked goods left over at the end of the day.
C: Customers'' donations to charities with various causes would not keep the bakery''s unsold food from being thrown out.
D: Baking more and charging more would probably leave more goods unsold, which would add to the waste.',
  'published', 'inferences');

-- Q42 · Cézanne's landscapes
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q42', 'information_and_ideas',
  'Critics repeatedly point to how the works of Post-Impressionist painter Paul Cézanne (1839–1906) achieve a sense of "substance" or a "sculptural" property by reducing natural forms to geometric shapes, each one constructed from emphatic brushstrokes. Equally important, though, is what Cézanne''s paintings don''t show in order to conjure such impressions of physical mass. Several important Cézanne landscapes block out the sky entirely, thus depriving the depicted terrain of a sense of open space; natural forms from rocks to embankments to tree trunks are in this manner given a sense of prominence that, in pushing them towards the viewer, has the effect of ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 38% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 46s to 1:56.',
  '[
    {"label": "A", "body": "making features of the natural world appear to be larger and more massive than they in fact are when encountered in reality."},
    {"label": "B", "body": "emphasizing the \"geometric\" properties of these forms while making their identities within a given landscape difficult to properly specify."},
    {"label": "C", "body": "rendering the sky itself interchangeable with the features of the depicted terrain."},
    {"label": "D", "body": "heightening the illusion that these painted forms are in fact substantial physical forms."}]'::jsonb,
  'D', 'Why D is correct: The text is about how Cézanne''s paintings create a sense of "substance" and "impressions of physical mass." Leaving out the sky is presented as another way to "conjure such impressions." Pushing rocks, embankments and tree trunks toward the viewer therefore strengthens the illusion that they are solid physical things.

Why the others are wrong
A: The text says the forms gain prominence and seem to have mass. It never says that they look bigger or heavier than real rocks and trees do.
B: The text can still name the forms as rocks, embankments and tree trunks, so nothing suggests that they are hard to identify.
C: The sky is blocked out of these landscapes entirely, so it is absent, not interchangeable with the terrain.',
  'published', 'inferences');

-- Q43 · Brief ads
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q43', 'information_and_ideas',
  'Much discussion of the efficacy of repeated exposure to advertisements focuses on whether the ads meaningfully promote brand awareness or simply become bothersome. Departing from this emphasis, a 2025 study by Millie Elsen, Rik Pieters, and Michel Wedel considers how long a given ad must be seen for viewers to recognize what is being advertised. For these authors, repeated exposures that fall short of this threshold will do little to improve a consumer''s opinion of a given product, since viewing a series of overly brief ads might fail to establish either the virtues of the item being advertised or even the identity of the item itself, suggesting that ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 43% of its users answer it correctly, in 1:24 on average; the middle half of correct answers take 53s to 2:05.',
  '[
    {"label": "A", "body": "a viewer who witnesses several overly brief ads for a new product may find these both more bothersome and less informative than a single extended ad for the same product."},
    {"label": "B", "body": "viewing a relatively long ad that presents a product in ambiguous terms is preferable to viewing several shorter informative ads dedicated to the same product."},
    {"label": "C", "body": "a viewer who encounters numerous overly brief ads for a given product may not develop a worse opinion of the product but is unlikely to be more inclined to purchase the product itself."},
    {"label": "D", "body": "products that are easily explained to prospective buyers should be advertised with numerous overly brief ads in order to promote brand awareness rather than to stimulate actual purchases."}]'::jsonb,
  'C', 'Why C is correct: The text says that repeated exposures below the threshold "do little to improve a consumer''s opinion," because the viewer may not learn what is good about the item or even what it is. That describes ads with little effect, not ads that do harm. So the viewer may not think worse of the product but is unlikely to be any keener to buy it.

Why the others are wrong
A: The text says the study departs from the question of whether ads are bothersome, so it gives no support for calling brief ads more bothersome.
B: The problem with overly brief ads is that they fail to inform. An ambiguous long ad could fail in the same way, so the text does not favor it over informative ads.
D: The text says that overly brief ads may not even establish what the item is, so they would be a poor way to promote brand awareness.',
  'published', 'inferences');

-- Q44 · Parrot longevity
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q44', 'information_and_ideas',
  'Multiple factors explain why large parrots such as macaws enjoy exceptional longevity, with some individuals living for 50 years or more. Advantages in intelligence and adaptability may partially explain how so many species consistently locate food and evade predators, thus increasing the odds of long-term survival. Still, these assets are best understood as coexisting with advantages arising at a genetic level: a 2018 study found distinctive changes in 344 genes in parrots and other long-lived birds, and some of these genes are involved in limiting cancer and cellular aging. Indeed, it is sensible to assume that parrots ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 46s to 1:40.',
  '[
    {"label": "A", "body": "might not live as long without these genetic traits, regardless of aptitudes such as high intelligence."},
    {"label": "B", "body": "continue to develop new combinations of advantageous genes as a result of environmental stresses."},
    {"label": "C", "body": "achieve longevity by enduring extended periods of relatively fragile health."},
    {"label": "D", "body": "are becoming more abundant than birds with shorter lifespans."}]'::jsonb,
  'A', 'Why A is correct: The text says intelligence and adaptability only "partially explain" survival and work alongside genetic advantages, some of which help limit cancer and cellular aging. If those genes contribute to long life, then parrots without them might die sooner, however intelligent they were.

Why the others are wrong
B: The text describes genetic traits that parrots already have. It says nothing about new gene combinations or environmental stress.
C: Genes that limit cancer and cellular aging point to lasting good health, not to long periods of fragile health.
D: The text is about how long parrots live, not how many there are. It makes no comparison of numbers.',
  'published', 'inferences');

-- Q45 · Take Me (I'm Yours)
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q45', 'information_and_ideas',
  'The Jewish Museum designed its 2016–2017 exhibition Take Me (I''m Yours) to function somewhat like a gift shop—except that, here, all the gifts were free. Visitors were encouraged to carry plastic bags through the exhibition and take home all sorts of small mementos. Many of the artworks in Take Me (I''m Yours) were made up of repeated units, as in the expanse of candies in red, silver, and blue wrappers that comprises Felix Gonzalez-Torres''s "Untitled" (USA Today). The expectation, for this one work, was that museumgoers would ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 47% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 39s to 1:38.',
  '[
    {"label": "A", "body": "appreciate Gonzalez-Torres''s work from a distance."},
    {"label": "B", "body": "recognize the symbolic value of Gonzalez-Torres''s color choices."},
    {"label": "C", "body": "pick up and take home a few of the candies that make up Gonzalez-Torres''s work."},
    {"label": "D", "body": "form their own interpretations of a work most easily understood as a critique of gift-giving."}]'::jsonb,
  'C', 'Why C is correct: The text says the exhibition worked like a gift shop where "all the gifts were free" and that visitors were encouraged to "take home all sorts of small mementos." The work described is made of many small candies, so visitors would be expected to treat them like the other mementos and take a few.

Why the others are wrong
A: Staying at a distance is the opposite of what the exhibition encouraged, which was handling and taking the items.
B: The text names the colors but says nothing about what they mean or whether visitors were meant to work that out.
D: The exhibition was built around free gifts. The text never suggests that this work criticizes gift-giving.',
  'published', 'inferences');

-- Q46 · Choosing Not Choosing
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q46', 'information_and_ideas',
  'Classic nineteenth-century literature from the United States frequently emphasizes individualistic impulses and assertions of personal will, though not all works from this period should be characterized in this manner. Scholars such as Sharon Cameron, author of the book Choosing Not Choosing, have proved to be well aware of this fact. Rather than celebrating aggressive self-reliance, nineteenth-century writers like Emily Dickinson—a repeated focus of Cameron''s analysis—find complexity in the act of retreating from the world or even from the act of making choices. It is thus best to characterize this branch of US literature as ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 65% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 42s to 1:43.',
  '[
    {"label": "A", "body": "based on a writing style that celebrates self-denial at the expense of complexity."},
    {"label": "B", "body": "rightly celebrated for qualities that it shares with literature from other traditions."},
    {"label": "C", "body": "most interesting to those scholars who are drawn to unconventional forms of writing."},
    {"label": "D", "body": "to some extent reliant on approaches other than assertive or domineering individualism."}]'::jsonb,
  'D', 'Why D is correct: The text says that not all nineteenth-century US literature stresses "assertions of personal will." Writers like Dickinson do not celebrate "aggressive self-reliance" but explore retreat and the refusal to choose. This branch of literature therefore relies, at least in part, on something other than assertive individualism.

Why the others are wrong
A: The text says these writers "find complexity" in retreat, so complexity is not given up.
B: The text discusses only literature from the United States. It makes no comparison with other traditions.
C: The text mentions one scholar who studies this writing. It does not say which scholars find it most interesting or call its forms unconventional.',
  'published', 'inferences');

-- Q47 · Seawater-soluble plastic
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q47', 'information_and_ideas',
  'Soluble plastics take a few different forms; for instance, some plastics within this category dissolve when placed in water heated to temperatures of 80 degrees Celsius or higher. More recently, scientists associated with Japan''s RIKEN Center for Emergent Matter Science developed a soluble plastic of a different sort. According to Takuzo Aida, the lead researcher of the relevant study, this plastic product can begin dissolving upon contact with seawater. Providing that the plastic achieves widespread adoption, this substance could prevent the further spread of plastic pollution if it is ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 1:30 on average; the middle half of correct answers take 57s to 2:12.',
  '[
    {"label": "A", "body": "engineered to dissolve most rapidly in the presence of water with an unusually high salt concentration."},
    {"label": "B", "body": "repurposed as an important component of disposable objects that normally contain very little plastic."},
    {"label": "C", "body": "adjusted to respond to comparatively high water temperatures as well as to high salt concentrations in water."},
    {"label": "D", "body": "used to manufacture plastic products that would normally congest bodies of salt water."}]'::jsonb,
  'D', 'Why D is correct: The new plastic''s useful property is that it "can begin dissolving upon contact with seawater." It would cut pollution most directly if it replaced the plastic in products that usually end up clogging the sea, since those products would then dissolve there instead of building up.

Why the others are wrong
A: The plastic already dissolves in ordinary seawater. Tuning it for unusually salty water would not help in most of the places where plastic collects.
B: Adding it to objects that contain very little plastic would not replace the plastic that causes the pollution.
C: Seawater is not normally hot, so a response to high temperatures would add nothing to the plastic''s ability to dissolve in the sea.',
  'published', 'inferences');

-- Q48 · Erving Goffman
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q48', 'information_and_ideas',
  'The best-known edition of The Presentation of Self in Everyday Life by sociologist Erving Goffman appeared in 1959. With this text, Goffman performed an analysis of how gestures and habits can help people to fit into public settings. Yet, with a later book, Goffman changed some of the emphasis of his sociological project. Stigma: Notes on the Management of Spoiled Identity was published in 1963 and reoriented Goffman''s discussion to the ways in which people depart from social standards, with detrimental outcomes. If this understanding of Goffman''s work is correct, then ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 51% of its users answer it correctly, in 46s on average; the middle half of correct answers take 26s to 1:19.',
  '[
    {"label": "A", "body": "Goffman''s research moved away from sociological questions soon after 1959."},
    {"label": "B", "body": "several of the behaviors assessed in The Presentation of Self in Everyday Life were given further consideration in Stigma: Notes on the Management of Spoiled Identity."},
    {"label": "C", "body": "Goffman shifted some of his focus from fitting in socially to failing to fit in at some point between 1959 and 1963."},
    {"label": "D", "body": "much of the research in Goffman''s 1963 book focuses exclusively on private, rather than public, interactions."}]'::jsonb,
  'C', 'Why C is correct: The text says the 1959 book looked at how people "fit into public settings," while the 1963 book turned to how people "depart from social standards." If that is right, some of Goffman''s attention moved from fitting in to failing to fit in between those two dates.

Why the others are wrong
A: The text says that only "some of the emphasis of his sociological project" changed. The later book is still sociology.
B: The text describes a change in emphasis. It never says that the same behaviors were examined again in the second book.
D: The text does not say that the 1963 book is about private interactions, and nothing supports the word "exclusively."',
  'published', 'inferences');

-- Q49 · Carpet patterns
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q49', 'information_and_ideas',
  'Interior designers recognize that the design of a carpet, though indeed entering into a meaningful relationship with obvious design properties such as the coloration of a room and its other furnishings, can become instrumental in guiding the spatial experience of that same room. While a carpet pattern anchored by a few large shapes tends to guide a person through a space, a pattern functioning as an aggregation of many minuscule shapes tends to bring a person to a state of stasis rather than spatial exploration. In this regard, the scaling of a pattern proves especially important: a carpet pattern of adjacent triangles, for instance, could ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 68% of its users answer it correctly, in 1:22 on average; the middle half of correct answers take 51s to 2:05.',
  '[
    {"label": "A", "body": "stimulate a lesser degree of movement through a space if each triangle is a few square inches in area than if each triangle is a few square feet in area."},
    {"label": "B", "body": "progressively cause an individual to be more inclined to move through space if the length of each triangle is increased and the width of each triangle is decreased."},
    {"label": "C", "body": "lead to a design configuration that exhibits a relatively low degree of dynamism if figures other than triangles are incorporated into the pattern itself."},
    {"label": "D", "body": "inform the spatial experience of a single room only if the other items in the room itself mostly avoid patterns consisting of small triangles."}]'::jsonb,
  'A', 'Why A is correct: The text says that a few large shapes tend to guide a person through a space, while many minuscule shapes tend to bring a person to "a state of stasis." "Scaling" is the key idea, so the triangles example should compare sizes. Triangles of a few square inches would encourage less movement than triangles of a few square feet.

Why the others are wrong
B: This changes the proportions of each triangle, making it longer and narrower. The text is about how large the shapes are, not how they are proportioned.
C: The text links stillness to small shapes, not to mixing triangles with other figures.
D: The text says a carpet relates to a room''s other furnishings, but it never says that its effect depends on those items avoiding small triangles.',
  'published', 'inferences');

-- Q50 · Paul Revere Williams
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q50', 'information_and_ideas',
  'Groundbreaking architect Paul Revere Williams was the first African American to become a member of the American Institute of Architects, but Williams, though eager to advocate for other Black architects, was often guided by concerns other than African American history in crafting his individual buildings. Over a career of about 50 years, Williams designed homes with sweeping patios and grand staircases, prioritizing dramatic effects that could be achieved even in moderately-sized buildings. Accordingly, Williams''s houses are particularly notable for their ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 61% of its users answer it correctly, in 50s on average; the middle half of correct answers take 30s to 1:19.',
  '[
    {"label": "A", "body": "uses of new and efficient building materials."},
    {"label": "B", "body": "adherence to principles formulated by the American Institute of Architects."},
    {"label": "C", "body": "allusions to buildings by earlier Black architects."},
    {"label": "D", "body": "combined sense of spectacle and resourcefulness."}]'::jsonb,
  'D', 'Why D is correct: "Accordingly" means that the blank follows from the design details just given. "Sweeping patios and grand staircases" and "dramatic effects" show a sense of spectacle, and achieving those effects "even in moderately-sized buildings" shows resourcefulness.

Why the others are wrong
A: The text describes patios, staircases and dramatic effects. It never mentions building materials.
B: The text says that Williams was a member of the Institute, not that his designs followed any principles it set.
C: The text says that Williams was "often guided by concerns other than African American history" in his buildings, which points away from allusions to earlier Black architects.',
  'published', 'inferences');

-- Q51 · V. S. Gaitonde
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q51', 'information_and_ideas',
  'Educated around the time India became an independent nation and guided by the tenets of European modernism, abstract painter Vasudeo Santu Gaitonde was directed by an unlikely combination of influences. The ideas and artforms that shaped him—Zen Buddhism, East Asian calligraphy, and German avant-garde art among them—were fundamental to paintings capable of recalling disparate sources simultaneously. Indeed, critics have noted that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 47% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 41s to 1:45.',
  '[
    {"label": "A", "body": "Gaitonde''s attempts to fuse European and Asian influences are less satisfying than his works that predominantly allude to his Indian heritage."},
    {"label": "B", "body": "Gaitonde paintings premised on Asian art nonetheless allude to experimental European art."},
    {"label": "C", "body": "Gaitonde''s idiomatic manner of working with color and shape makes specific cultural references impossible to discern in his most powerful works."},
    {"label": "D", "body": "Gaitonde gravitated away from European models and Asian conventions as his approach to abstract painting matured."}]'::jsonb,
  'B', 'Why B is correct: "Indeed" signals that the blank supports the point just made: Gaitonde''s paintings can recall "disparate sources simultaneously." The sources named are both Asian (Zen Buddhism, calligraphy) and European (German avant-garde art). Paintings based on Asian art that also allude to experimental European art are an example of exactly that.

Why the others are wrong
A: The text never judges one group of paintings to be better than another, and it calls the mix of influences "fundamental" to his work.
C: The text says that his paintings are "capable of recalling" their sources, so the references can be discerned.
D: The text presents these influences as central to his paintings. It never says that he moved away from them.',
  'published', 'inferences');

-- Q52 · The Waste Land and "The Hollow Men"
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q52', 'information_and_ideas',
  'Discussed frequently in terms of its reliance on "obscure" literary references—so much so that the text, in most editions, comes with notes to trace its myriad allusions—T.S. Eliot''s long poem The Waste Land (1922) has been compared to his significantly shorter poem "The Hollow Men" (1925) both in the density of its allusions and in its ability to provoke readers to think deeply about themes such as widespread alienation in the post-World War I era. "The Hollow Men" has seldom been seen as absolutely requiring notes, though, a fact indicating that ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 40% of its users answer it correctly, in 1:24 on average; the middle half of correct answers take 53s to 2:05.',
  '[
    {"label": "A", "body": "critics tend to find \"The Hollow Men\" less demanding to interpret than The Waste Land."},
    {"label": "B", "body": "the use of notes in The Waste Land is anomalous within Eliot''s poetic practice."},
    {"label": "C", "body": "Eliot''s ability to engage readers is not entirely premised on clarification of his allusions."},
    {"label": "D", "body": "the presence of broader historical content in Eliot''s entire body of poetry renders these writings surprisingly accessible to some readers."}]'::jsonb,
  'C', 'Why C is correct: The text says the two poems are alike in "the density of [their] allusions" and in their power to make readers "think deeply." Yet "The Hollow Men" is seldom seen as needing notes. If it can engage readers without having its many allusions explained, then Eliot''s ability to engage readers does not depend entirely on such explanations.

Why the others are wrong
A: The text says that the poems are comparable in how dense their allusions are. Needing fewer notes does not show that critics find one easier to interpret.
B: The text compares only two poems, which is not enough to say what is unusual across all of Eliot''s poetry.
D: The text does not discuss Eliot''s "entire body of poetry," and it never says that historical content makes the poems easier to read.',
  'published', 'inferences');

-- Q53 · Pokémon
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q53', 'information_and_ideas',
  'Pokémon, the phenomenally popular gaming and anime series based on pursuing, catching, and training fictional creatures, began with a pair of video games and soon branched out into collectable cards featuring its many characters. As the series has expanded in popularity, its roster of creatures (themselves referred to as Pokémon) has expanded accordingly. From 1996 to 1999, there were roughly 150 Pokémon featured in the series. Then, with a 1999 to 2002 expansion of the series, the total number of Pokémon rose by 100 to a grand total of about 250. Successive expansions have appeared with some regularity, bringing the total number of Pokémon, as of 2025, to just around 1025.',
  null,
  'Based on the text, what was true about the Pokémon series before 1999?',
  'medium', 'OnePrep rates this medium: 71% of its users answer it correctly, in 1:26 on average; the middle half of correct answers take 58s to 2:04.',
  '[
    {"label": "A", "body": "It featured some Pokémon that were eliminated to make way for more popular creatures in the various Pokémon expansions."},
    {"label": "B", "body": "It contained numerous Pokémon that were retained in the 1999 to 2002 expansion."},
    {"label": "C", "body": "Many of the Pokémon available had circulated exclusively in anime form before 1996."},
    {"label": "D", "body": "Training Pokémon was a greater priority than capturing Pokémon in most games using this series."}]'::jsonb,
  'B', 'Why B is correct: The text says there were roughly 150 Pokémon from 1996 to 1999 and that the next expansion raised the total "by 100 to a grand total of about 250." Adding 100 to 150 gives 250 only if the original creatures were still being counted, so the early Pokémon were kept in the 1999 to 2002 expansion.

Why the others are wrong
A: The numbers only go up, by the full size of the expansion. Nothing suggests that any creatures were removed.
C: The text says the series began with video games and gives no information about Pokémon before 1996.
D: The text lists pursuing, catching and training together. It never says which one mattered more.',
  'published', 'inferences');

-- Q54 · Fruit fly brain map
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q54', 'information_and_ideas',
  'The human brain contains billions of neurons, while the brain of one fruit fly species, Drosophila melanogaster, houses 130,000 to 140,000 of these nerve cells. Mapping the locations and connections of D. melanogaster neurons was thus a comparatively simple task for the researchers who completed this task in 2024. Yet for the international team of scientists behind this pursuit, understanding the wiring of the brain of a single fruit fly species—though a challenge in its own way—was never the sole goal. A map of the neurons in D. melanogaster could offer new insights into the working of the human brain, even though ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 1:01 on average; the middle half of correct answers take 39s to 1:32.',
  '[
    {"label": "A", "body": "important information about the nerve cells in the brain of D. melanogaster remains unverified."},
    {"label": "B", "body": "very few of the neurons found in the brain of D. melanogaster have exact equivalents among the neurons in the human brain."},
    {"label": "C", "body": "fully charting the human brain itself would require consideration of a vastly larger number of neurons."},
    {"label": "D", "body": "the 2024 project involving the brain of D. melanogaster took longer than expected."}]'::jsonb,
  'C', 'Why C is correct: "Even though" calls for a fact that contrasts with the idea that the fly map could help explain the human brain. The text supplies one at the start: the human brain has "billions of neurons," while the fly brain has 130,000 to 140,000. The map could be useful even though charting the human brain would involve far more neurons.

Why the others are wrong
A: The text says that the mapping was completed in 2024. It never says that important information is still unverified.
B: The text compares how many neurons the two brains have. It says nothing about whether individual neurons match.
D: The text calls the project "comparatively simple" and "a challenge in its own way," but gives no information about how long it was expected to take.',
  'published', 'inferences');

-- Q55 · Cats in ancient China
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q55', 'information_and_ideas',
  'Yu Han, Songmei Hu, and team have set forward a revised timeline for the emergence of domestic cats in China. Before about 200 CE, agricultural communities within China lived alongside the leopard cat, a separate species from the domestic cat that filled niches such as hunting rodent pests but was never in fact domesticated. Leopard cats then disappeared from these communities, and several centuries passed before the domestic cat arrived in China, at some point after 600 CE, by way of the overland trading network known as the Silk Road. The arrival of this species thus did not drive the leopard cat from its niche, nor is there evidence that the two species interbred. Rather, the arrival of the domestic cat may have ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 49s on average; the middle half of correct answers take 28s to 1:26.',
  '[
    {"label": "A", "body": "coincided with a sudden lessening in the volume of trade along the Silk Road around 600 CE."},
    {"label": "B", "body": "allowed the two species to coexist before 200 CE in order to maximize Chinese communities'' ability to eliminate rodent populations."},
    {"label": "C", "body": "reflected the gradual diminution of the need for rodent pest elimination within Chinese agricultural communities."},
    {"label": "D", "body": "kept the leopard cat from returning to its former niche, since communities in China now had another animal that could eliminate rodents."}]'::jsonb,
  'D', 'Why D is correct: "Rather" calls for a different effect from the one just ruled out. The leopard cat had already gone when the domestic cat arrived, so it could not have been driven out. But its old role of hunting rodents was now open to the newcomer. With that niche filled, the leopard cat would have had less chance of coming back.

Why the others are wrong
A: The text says that the domestic cat came by way of the Silk Road. It says nothing about trade falling.
B: The domestic cat arrived after 600 CE, so the two species could not have been living together in China before 200 CE.
C: The text never says that rodents became less of a problem for farming communities.',
  'published', 'inferences');

-- Q56 · The Carnegie Unit
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q56', 'information_and_ideas',
  'Academic progress within the US high school system has frequently been measured according to the Carnegie Unit, a metric developed in 1906 and equivalent to 120 hours of class time spent in the study of a single academic subject. In recent decades, though, educators and education theorists have questioned whether completing a standard Carnegie Unit—often, with one year-long course being equivalent to one Unit in time commitment—is a meaningful sign of topical mastery. After all, these specialists note that some classes ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 56% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 48s to 1:50.',
  '[
    {"label": "A", "body": "entail material that can be taught in terms of basic familiarity but not aptitude within the constraints of 120 hours of instruction."},
    {"label": "B", "body": "resemble, in structure and duration, classes from 1906 and onwards that themselves introduced composite time commitments of roughly 120 hours."},
    {"label": "C", "body": "feature topics that will be straightforward enough for a student to understand within well under 120 hours, making the transition to other overarching learning objectives more likely."},
    {"label": "D", "body": "have changed their daily methods of individual student assessment radically since 1906, even while adhering to the fundamental 120-hour structure prescribed under a single Carnegie Unit."}]'::jsonb,
  'A', 'Why A is correct: "After all" introduces a reason for doubting that a completed Unit is "a meaningful sign of topical mastery." If 120 hours is enough for only basic familiarity with some material, then a student could complete the Unit without mastering the subject.

Why the others are wrong
B: Classes that keep the same length as earlier ones tell us nothing about whether students master the material.
C: If a topic can be understood in well under 120 hours, a student who completes the Unit has probably learned it. That works against the specialists'' doubt.
D: Changes in how students are assessed day to day do not show that 120 hours fails to produce mastery.',
  'published', 'inferences');

-- Q57 · The Tadpole Galaxy
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q57', 'information_and_ideas',
  'Galaxy UGC 10214, the "Tadpole Galaxy," was photographed by the Hubble Space Telescope in 2002; images of this distinctively shaped celestial formation hint at how the signature tail of stars, gas, and dust came to extend from the concentrated galaxy that forms the rounded "head" of the tadpole. Near UGC 10214 is a second, bluish galaxy that passed close enough, at least 100 million years ago, to destabilize many current "tail" star systems in UGC 10214. This second galaxy did not actually collide with most of the affected stars. Instead, its gravity counteracted the gravitational forces that continue to make the "head" of UGC 10214 cohere, causing ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 43% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 41s to 1:53.',
  '[
    {"label": "A", "body": "the tail of the Tadpole Galaxy to expand at the same time that the head of the galaxy continued to contract due to its own gravitational pull."},
    {"label": "B", "body": "the Tadpole Galaxy''s tail to lengthen but not widen over the subsequent 100 million years."},
    {"label": "C", "body": "the star systems that moved away from the head of the Tadpole Galaxy to gravitate to any of several larger galaxies nearby."},
    {"label": "D", "body": "any stars sufficiently loosened from the central gravity of the Tadpole Galaxy to form the galaxy''s tail."}]'::jsonb,
  'D', 'Why D is correct: The text says that the second galaxy''s gravity "counteracted" the forces holding the head together and that it destabilized many stars now in the tail. The result is that stars pulled loose enough from the galaxy''s central gravity ended up forming the tail.

Why the others are wrong
A: The text says that gravity makes the head "cohere," meaning hold together. It never says that the head was contracting.
B: The text says nothing about the tail''s length compared with its width over time.
C: The text mentions only one other galaxy and never says that it is larger. It also places the loosened stars in the tail, not in other galaxies.',
  'published', 'inferences');

-- Q58 · Isabel Allende
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q58', 'information_and_ideas',
  'The novels of Chilean author Isabel Allende have occasionally been criticized as "derivative" of the novels of Gabriel García Márquez, an older Colombian writer who shared Allende''s sense of political consciousness and taste for extravagant symbolism. Criticisms of this sort do not account for some of Allende''s own statements: for her, García Márquez''s "work is immortal." Thus, it may be better to understand Allende''s more "derivative" narrative elements as ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 51% of its users answer it correctly, in 1:07 on average; the middle half of correct answers take 42s to 1:44.',
  '[
    {"label": "A", "body": "bold attempts to upstage García Márquez in achieving artistic \"immortality.\""},
    {"label": "B", "body": "reflections on the role of \"immortal\" art in promoting political causes."},
    {"label": "C", "body": "allusions to multiple authors whose symbolic touches resemble Allende''s own."},
    {"label": "D", "body": "acts of homage that pay direct tribute to García Márquez."}]'::jsonb,
  'D', 'Why D is correct: Allende''s statement that García Márquez''s "work is immortal" shows deep admiration. If critics have overlooked that admiration, then the parts of her novels that resemble his are better seen as deliberate tributes than as mere copying.

Why the others are wrong
A: Her statement praises García Márquez. Nothing suggests that she was trying to outdo him.
B: The text mentions that both writers are politically conscious, but her statement is about the lasting value of his work, not about art promoting causes.
C: The text discusses only one author whom Allende resembles, not several.',
  'published', 'inferences');

-- Q59 · Granovetter and tipping points
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q59', 'information_and_ideas',
  'Sociologist Mark Granovetter''s threshold model, often associated with the idea of a "tipping point," provides one explanation for the forces that drive social change: when a group, even if it represents a minority of a population, becomes sufficiently large to reach a critical mass in favor of a new measure or initiative, the wider adoption of behavior in favor of that change can become nearly inevitable. Critiques of this model can focus less on its persuasiveness than on whether Granovetter''s ideas remove a sense of individual agency from the study of social systems, and even researchers amenable to the theory—for instance, Marc Wiedermann, E. Keith Smith, and team (2020)—acknowledge that interactions among individuals represent an important consideration within "tipping point" occurrences.',
  null,
  'What does the text suggest about critiques of Granovetter''s "tipping point" model?',
  'hard', 'OnePrep rates this hard: 33% of its users answer it correctly, in 1:18 on average; the middle half of correct answers take 49s to 2:02.',
  '[
    {"label": "A", "body": "The popularity of some criticisms of the model proceeds from the argument that conditions of relatively high and relatively low historical change can be difficult to differentiate."},
    {"label": "B", "body": "Advocates of the critiques see the behaviors of crowds and of individuals as impossible to compare."},
    {"label": "C", "body": "Proponents of the critiques seek to promote a revised understanding of critical mass in historical decision-making, not to reject the \"tipping point\" concept entirely."},
    {"label": "D", "body": "Some of those who object to the model''s version of agency nonetheless find the model itself difficult to fundamentally overturn."}]'::jsonb,
  'D', 'Why D is correct: The text says that critiques "can focus less on its persuasiveness than on whether Granovetter''s ideas remove a sense of individual agency." In other words, some critics object to how the model treats agency without putting their effort into showing that the model is unconvincing. That suggests that they find it hard to overturn.

Why the others are wrong
A: The text never discusses telling periods of high and low change apart, or why any criticism is popular.
B: The critics'' concern is that individual agency is left out. The text does not say that they find crowds and individuals impossible to compare.
C: The second half is tempting, but the text never says that critics want to revise the idea of critical mass. Their concern is individual agency.',
  'published', 'inferences');

-- Q60 · Dreams and video games
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q60', 'information_and_ideas',
  'Psychologist Jayne Gackenbach''s research draws potentially surprising parallels between two realms of human experience—dreams and video games. In particular, her work has emphasized the degree to which attributes such as spatial awareness, attention to detail, willingness to take initiative in difficult scenarios, and the ability to mediate or lessen fear responses are common to video game enthusiasts and lucid dreamers. (The latter group is made up of people who are aware that they are dreaming and who can sometimes control their reactions within dreams.) Gackenbach locates pronounced similarities in these categories, an idea that would be supported if ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 47s on average; the middle half of correct answers take 23s to 1:23.',
  '[
    {"label": "A", "body": "instances of lucid dreaming are somewhat infrequent among video game enthusiasts."},
    {"label": "B", "body": "both lucid dreamers and video game enthusiasts exhibit keen awareness of small details."},
    {"label": "C", "body": "video game enthusiasts attain a level of spatial awareness exceeding that typically observed among lucid dreamers."},
    {"label": "D", "body": "lucid dreamers report that their dreams feature scenarios resembling those found in video games."}]'::jsonb,
  'B', 'Why B is correct: Gackenbach''s idea is that certain attributes, including "attention to detail," are "common to video game enthusiasts and lucid dreamers." Evidence that both groups notice small details would show them sharing one of those attributes, which directly supports the idea.

Why the others are wrong
A: This would suggest that the two groups rarely overlap, which does nothing to show that they share attributes.
C: This points to a difference between the groups in spatial awareness, when the idea depends on their being similar.
D: This is about what happens in the dreams. Gackenbach''s idea is about the attributes of the people themselves.',
  'published', 'inferences');

-- Q61 · Baby Steps
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q61', 'information_and_ideas',
  'Players of the 2025 video game Baby Steps should not expect an exciting quest in any conventional sense. After all, the game is formatted not as an endeavor to defeat legendary monsters or obtain mythical treasure but as a journey with a more mundane objective: getting a lazy, complaining grown man named Nate to go on a hike up a mountain. Though potentially tedious and frustrating, Baby Steps has won devoted fans, with many players and video game critics lauding its absurdist sense of humor and surreal visuals. Apparently, Baby Steps ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 49% of its users answer it correctly, in 59s on average; the middle half of correct answers take 37s to 1:32.',
  '[
    {"label": "A", "body": "challenges players in ways that could remain confusing even after extended gameplay."},
    {"label": "B", "body": "has earned a following among those who do not find its premise entirely uninteresting."},
    {"label": "C", "body": "entertains players with features normally associated with exciting video games."},
    {"label": "D", "body": "resorts to humor to distract from some of the apparent weaknesses in the design of the game as a whole."}]'::jsonb,
  'B', 'Why B is correct: The text calls the game''s goal "mundane" and says that it can be "tedious and frustrating," yet it also says that the game "has won devoted fans." The conclusion that joins these points is that some people do not mind the ordinary premise and have become followers of the game.

Why the others are wrong
A: The text says that the game may be tedious and frustrating. It never says that it is confusing, or that it stays that way.
C: The text says that the game lacks the usual features of an exciting quest, such as monsters and treasure.
D: Players and critics praise the humor as a strength. The text never says that it is there to hide weaknesses in the design.',
  'published', 'inferences');

-- Q62 · Persimmons
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q62', 'information_and_ideas',
  'Nutrition scientists Sergio Pérez-Burillo, Silvia Pastoriza, and José A. Rufián-Henares have called attention to the health benefits of consuming persimmons. These fruits provide vitamin C, compounds that the body can turn into vitamin A, and valuable antioxidants. Yet persimmons have long been widely consumed in East Asia and were much less prominent elsewhere until roughly the start of the twenty-first century. Thus, it is unlikely that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 67% of its users answer it correctly, in 51s on average; the middle half of correct answers take 33s to 1:16.',
  '[
    {"label": "A", "body": "persimmons are currently a source of vitamin C."},
    {"label": "B", "body": "people today are aware that persimmons contain antioxidants."},
    {"label": "C", "body": "many people outside Asia were using persimmons as a source of vitamins and antioxidants fifty years ago."},
    {"label": "D", "body": "the health benefits associated with persimmons interest researchers at present."}]'::jsonb,
  'C', 'Why C is correct: The text says that persimmons were "much less prominent" outside East Asia until about the start of this century. Fifty years ago falls before that change, so it is unlikely that many people outside Asia were getting vitamins and antioxidants from them then.

Why the others are wrong
A: The text says directly that persimmons provide vitamin C, so this statement is true, not unlikely.
B: Scientists have called attention to the fruit''s benefits, which makes it more likely, not less, that people know about its antioxidants.
D: The text names three scientists who have studied these benefits, so researchers clearly are interested.',
  'published', 'inferences');

-- Q63 · Silver in Ming China
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q63', 'information_and_ideas',
  'Never a country particularly rich in silver as a natural resource, China nonetheless became incredibly reliant on silver as a result of changes in its currency and tax systems during the Ming Dynasty (1368–1644). By the 1580s, Ming tax policy mandated an alternative to payments in goods (grain, cloth, and other products) collected by officials, as well as a fiscal medium that, as a precious metal, avoided instabilities associated with the paper money the dynasty had issued earlier. Silver sidestepped these liabilities but, over time, made China increasingly dependent on international silver supplies controlled by other countries, a situation that might have been avoided if ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 43s to 1:47.',
  '[
    {"label": "A", "body": "China had fully exploited its silver reserves while gradually reverting to some forms of tax payment based on the value of grain, cloth, and other goods."},
    {"label": "B", "body": "the paper money used in Ming Dynasty China had changed in value based on an inverse correlation with the value of silver."},
    {"label": "C", "body": "a stabilized version of paper currency had been implemented within the taxation system of Ming Dynasty China."},
    {"label": "D", "body": "Ming Dynasty China''s reliance on silver from abroad had been isolated to the silver supplied by a single trading partner rather than depending on the reserves of multiple partners."}]'::jsonb,
  'C', 'Why C is correct: The text says that silver was adopted partly because it avoided the "instabilities" of paper money, and that this choice led to dependence on foreign silver. If paper money had been made stable and used for taxes, China would have had less reason to turn to silver and so might have avoided that dependence.

Why the others are wrong
A: The text says that China was never "particularly rich in silver," so using up its own reserves would not have met the demand. Going back to payment in goods would also undo the change that the tax policy was meant to bring about.
B: Paper money that moved in the opposite direction from silver would still change in value. That is the instability that made silver attractive.
D: Relying on one foreign supplier is still relying on foreign silver, so the situation would not have been avoided.',
  'published', 'inferences');

-- Q64 · Moonlight and reef sounds
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q64', 'information_and_ideas',
  'Between 2020 and 2021, a group of researchers monitored the sound produced on coral reefs near Hawaii and discovered that the position of the moon correlated strongly with the sort of noise wavelengths produced by reef fish. Readings from underwater microphones revealed that, once the moon had risen, fish sounds with relatively short wavelengths grew stronger. A reversal of this situation occurred when the moon had set: then, ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 83% of its users answer it correctly, in 39s on average; the middle half of correct answers take 26s to 1:00.',
  '[
    {"label": "A", "body": "the researchers noted a greater variety of even shorter wavelengths."},
    {"label": "B", "body": "an equal mixture of short and long wavelengths was recorded."},
    {"label": "C", "body": "the underwater microphones captured the reef''s noises with much less clarity."},
    {"label": "D", "body": "fish sounds with longer wavelengths grew stronger."}]'::jsonb,
  'D', 'Why D is correct: The text says that fish sounds with "relatively short wavelengths grew stronger" once the moon had risen and that "a reversal" happened when it had set. The reverse of short wavelengths growing stronger is long wavelengths growing stronger.

Why the others are wrong
A: Even shorter wavelengths would continue the moonrise pattern, not reverse it.
B: An equal mixture would be a middle state between the two patterns, not a reversal.
C: The reversal is about which wavelengths were stronger. The text never says that the quality of the recordings changed.',
  'published', 'inferences');

-- Q65 · Laboratory peanut butter
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q65', 'information_and_ideas',
  'At least in the absence of sufficient context, the fact that peanut butter can cost hundreds of dollars a jar would shock many consumers. Peanut butter at such a seemingly exorbitant price does exist, yet its creators at the National Institute of Standards and Technology justify this pricing on the basis of criteria other than household need. Properly classified, the peanut butter is a standard reference material (SRM) whose contents have been painstakingly measured by teams of experts for use in the precision testing of laboratory methods and machines, making it likely that the presumably outlandish price of the peanut butter in fact reflects ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 53% of its users answer it correctly, in 1:16 on average; the middle half of correct answers take 45s to 1:59.',
  '[
    {"label": "A", "body": "the extent to which SRM design deviates from the development process for anomalously high-priced products meant for consumer use."},
    {"label": "B", "body": "an approach to product development meant to exist in independence of feedback from both consumers and product engineers."},
    {"label": "C", "body": "challenges that attend the preparation of a highly calibrated laboratory product that would not normally be put to use outside of laboratory contexts."},
    {"label": "D", "body": "the production costs inherent in relying on the feedback of a single specialist rather than pricing based on mass market expectations."}]'::jsonb,
  'C', 'Why C is correct: The text says that the price rests on "criteria other than household need": teams of experts measure the peanut butter carefully so that laboratories can use it in "precision testing." The high price therefore reflects how hard it is to prepare such an exact product for laboratory use.

Why the others are wrong
A: The text contrasts the SRM with ordinary household peanut butter. It never compares it with other unusually expensive consumer products.
B: The text says that experts were closely involved, so nothing suggests that the product was made without specialist input.
D: The text refers to "teams of experts," not a single specialist.',
  'published', 'inferences');

-- Q66 · The Ossian hoax
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q66', 'information_and_ideas',
  'The long poems Fingal and Temora were at one point attributed to Ossian, a 3rd-century poet who was "rediscovered" to considerable acclaim in the 1700s. There was only one problem: no such poet had written them. Instead, James Macpherson, borrowing some characters and episodes from traditional Gaelic ballads, largely composed Fingal and Temora himself, then passed these poems off as translations of newly unearthed works. Macpherson''s powers as a poet have often been judged limited, yet his ability to craft a hoax that captured the imagination of the literary establishment continues to intrigue scholars. In teaching a course on the Ossian controversy, a literature professor today would most likely focus on the ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 26% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 49s to 1:43.',
  '[
    {"label": "A", "body": "question of whether Ossian truly wrote the poems."},
    {"label": "B", "body": "unique literary traits of Macpherson''s poetry."},
    {"label": "C", "body": "reception of Fingal and Temora in the 1700s."},
    {"label": "D", "body": "contrasts between Ossian''s and Macpherson''s poetry."}]'::jsonb,
  'C', 'Why C is correct: The text says that what "continues to intrigue scholars" is Macpherson''s ability to craft a hoax that "captured the imagination of the literary establishment." That is a matter of how readers in the 1700s responded to the poems, so a professor today would most likely focus on their reception.

Why the others are wrong
A: The text treats this as settled: "no such poet had written them." It is not what still interests scholars.
B: The text says that Macpherson''s powers as a poet "have often been judged limited." Scholars are drawn to the hoax, not to the quality of the verse.
D: The poems credited to Ossian were largely Macpherson''s own work, so there are no separate poems by Ossian to compare.',
  'published', 'inferences');

-- Q67 · Classroom acoustics
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q67', 'information_and_ideas',
  'Alice Mercugliano, Arianna Corbani, and colleagues investigated how students respond to the acoustics—i.e., the ways in which sound is transmitted and modulated—in classroom settings, synthesizing existing studies for a 2025 review article. Somewhat unsurprisingly, the research they discuss indicates that environments with high noise levels and correspondingly poor acoustic regulation of said noise pose an impediment to learning for children of many ages. Yet, as noted in the 2025 review, awareness of problematic acoustics progresses with age, being limited among the youngest children and most refined among older students. Therefore, one implication of the current understanding of classroom acoustics is that ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 39% of its users answer it correctly, in 56s on average; the middle half of correct answers take 35s to 1:40.',
  '[
    {"label": "A", "body": "gradual adjustments to acoustic properties within a classroom are likely to bolster educational outcomes, while sudden changes in the same properties would have the opposite effect."},
    {"label": "B", "body": "modulating noise through changes to a classroom''s acoustic properties improves learning outcomes mainly for those students who are too young to react to a range of noise levels."},
    {"label": "C", "body": "low noise levels in a classroom will not undermine educational goals even if the classroom has undesirable acoustic properties."},
    {"label": "D", "body": "some students may experience compromised learning outcomes due to problems with acoustic quality without personally being able to identify these same problems."}]'::jsonb,
  'D', 'Why D is correct: Two findings need to be combined. Poor acoustics hinder learning "for children of many ages," but awareness of the problem is "limited among the youngest children." So some students, especially younger ones, may be learning less well because of poor acoustics without being able to tell that this is the cause.

Why the others are wrong
A: The text does not compare gradual changes with sudden ones.
B: The text says that noise hinders learners of many ages, so nothing suggests that the benefits of fixing it would go mainly to the youngest.
C: The text discusses high noise together with poor acoustics. It gives no evidence about quiet classrooms with poor acoustics.',
  'published', 'inferences');

-- Q68 · Mildred Bailey
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q68', 'information_and_ideas',
  'Mildred Bailey, a jazz singer of Coeur d''Alene heritage, spent part of her childhood on Idaho''s Coeur d''Alene Reservation in the early 1900s and later flourished in metropolitan venues far from the American West. Bailey''s activities in the early 1920s are loosely documented, though it is known that she worked as a singer and pianist during this time. For the mid-1920s onwards, a period when Bailey performed first in Los Angeles and then in New York, more precise and detailed information about Bailey''s life is available. Most likely, a biographer of Bailey would have the most reliable information about ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 67% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 40s to 1:36.',
  '[
    {"label": "A", "body": "the role of music in Bailey''s early life."},
    {"label": "B", "body": "Bailey''s work as a pianist in the early 1920s."},
    {"label": "C", "body": "the areas that Bailey visited before her arrival in Los Angeles."},
    {"label": "D", "body": "Bailey''s performances in New York after the mid-1920s."}]'::jsonb,
  'D', 'Why D is correct: The text says that "more precise and detailed information" exists for the mid-1920s onwards, when Bailey performed in Los Angeles and then New York. Her New York performances fall in that well-documented period, so a biographer would have the most reliable information about them.

Why the others are wrong
A: Her early life came before the period with detailed records, and the text says nothing about music in her childhood.
B: The text says that her activities in the early 1920s are only "loosely documented."
C: Her time before Los Angeles is the part of her life that the text describes as less well documented.',
  'published', 'inferences');

-- Q69 · Documents of the French Revolution
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q69', 'information_and_ideas',
  'During the early stages of the French Revolution, politicians in France sometimes modeled their pronouncements, policies, and documents on those that had appeared within the United States during its own revolutionary period. For example, France''s 1789 "Declaration of the Rights of Man and of the Citizen" exhibits several obvious parallels to the 1776 US "Declaration of Independence." The 1789 document also insists on a separation of governmental powers, a principle that recalls the structure of the 1787 US Constitution. If the approach in the "Declaration of the Rights of Man and of the Citizen" is representative, then ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 62% of its users answer it correctly, in 1:20 on average; the middle half of correct answers take 50s to 1:58.',
  '[
    {"label": "A", "body": "individual documents from the French Revolution synthesized multiple US sources rather than simply drawing upon one core US document."},
    {"label": "B", "body": "the US Constitution was more important to political thought during the French Revolution than the US Declaration of Independence."},
    {"label": "C", "body": "writers during the French Revolution were at best distantly aware of the US Constitution."},
    {"label": "D", "body": "documents from the French Revolution profoundly influenced political writings that appeared in the US."}]'::jsonb,
  'A', 'Why A is correct: The text shows the 1789 French declaration recalling two US documents: the Declaration of Independence and the Constitution. If that approach is "representative," meaning typical, then other individual French documents would also have combined more than one US source.

Why the others are wrong
B: The text mentions both US documents as parallels and never ranks one above the other.
C: The text points to a feature of the French declaration that recalls the US Constitution, which suggests that its writers knew the Constitution well.
D: This reverses the direction of influence. The text describes French writers drawing on US documents.',
  'published', 'inferences');

-- Q70 · New Comedy and sitcoms
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q70', 'information_and_ideas',
  '"New Comedy," a theatrical form that flourished in ancient Greece, depicted the world of household mishaps and mischief, with youthful idealists and grouchy parents as central characters. Though important to literary critics and theater historians—and despite an emphasis on such "universal" themes as fraught romance and generational conflict—these plays have seldom been staged for contemporary audiences. Nonetheless, televised sitcoms often rely on some of the same tropes as the New Comedies composed around 300 BCE. It is likely that ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:22 on average; the middle half of correct answers take 50s to 2:05.',
  '[
    {"label": "A", "body": "the growing popularity of specific sitcoms will lead to a more general resurgence of interest in New Comedy."},
    {"label": "B", "body": "literary scholars would notice similarities between these television programs and actual New Comedy plays."},
    {"label": "C", "body": "contemporary audiences have developed clear preferences by comparing televised sitcoms and New Comedy plays."},
    {"label": "D", "body": "scholars who specialize in New Comedy have also written extensively about recent television."}]'::jsonb,
  'B', 'Why B is correct: The text says that New Comedy is "important to literary critics" and that sitcoms "often rely on some of the same tropes." People who know the ancient plays well would therefore be likely to notice the similarities when they saw those tropes on television.

Why the others are wrong
A: The text gives no sign that sitcoms are making people more interested in New Comedy. The plays are still "seldom" staged.
C: Contemporary audiences rarely get to see New Comedy, so they are unlikely to have compared the two forms.
D: Scholars might notice the similarities, but the text gives no evidence that they have written about television at length.',
  'published', 'inferences');

-- Q71 · Woody De Othello
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q71', 'information_and_ideas',
  'Woody De Othello''s sculptures address the human form as a primary topic, albeit through tactics of fragmentation, exaggeration, and displacement that arrange recognizable aspects of the body to suggest new connotations. In announcing a 2025–2026 exhibition of De Othello''s work, much of it in ceramic, Miami''s Pérez Art Museum described the artist as inviting viewers into "collective emotional experience." That same work includes formations that consist of radically simplified human figures and portions of the body (legs, arms, ears) accompanied by semi-abstract shapes; if the Pérez Art Museum''s characterization is valid, then ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 48% of its users answer it correctly, in 1:40 on average; the middle half of correct answers take 1:04 to 2:26.',
  '[
    {"label": "A", "body": "De Othello''s inclination away from representations of the complete human form within various works is compatible with broad human themes."},
    {"label": "B", "body": "the possibility of portraying the human body in its entirety is necessarily precluded by De Othello''s decision to create ceramic sculptures."},
    {"label": "C", "body": "the extent to which the theme of emotion appears in an individual sculpture by De Othello depends upon how prominently that work uses abstract elements."},
    {"label": "D", "body": "an eschewal of fully articulated human figures helps De Othello to call into question the extent to which art can convey feelings and emotions."}]'::jsonb,
  'A', 'Why A is correct: The museum says that De Othello''s work offers "collective emotional experience," which is a broad human theme. The text also says that the work uses simplified figures and separate parts of the body. If both are true, then leaving out the complete human form does not stop the work from dealing with broad human themes.

Why the others are wrong
B: The text never says that ceramic makes it impossible to show a whole body. Leaving it out is presented as De Othello''s choice.
C: The text does not link the amount of emotion in a sculpture to how abstract it is.
D: This contradicts the museum''s description, which presents the work as conveying emotion, not doubting that art can do so.',
  'published', 'inferences');

-- Q72 · A Sheaf of Bluebells
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q72', 'information_and_ideas',
  'This text is adapted from Emmuska Orczy''s 1917 novel A Sheaf of Bluebells. The action is set in the early 1800s in France, where an aging factory owner named Gaston and his nephew Ronnay live.

One evening there was a knock at the back door. Gaston went to open it, for he only had an old woman from the village to cook his dinner for him and to make his bed, and she had gone back home an hour ago. On the threshold stood a man in a tattered uniform covered with tarnished gold lace; on his breast was the highest insignia of the newly-created order. Uncle and nephew shook one another silently by the hand. No warmer greeting passed between them. That evening Ronnay de Maurel shared his uncle''s frugal supper, and the next morning saw him at Gaston''s factory, having already taken over the command of the gigantic undertaking of which henceforth he became sole master.',
  null,
  'What does the text suggest about Gaston''s lifestyle?',
  'hard', 'OnePrep rates this hard: 63% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 42s to 1:53.',
  '[
    {"label": "A", "body": "He evinces a tendency to simplify his daily activities as a result of a lack of trust in other people."},
    {"label": "B", "body": "He finds fault with those who do not share his values of thriftiness and efficiency."},
    {"label": "C", "body": "He overlooks Ronnay''s embrace of luxury even though such a mentality forms a dramatic contrast with his own."},
    {"label": "D", "body": "He prefers conditions of relative austerity despite the apparent vastness of the resources at his disposal."}]'::jsonb,
  'D', 'Why D is correct: Gaston owns a factory described as a "gigantic undertaking," so he appears to be wealthy. Yet he has only one old woman to help him, answers his own door and eats a "frugal supper." Living so simply when he could afford more suggests that he prefers it.

Why the others are wrong
A: The text gives no sign that Gaston distrusts people. He hands his whole factory to his nephew overnight.
B: The text never shows Gaston criticizing anyone. His greeting is silent, but it does not find fault.
C: Ronnay does not embrace luxury. He arrives in a "tattered uniform," shares the plain supper and goes straight to work.',
  'published', 'inferences');

-- Q73 · The ten-gallon hat
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q73', 'information_and_ideas',
  'Often associated with the wardrobe of television westerns, the ten-gallon hat has a past all its own and a meaningful role in the present of American fashion. This wide-brimmed hat with a large top is popularly believed to be named for the amount of water that it could carry. However, the oversized cowboy hat could hold only about three quarts of water. Today, the Stetson Company, long known as a maker of western wear, continues to market hats that both look much like the ten-gallon and continue to be popular, offering proof that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 50% of its users answer it correctly, in 1:06 on average; the middle half of correct answers take 44s to 1:40.',
  '[
    {"label": "A", "body": "the ten-gallon hat is by no means a fashion curiosity from the inaccessible past."},
    {"label": "B", "body": "a wide-brimmed hat that holds ten gallons of water can be successfully designed and marketed."},
    {"label": "C", "body": "the American west has once again begun to inspire popular televised dramas."},
    {"label": "D", "body": "historians have failed to debunk misconceptions surrounding the ten-gallon hat."}]'::jsonb,
  'A', 'Why A is correct: The blank says what is proved by Stetson still selling popular hats that "look much like the ten-gallon." If people still buy hats in this style, then it is not just an odd item from the distant past. This also matches the opening claim that the hat has "a meaningful role in the present."

Why the others are wrong
B: The text says that the hat could hold only about three quarts, and nothing suggests that Stetson''s current hats hold ten gallons.
C: Television westerns are mentioned only as something the hat is associated with. Hat sales prove nothing about new shows.
D: Whether historians have corrected the story about the name has nothing to do with hats being sold today.',
  'published', 'inferences');

-- Q74 · The Gallaudet Eleven
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q74', 'information_and_ideas',
  'Spaceflight introduces the possibility of profound disorientation in extremely low gravity, and early studies of this phenomenon attempted to simulate and understand such disorientation without actually launching humans into space. In the mid-20th century, NASA and the US Navy recruited a group of deaf men from Gallaudet College, later known as the "Gallaudet Eleven." Most of these men could not hear as a result of illness that had damaged the inner ear; this damage also prevented them from sensing many of gravity''s effects even while on Earth. By working with the Gallaudet Eleven, NASA was able to ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 27s on average; the middle half of correct answers take 16s to 48s.',
  '[
    {"label": "A", "body": "determine whether the experience of spaceflight indeed resulted in inner ear damage."},
    {"label": "B", "body": "evaluate the claim that inner ear damage leads to a heightened awareness of the effects of gravity."},
    {"label": "C", "body": "assess individual responses to the simulated \"absence\" of gravity without actually sending a member of the Gallaudet Eleven into space."},
    {"label": "D", "body": "gauge whether a spaceflight program tailored to the members of the Gallaudet Eleven would be preferable to the simulated \"absence\" of gravity."}]'::jsonb,
  'C', 'Why C is correct: The text says that early studies tried to "simulate and understand" disorientation "without actually launching humans into space." The Gallaudet Eleven already could not sense many of gravity''s effects on Earth, so working with them let NASA study responses to a kind of "absence" of gravity without a space launch.

Why the others are wrong
A: The men''s inner ear damage came from illness before the studies. It was not caused by spaceflight, and they did not go into space.
B: The text says the opposite: the damage kept the men from sensing many of gravity''s effects.
D: The purpose was to understand disorientation. The text never mentions a spaceflight program designed for these men.',
  'published', 'inferences');

-- Q75 · The Great Stalacpipe Organ
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q75', 'information_and_ideas',
  'Found in Virginia''s Luray Caverns, the Great Stalacpipe Organ connects mineral formations in the cavern—namely, downward-hanging stalactites—to an organ console, which triggers electrically controlled mallets that strike the stone. This sprawling, eccentric instrument was created by Leland W. Sprinkle, a mathematician and electronics scientist at the Pentagon, who located suitable stalactites and shaved them down so that each would emit a specific musical tone. Sprinkle played the Great Stalacpipe Organ by hand for years after the instrument debuted in the 1950s. Today, the organ is automated to play specific songs but can still operate as originally designed; thus, ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 78% of its users answer it correctly, in 32s on average; the middle half of correct answers take 17s to 58s.',
  '[
    {"label": "A", "body": "the number of stalactites used in the Great Stalacpipe Organ will decrease over time."},
    {"label": "B", "body": "an individual musician could play a customized arrangement by hand on the Great Stalacpipe Organ, much as Sprinkle himself did."},
    {"label": "C", "body": "the Great Stalacpipe Organ is only capable of playing a small number of individual musical compositions."},
    {"label": "D", "body": "automating the organ console has made the Great Stalacpipe Organ harder to maintain."}]'::jsonb,
  'B', 'Why B is correct: The text says that Sprinkle played the organ "by hand" and that it "can still operate as originally designed." If it still works the way it did then, a musician today could also sit at the console and play a piece by hand.

Why the others are wrong
A: The text gives no sign that stalactites will be removed from the instrument.
C: The automated system plays specific songs, but the organ can also be played by hand, so it is not limited to those songs.
D: The text never discusses how hard the organ is to maintain.',
  'published', 'inferences');

-- Q76 · Mexico under Porfirio Díaz
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q76', 'information_and_ideas',
  'Under Porfirio Díaz''s rule (1877–1880, 1884–1911), Mexico prioritized the advancement of individuals of mixed European and Indigenous American heritage (mestizos) within the government bureaucracy. Díaz, a mestizo himself, appears to have used this approach to maintain power rather than to promote high-minded ideals of equality. Elsewhere, Díaz''s administration curtailed rights (freedom of the press among them) and was indifferent, or even hostile, to the interests of Indigenous communities. While the empowerment of mestizos was a significant development, the fact remains that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 57% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 46s to 1:46.',
  '[
    {"label": "A", "body": "tensions among mestizos themselves were aggravated as a result of Díaz''s policies."},
    {"label": "B", "body": "Mexican society changed relatively little during Díaz''s two periods in power."},
    {"label": "C", "body": "Díaz''s treatment of mestizos was not conducive to truly universal reforms."},
    {"label": "D", "body": "prioritizing Indigenous communities would have further bolstered Díaz''s political power."}]'::jsonb,
  'C', 'Why C is correct: "While" sets up a contrast between the progress of mestizos and a limit on that progress. The text says that Díaz helped mestizos to keep power, not to promote equality, and that he curtailed rights and neglected or opposed Indigenous communities. His support for one group did not lead to reforms for everyone.

Why the others are wrong
A: The text never mentions tensions among mestizos.
B: The text calls the empowerment of mestizos "a significant development," so it does not suggest that little changed.
D: The text gives no evidence about what would have happened if Díaz had favored Indigenous communities.',
  'published', 'inferences');

-- Q77 · Trees and drought
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q77', 'information_and_ideas',
  'Tree populations can of course be decimated by droughts, yet some trees can survive while exacerbating both water shortages and drought-based heat. In findings published in 2019, a team led by University of Utah biologist William Anderegg reports that certain "water-intensive" trees keep drawing moisture out of the ground even during times of water scarcity, drying the soil more quickly than other plants would. Further, as the researchers note, the resulting low soil moisture raises the local air temperature in a manner that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 70% of its users answer it correctly, in 1:05 on average; the middle half of correct answers take 43s to 1:41.',
  '[
    {"label": "A", "body": "would ultimately inhibit the growth of water-intensive trees during an especially long drought."},
    {"label": "B", "body": "causes medium-sized plants to eventually flourish at the expense of small plants."},
    {"label": "C", "body": "diminishes the number of water-intensive trees as competition for water intensifies."},
    {"label": "D", "body": "intensifies drought conditions without necessarily harming the water-intensive trees themselves."}]'::jsonb,
  'D', 'Why D is correct: The first sentence gives the main idea: some trees "can survive while exacerbating both water shortages and drought-based heat." The blank finishes the example of how this happens. The trees dry the soil, the dry soil makes the area hotter, and so the drought gets worse even though the trees may survive.

Why the others are wrong
A: The text says that these trees can survive droughts. It gives no information about their growth in an especially long one.
B: The text never compares medium-sized plants with small ones.
C: The text presents these trees as survivors, not as a group that is shrinking.',
  'published', 'inferences');

-- Q78 · Clothing made from plastic bottles
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q78', 'information_and_ideas',
  'Several companies are attempting to address the problem of water bottle waste by creating products that repurpose plastic bottles themselves. In 2014, the United States men''s soccer team, in cooperation with Nike, introduced a uniform that was considered eco-friendly: yarn made from recycled plastic was used in the uniform, which accounted for an average of eighteen plastic bottles. By using bottle plastic in some of its polyester products from 2010 to 2014, Nike reportedly kept almost 2 billion plastic bottles out of landfills. For its part, Walmart has launched a women''s brand of clothing called Time and Tru, which has featured jeans made of a stretchable fabric that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 50s on average; the middle half of correct answers take 34s to 1:14.',
  '[
    {"label": "A", "body": "is made primarily of lightweight yarn from natural sources."},
    {"label": "B", "body": "was designed to be as flexible as a high-quality polyester fabric."},
    {"label": "C", "body": "repurposes roughly eight to eleven water bottles per garment."},
    {"label": "D", "body": "achieves eco-friendly results without directly repurposing plastic bottles."}]'::jsonb,
  'C', 'Why C is correct: The first sentence says that companies are making "products that repurpose plastic bottles themselves." Nike is the first example, and "For its part" introduces Walmart as the second. The jeans should therefore also be made with reused plastic bottles.

Why the others are wrong
A: Yarn from natural sources would not reuse plastic bottles, so the jeans would not fit the main idea.
B: How flexible the fabric is has nothing to do with reducing bottle waste.
D: This contradicts the main idea, which is about products that do reuse plastic bottles.',
  'published', 'inferences');

-- Q79 · Microsoft and the Altair 8800
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q79', 'information_and_ideas',
  'Known at present for a variety of popular products, prime among them the Windows 11 operating system and Surface computers, Microsoft did not, in fact, begin its life as a company selling fully integrated devices. Its first release was Altair BASIC, software for a hobbyist computer called the Altair 8800, which lacked many of the essential features associated with a modern desktop or laptop, such as a keyboard and a screen. To an extent, this lack was intentional: at the time of Microsoft''s early releases, computer hobbyists would build functional devices item by item. Thus, it is reasonable to assume that the seemingly fragmentary state of the Altair 8800 ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 73% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 36s to 1:33.',
  '[
    {"label": "A", "body": "became a source of frustration that was rapidly mitigated by new design decisions."},
    {"label": "B", "body": "was deemed acceptable by the device''s earliest purchasers and users."},
    {"label": "C", "body": "was questioned by several companies that competed with Microsoft."},
    {"label": "D", "body": "made the Altair 8800 itself impossible to use even when integrated with other devices."}]'::jsonb,
  'B', 'Why B is correct: The text says that the missing features were partly "intentional" because hobbyists of the time "would build functional devices item by item." The people buying the Altair 8800 were these hobbyists, so they would have expected an incomplete machine and found it acceptable.

Why the others are wrong
A: The text says that hobbyists were used to adding parts themselves. It never mentions frustration or a quick redesign.
C: The text does not mention any companies that competed with Microsoft.
D: The text says that hobbyists built "functional devices," which suggests that the Altair could be used with other parts.',
  'published', 'inferences');

-- Q80 · Colson Whitehead on showing and telling
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q80', 'information_and_ideas',
  'In creative writing seminars, writers of fiction often encounter the adage "Show, don''t tell"—indicating that the use of suggestive detail, or "showing," should take priority over the more blatant, artless declarations associated with "telling." Novelist Colson Whitehead, however, assesses "showing" and "telling" differently. Whitehead''s playful 2012 New York Times essay "How to Write" sets the usual adage aside and offers "Show and Tell" as its first rule, presenting the two as companions, not rivals. If Whitehead follows his own rule, it would be reasonable to expect his novels Zone One and The Underground Railroad to exhibit ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 93% of its users answer it correctly, in 1:10 on average; the middle half of correct answers take 44s to 1:47.',
  '[
    {"label": "A", "body": "a combination of showing and telling considered appropriate by the author."},
    {"label": "B", "body": "a few instances of showing meant to subject the \"Show, don''t tell\" adage to mockery."},
    {"label": "C", "body": "an emphasis on telling as a corrective to an earlier trend in favor of showing."},
    {"label": "D", "body": "a style premised on showing but easily misinterpreted as based on telling."}]'::jsonb,
  'A', 'Why A is correct: Whitehead''s first rule is "Show and Tell," which treats the two methods as "companions, not rivals." If he follows that rule, his own novels should use both, mixed in the way that he thinks best.

Why the others are wrong
B: The essay may be playful, but the text says that Whitehead values showing alongside telling. It does not suggest that he uses showing only to make fun of the adage.
C: Putting the emphasis on telling would favor one method over the other, which is not what "Show and Tell" means.
D: A style based only on showing would follow the usual adage, which Whitehead sets aside.',
  'published', 'inferences');

-- Q81 · Novels built on flashbacks
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q81', 'information_and_ideas',
  'Constructing a novel by relying heavily on flashbacks and memories from individual characters presents several fascinating possibilities for novelists, making such themes as the influence of the past and the reliability of a given character''s recollections central to a narrative. Still, if the retrospective sections of a novel prove to be more interesting than the "present" events in the lives of the characters, readers may find themselves confused and frustrated. Therefore, to address this potential drawback, a novelist who wants to employ numerous flashback-like sections should consider whether ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 75% of its users answer it correctly, in 1:11 on average; the middle half of correct answers take 41s to 1:53.',
  '[
    {"label": "A", "body": "events depicted in flashbacks are more captivating than events in a novel''s \"present\" timeframe."},
    {"label": "B", "body": "the use of flashbacks allows a novel to introduce multiple characters with fundamentally similar perspectives."},
    {"label": "C", "body": "readers are in fact intrigued by the unreliable narration that attends flashbacks."},
    {"label": "D", "body": "several short flashbacks can depict the same characters and conflicts as a single long flashback."}]'::jsonb,
  'A', 'Why A is correct: "This potential drawback" refers to the sentence before it: readers may be frustrated if the flashbacks are "more interesting than the ''present'' events." To avoid that problem, a novelist should check whether the flashbacks are in fact more captivating than the present-day story.

Why the others are wrong
B: The drawback is about how interesting the two timeframes are, not about whether characters have similar perspectives.
C: The reliability of memories is mentioned as a fascinating possibility, not as the drawback that needs to be addressed.
D: The text never discusses whether flashbacks should be short or long.',
  'published', 'inferences');

-- Q82 · Two theories of the Solar System
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q82', 'information_and_ideas',
  'By current consensus among astrophysicists, the Solar System took shape roughly 4.6 billion years ago when a cloud of gas and cosmic dust collapsed under its own gravity and flattened into a disk, ultimately forming the Sun and the various planets. Yet this "nebular hypothesis" has not always enjoyed such consensus, and rival "capture" theories were proposed at several points in the 20th century. In general, these theories revolve around the idea that the Sun''s gravity pulled in outside matter (from whole planets to clouds of dust) from other parts of the cosmos. Still, the two kinds of theory are not completely incompatible, since ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 63% of its users answer it correctly, in 50s on average; the middle half of correct answers take 29s to 1:21.',
  '[
    {"label": "A", "body": "neither the nebular hypothesis nor the capture theories suggest an origin for the planets."},
    {"label": "B", "body": "both date the formation of the Sun to 4.6 billion years ago."},
    {"label": "C", "body": "the creation of a disk-like structure is central to each."},
    {"label": "D", "body": "each makes note of the action of gravity on cosmic dust."}]'::jsonb,
  'D', 'Why D is correct: The blank needs something that the two kinds of theory share. In the nebular hypothesis, a cloud of gas and dust collapses "under its own gravity." In the capture theories, "the Sun''s gravity" pulls in matter that includes "clouds of dust." Both therefore describe gravity acting on cosmic dust.

Why the others are wrong
A: Both do suggest an origin for the planets: they formed from the disk, or they came from matter that the Sun pulled in.
B: The text gives the date of 4.6 billion years only for the nebular hypothesis.
C: The text mentions a disk only for the nebular hypothesis.',
  'published', 'inferences');

-- Q83 · Walt Golet and bluefin tuna
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q83', 'information_and_ideas',
  'Marine biologist Walt Golet maintains a network of contacts among fishing crews. Both commercial and recreational fishing teams provide Golet''s laboratory with samples of and information about the species it studies, including Atlantic bluefin tuna. In fact, for this particular species, data from multiple sources prove crucial: Atlantic bluefin tuna exhibit a large migratory range, with some fish crossing the entire Atlantic Ocean. For projects that account for the movements of bluefin tuna across this full expanse, Golet would naturally rely on data ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 79% of its users answer it correctly, in 52s on average; the middle half of correct answers take 33s to 1:21.',
  '[
    {"label": "A", "body": "familiar to researchers but not to tuna fishing teams."},
    {"label": "B", "body": "that are fundamentally dissimilar for the eastern Atlantic and the western Atlantic."},
    {"label": "C", "body": "premised on a smaller migratory range than tuna actually have."},
    {"label": "D", "body": "gathered from widely distributed tuna fishing boats."}]'::jsonb,
  'D', 'Why D is correct: The text says that fishing teams supply Golet with information and that "data from multiple sources" are crucial because the tuna travel so far. To study movements across the whole Atlantic, Golet would need information from fishing boats spread over a wide area.

Why the others are wrong
A: The text says that fishing teams provide the information, so it would be familiar to them.
B: The text gives no reason to think that data from the two sides of the ocean would be fundamentally different.
C: Data that assume too small a range would not help a project that covers the "full expanse" of the tuna''s movements.',
  'published', 'inferences');

-- Q84 · The piñata as a symbol
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q84', 'information_and_ideas',
  'In celebrations in Mexico, a piñata can function as a symbol of struggle against the evils of temptation. For this purpose, the body of the piñata itself is traditionally shaped like a star with seven distinctive points, and each point symbolizes one of the seven deadly sins: envy, greed, gluttony, sloth, lust, anger, and pride. The stick used to hit the piñata is said to represent virtue, which has the power to shatter the object. Naturally, ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 45s on average; the middle half of correct answers take 29s to 1:10.',
  '[
    {"label": "A", "body": "participants are often indifferent to the symbolic aspects of the breaking of a piñata."},
    {"label": "B", "body": "the act of breaking a piñata can itself be understood as a symbol of moral triumph."},
    {"label": "C", "body": "the broken piñata can be interpreted as a symbol of the fragility of specific virtues."},
    {"label": "D", "body": "piñatas are designed to be fragile enough to be broken with only a few blows from the stick."}]'::jsonb,
  'B', 'Why B is correct: The points of the piñata stand for the seven deadly sins, and the stick stands for virtue. When the stick shatters the piñata, virtue defeats sin, so breaking it can be seen as a moral triumph.

Why the others are wrong
A: The text explains what the piñata symbolizes. It never says that participants do not care about this.
C: This reverses the symbols. The piñata stands for sins, not virtues.
D: The text is about what breaking the piñata means, not about how many blows it takes.',
  'published', 'inferences');

-- Q85 · Stoicism and the dichotomy of control
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q85', 'information_and_ideas',
  'Under Stoicism, which can be loosely understood as a philosophical system founded by Zeno of Citium, developed by later thinkers such as Epictetus, and often prescribing the principled, persevering acceptance of hardship, the various aspects of a person''s life can be classified (and perhaps adapted to) under a paradigm that modern writers call the "dichotomy of control." Some things fall within an individual''s ability to exert influence, while others are beyond the bounds of such agency and should be accepted as such. Demarcating controllable and uncontrollable phenomena in this manner may offer perspective but not absolute clarity, since it is possible that an aspect of a person''s life could shift from controllable to uncontrollable, or vice versa.',
  null,
  'What does the text suggest about the idea of an absolute dichotomy of control?',
  'hard', 'OnePrep rates this hard: 64% of its users answer it correctly, in 1:09 on average; the middle half of correct answers take 44s to 1:48.',
  '[
    {"label": "A", "body": "Despite the seemingly absolute nature of its tenets, the idea of a dichotomy of control has yet to be defined in a rigorous manner."},
    {"label": "B", "body": "Though posited as one of the originating principles of Stoicism, a relatively unequivocal version of the dichotomy of control holds less appeal for contemporary adherents of this philosophy."},
    {"label": "C", "body": "The ability of a single area of an individual''s life to exist at changing levels of agency over time renders this version of the dichotomy of control questionable."},
    {"label": "D", "body": "Departing from an unambiguous version of the dichotomy of control renders the mitigation of unpleasant conditions more difficult, according to much longstanding Stoic thought."}]'::jsonb,
  'C', 'Why C is correct: The last sentence says that dividing life into controllable and uncontrollable things does not give "absolute clarity," because one aspect of life "could shift from controllable to uncontrollable, or vice versa." If the same thing can change sides over time, then an absolute division between the two is questionable.

Why the others are wrong
A: The text does define the idea: some things are within a person''s influence and others are not. The problem is that things can move between the two groups.
B: The text never says what today''s followers of Stoicism find appealing.
D: The text does not report any Stoic view on what happens when someone departs from a strict version of the idea.',
  'published', 'inferences');

-- Q86 · Zao Wou-Ki
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q86', 'information_and_ideas',
  'Depth of reflection and sheer drama are not easy qualities to reconcile in abstract art, but the monumental canvases of Chinese-born French painter Zao Wou-Ki achieve harmony between these competing impulses. Engaging his audience in meditation on color, he can make blues and yellows even more searing than wild pinks and reds. Still, a canvas that calls to mind the ornate black-and-orange innards of a volcano would demonstrate that Zao''s body of work ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 80% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 47s to 1:51.',
  '[
    {"label": "A", "body": "attains a sense of confidence and order only when his colors are relatively restrained."},
    {"label": "B", "body": "conveys a sense of permanence by depicting scenes of upheaval in an ironic manner."},
    {"label": "C", "body": "achieves a sense of vividness and power almost regardless of the color scheme that dominates a painting."},
    {"label": "D", "body": "conjures a sense of confusion by deploying incompatible colors in memorable shapes and patterns."}]'::jsonb,
  'C', 'Why C is correct: The text says that Zao can make blues and yellows "searing." It then adds a very different color scheme, black and orange, that is just as dramatic because it recalls the inside of a volcano. If both color schemes are powerful, then his work can be vivid whatever colors he uses.

Why the others are wrong
A: The colors described are "searing" and like a volcano, not restrained.
B: The volcano is a comparison for the colors. The text says nothing about irony or permanence.
D: The text says that Zao''s canvases "achieve harmony," which is the opposite of confusion.',
  'published', 'inferences');

-- Q87 · Giant isopods
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q87', 'information_and_ideas',
  'Known to attain lengths of 14 inches or more in adulthood, giant isopods are deep-sea crustaceans that can survive for astonishingly long periods without eating. Giant isopods housed in aquariums have been observed to go without any food intake for four years—or more. For instance, one giant isopod at the Toba Aquarium in Japan last ate in January 2009 but lived until February 2014, even though its keepers continued to offer it food. If giant isopods in the wild are capable of similar feats, then ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 83% of its users answer it correctly, in 59s on average; the middle half of correct answers take 38s to 1:34.',
  '[
    {"label": "A", "body": "excessive food consumption will cause an isopod to restrict its foraging range for at least four years."},
    {"label": "B", "body": "isopods are only likely to consume nutrient-rich food while foraging in the ocean."},
    {"label": "C", "body": "consuming too much food can prevent an ocean-dwelling isopod from growing to 14 inches in length."},
    {"label": "D", "body": "ocean-dwelling giant isopods can endure long stretches in which food is in short supply."}]'::jsonb,
  'D', 'Why D is correct: The text says that aquarium isopods have gone four years or more without food, and one lived for about five years after its last meal. If wild giant isopods can do the same, then they should be able to survive long periods when there is little to eat in the ocean.

Why the others are wrong
A: The text never discusses overeating or how far isopods travel to find food.
B: The text does not mention what kinds of food isopods prefer.
C: The text never links eating too much with a smaller size.',
  'published', 'inferences');

-- Q88 · Alice Walker's "Everyday Use"
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q88', 'information_and_ideas',
  'Alice Walker''s 1973 short story "Everyday Use" depicts a family disagreement over a set of heirloom quilts that could go to either of two sisters, Dee and Maggie. Dee sees these quilts as symbols of her family''s African American heritage and wants to hang them up, displaying them as historical relics. In contrast, Maggie would be likely to use the quilts on her bed, as practical items. The sisters'' mother, who narrates the story, finally gives the quilts to Maggie, but Walker never steps in to say whether this decision is right and leaves readers to form their own opinions of the two sisters. As a result, the story allows readers to ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 88% of its users answer it correctly, in 52s on average; the middle half of correct answers take 35s to 1:19.',
  '[
    {"label": "A", "body": "arrive at different judgments about whether Dee or Maggie deserves the quilts."},
    {"label": "B", "body": "mostly sympathize with Dee despite understanding Maggie''s perspective."},
    {"label": "C", "body": "come to regard Maggie''s likely use of the quilts as impractical."},
    {"label": "D", "body": "acknowledge that everyday items such as quilts can serve educational purposes."}]'::jsonb,
  'A', 'Why A is correct: The text says that Walker never tells readers whether the mother''s decision is right and "leaves readers to form their own opinions of the two sisters." If readers must decide for themselves, some may side with Dee and others with Maggie.

Why the others are wrong
B: The text says that readers form their own opinions, not that most of them will favor Dee.
C: The text says that Maggie would use the quilts "as practical items," which is the opposite of impractical.
D: The text discusses the quilts as heritage and as bedding. It never mentions education.',
  'published', 'inferences');

-- Q89 · The Mesoamerican Archive and Research Project
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q89', 'information_and_ideas',
  'The Raphael and Fletcher Lee Moses Mesoamerican Archive and Research Project (MMARP), an initiative spearheaded by historian of religions Davíd Carrasco, seeks to document culture, art, and rituals in what is now Mexico while transcending temporal and linguistic boundaries. Indeed, some of the work undertaken by Carrasco and colleagues focuses on the artifacts and language of the Mexica, or Tenochca, who built an empire before the Spanish conquest and passed down poetry and records in Nahuatl, a language still spoken today; the project is also concerned with how people in present-day Mexico, most of them speakers of Spanish, respond to the region''s Mexica heritage. Naturally, it would be an asset for a participant in the MMARP to possess ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 39s to 1:38.',
  '[
    {"label": "A", "body": "experience with Mesoamerican research initiatives fundamentally different from the MMARP."},
    {"label": "B", "body": "an awareness of the extent to which Nahuatl was itself shaped by interactions with primarily Spanish-speaking communities."},
    {"label": "C", "body": "fluency in both Nahuatl and Spanish in order to bridge two major priorities of the MMARP itself."},
    {"label": "D", "body": "sufficient proficiency in Spanish to readily communicate with speakers of Nahuatl."}]'::jsonb,
  'C', 'Why C is correct: The text describes two priorities. One is the Mexica, whose poetry and records are in Nahuatl. The other is how people in present-day Mexico, mostly Spanish speakers, respond to that heritage. Someone fluent in both languages could work on both.

Why the others are wrong
A: The text gives no reason why experience with a very different kind of project would help.
B: The text never discusses how Spanish influenced Nahuatl.
D: This covers only Spanish. It would not help a participant to read the poetry and records that the Mexica passed down in Nahuatl.',
  'published', 'inferences');

-- Q90 · Breaching manta rays
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q90', 'information_and_ideas',
  'Manta rays exhibit a behavior known as breaching: these large, intelligent filter-feeding fish burst from the water into open air. Videos of breaching mantas now abound, but no single theory to explain breaching itself has taken precedence or ruled out other theories, such as the idea that the fish are trying to dislodge parasites. While it is possible that breaching is a sign of intelligence—perhaps a means of sending complex signals or a form of play—even this intriguing theory has failed to gain traction over other theories, leaving open the possibility that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 43% of its users answer it correctly, in 1:00 on average; the middle half of correct answers take 37s to 1:34.',
  '[
    {"label": "A", "body": "theories surrounding breaching overestimate the intelligence of manta rays."},
    {"label": "B", "body": "the breaching behavior of manta rays is not analogous to the behavior of any other fish."},
    {"label": "C", "body": "some current documentation understates the prevalence of manta ray breaching."},
    {"label": "D", "body": "neither signaling nor enjoyment is the ultimate impetus for breaching."}]'::jsonb,
  'D', 'Why D is correct: The theory in the last sentence is that mantas breach to send signals or to play. The text says that this theory has "failed to gain traction over other theories," so another explanation could be the right one. That leaves open the possibility that neither signaling nor enjoyment is the real cause.

Why the others are wrong
A: The text itself calls mantas "intelligent." What is in doubt is why they breach, not how intelligent they are.
B: The text never compares mantas with other fish.
C: The text says that videos of breaching "abound." It does not suggest that breaching is more common than records show.',
  'published', 'inferences');

-- Q91 · Song parody and copyright
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q91', 'information_and_ideas',
  'In the United States, a musician who wants to mimic substantial portions of a copyrighted song will typically need permission from the owner of that copyright, often in exchange for royalties—unless such mimicry takes the form of parody, which courts may treat as "fair use." Whether a song that borrows from a popular hit counts as a parody, or as an ironic imitation that still requires permission, can be grounds for legal conflict, though some careful parodists avoid such ambiguity. These songwriters borrow only as much of a hit''s melody as they need while directly mocking the hit''s own lyrics, which makes clear that the original song is their target. This approach would logically result in ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 54% of its users answer it correctly, in 54s on average; the middle half of correct answers take 37s to 1:21.',
  '[
    {"label": "A", "body": "relatively few financial and legal liabilities for such parodists."},
    {"label": "B", "body": "financial gain for a parodist at the expense of the artist being parodied."},
    {"label": "C", "body": "questions about whether a songwriter can remain popular by relying solely on parody."},
    {"label": "D", "body": "legal disputes unlikely to discourage a parodist from producing new work."}]'::jsonb,
  'A', 'Why A is correct: The text says that conflict comes from "ambiguity" over whether a song is really a parody. These songwriters avoid that ambiguity by clearly mocking the original song. Since a parody may count as fair use, they would be less likely to owe royalties or face legal trouble.

Why the others are wrong
B: The text never says that parodies cost the original artist money.
C: The text is about copyright. It does not discuss whether parodists stay popular.
D: The approach is meant to avoid legal conflict, so disputes are not its logical result.',
  'published', 'inferences');

-- Q92 · Rain follows the plow
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q92', 'information_and_ideas',
  'Regarded by most as a myth or a misconception, the adage "rain follows the plow" indicates that agricultural activity leads to increased rainfall. Atmospheric scientists Josh Welty and Xubin Zeng do not endorse this idea outright. Instead, in a study published in 2018, they set out to help resolve conflicting results in previous studies of whether moist soil, such as that found on irrigated farmland, affects rainfall—some indicating increases in rainfall, some indicating decreases, and some indicating no changes whatsoever. Performing an assessment of "warm season" (June to September) data for part of the southern Great Plains between 2002 and 2011 led Welty and Zeng to the conclusion that moist soil on its own was not sufficient to increase rainfall under all atmospheric conditions.',
  null,
  'What does the text suggest about Welty and Zeng''s study of the "rain follows the plow" concept?',
  'hard', 'OnePrep rates this hard: 29% of its users answer it correctly, in 1:21 on average; the middle half of correct answers take 47s to 2:04.',
  '[
    {"label": "A", "body": "In designing the study, Welty and Zeng focused on an area with insufficient agricultural activity and rainfall to have been of interest to other researchers examining the \"rain follows the plow\" conception."},
    {"label": "B", "body": "Although the study was devoted to a broad phenomenon, it covered a span of years that excluded the year in which the study was published."},
    {"label": "C", "body": "The study arrived at a broader understanding of the \"rain follows the plow\" premise by replicating the methodologies of several earlier studies."},
    {"label": "D", "body": "The \"warm season\" years considered by Welty and Zeng were selected on the basis of their association with a correlation between rainfall and agricultural activity."}]'::jsonb,
  'B', 'Why B is correct: The study looked at a broad question, whether moist soil such as that on irrigated farmland affects rainfall. It was "published in 2018," but its data came from "between 2002 and 2011." The years studied therefore do not include the year of publication.

Why the others are wrong
A: The text never says that the southern Great Plains had too little farming or rain to interest other researchers.
C: The text says that Welty and Zeng wanted to help resolve conflicting results from earlier studies, not that they copied the methods of those studies.
D: The text gives the years studied but never explains why they were chosen.',
  'published', 'inferences');

-- Q93 · Roman dodecahedrons
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q93', 'information_and_ideas',
  'Roman dodecahedrons are hollow bronze artifacts that have been found in parts of Europe once ruled by Rome, mainly in the northwest, and whose purpose continues to elude explanation. These items consist of twelve planar faces (each one in the shape of a regular pentagon) with a knob at every corner. Scholars have speculated that the dodecahedrons might have been used for religious purposes, though no known Roman documents mention any rituals that include these items. Alternatively, uses in timekeeping and mathematics have been proposed—again, without written verification. Indeed, the mystery surrounding the dodecahedrons could be resolved if ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 89% of its users answer it correctly, in 51s on average; the middle half of correct answers take 34s to 1:16.',
  '[
    {"label": "A", "body": "additional dodecahedrons are found in areas once dominated by ancient Rome."},
    {"label": "B", "body": "scholars postulate additional uses for the dodecahedrons."},
    {"label": "C", "body": "Roman writings explaining the practical intentions for the dodecahedrons are discovered."},
    {"label": "D", "body": "timekeeping devices resembling the dodecahedrons are discovered outside Europe."}]'::jsonb,
  'C', 'Why C is correct: The mystery is what the dodecahedrons were for. The text says twice that the existing theories lack written support: "no known Roman documents" mention them in rituals, and the other uses are "without written verification." Roman writings that explain their purpose would supply exactly the evidence that is missing.

Why the others are wrong
A: Many dodecahedrons have already been found in former Roman areas, and their purpose is still unknown. More of the same would not explain it.
B: Scholars already have several theories. The problem is a lack of proof, not a lack of ideas.
D: Similar devices from outside Europe would not show how the Romans used their own dodecahedrons.',
  'published', 'inferences');

-- Q94 · The Korean Wave and Indonesian noodles
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q94', 'information_and_ideas',
  'Heri Suheri, Somadi Sosrohadi, and colleagues have researched the manner in which products meant to be affiliated with one national culture are advertised within a different cultural context—here, the strategies used to market South Korean-inspired products in Indonesia. In particular, they investigated how advertising for instant noodles, including those of the Indonesian brand Mie Sedaap, relied upon Hallyu culture—the South Korean film, music, and visual design, also known as the "Korean Wave," that has spread internationally since the 1990s. Their work suggests that a combination of Hallyu-based motifs (such as Korean lettering and the presence of the South Korean singer and actor Choi Siwon in marketing materials) enables Mie Sedaap to effectively position its products within Hallyu culture at large.',
  null,
  'Based on the text, what assumption underlies the conclusion reached by Suheri, Sosrohadi, and colleagues?',
  'hard', 'OnePrep rates this hard: 51% of its users answer it correctly, in 1:29 on average; the middle half of correct answers take 58s to 2:10.',
  '[
    {"label": "A", "body": "Indonesian marketing based on Hallyu culture has been inspired by specific marketing campaigns that occurred in South Korea earlier in Hallyu culture''s emergence."},
    {"label": "B", "body": "Consumers would be unlikely to attribute an Indonesian product to Hallyu culture in the absence of a relatively large number of Hallyu culture motifs in that product''s marketing materials."},
    {"label": "C", "body": "Hallyu culture is recognizable to Indonesian consumers due to the absence of Hallyu-like motifs in Indonesian visual design."},
    {"label": "D", "body": "A product does not need to originate directly from Hallyu culture in order to be convincingly situated within Hallyu culture."}]'::jsonb,
  'D', 'Why D is correct: Mie Sedaap is an Indonesian brand, yet the researchers conclude that its marketing can "effectively position its products within Hallyu culture." That conclusion only makes sense if a product from outside South Korea can still be convincingly linked to Hallyu culture.

Why the others are wrong
A: The conclusion does not depend on where the marketing ideas came from. The text never mentions earlier campaigns in South Korea.
B: The researchers find that a combination of motifs works. They do not need to assume that a large number is required or that fewer would fail.
C: The text says nothing about whether Indonesian design has similar motifs, or that this is why consumers recognize Hallyu culture.',
  'published', 'inferences');

-- Q95 · Water hyacinth and hurricanes
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q95', 'information_and_ideas',
  'Known for its showy lavender flowers, the water hyacinth is much more deadly than it looks: this floating aquatic plant proliferates quickly, sometimes covering entire lakes, blocking sunlight and reducing the oxygen available to sensitive underwater ecosystems. Given these dangers, homeowners and gardeners are often urged to avoid planting this species, though the US Geological Survey has warned that floodwaters from hurricanes can also spread water hyacinth, potentially carrying it to lakes that people seldom visit. The danger, here, is that the water hyacinth would ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 54s on average; the middle half of correct answers take 35s to 1:19.',
  '[
    {"label": "A", "body": "spread further if it reaches a lake that is routinely visited by humans."},
    {"label": "B", "body": "only partially cover any lake that it reaches."},
    {"label": "C", "body": "absorb nutrients from its new ecosystem while introducing substances that would harm other organisms."},
    {"label": "D", "body": "spread rapidly and harm aquatic ecosystems regardless of human activity."}]'::jsonb,
  'D', 'Why D is correct: The text says that water hyacinth "proliferates quickly" and harms underwater ecosystems. People can choose not to plant it, but floodwaters may still carry it to "lakes that people seldom visit." The danger is that it would spread and do damage whatever people do.

Why the others are wrong
A: "Here" refers to lakes that people seldom visit, not to lakes with many visitors.
B: The text says that the plant can cover "entire lakes," and covering only part of a lake would be less of a danger.
C: The text says that the plant does harm by blocking sunlight and reducing oxygen. It never mentions harmful substances.',
  'published', 'inferences');

-- Q96 · Goldfish
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q96', 'information_and_ideas',
  'The common goldfish (Carassius auratus) is a freshwater fish first domesticated in China at least 1,000 years ago—a species that has proliferated, with problematic results, in much more recent times. Goldfish varieties including the Fantail, Comet, and Black Telescope can now be purchased in many pet stores. Because some owners become weary of tending to goldfish, these animals have been ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 53% of its users answer it correctly, in 53s on average; the middle half of correct answers take 34s to 1:24.',
  '[
    {"label": "A", "body": "relocated to bodies of water that have low species diversity."},
    {"label": "B", "body": "returned to their original East Asian habitats for the purposes of further study."},
    {"label": "C", "body": "raised in a variety of lake habitats without damaging effects."},
    {"label": "D", "body": "released into lakes in a manner that disrupts the ecology of water systems."}]'::jsonb,
  'D', 'Why D is correct: The text says that goldfish have spread "with problematic results," and the last sentence begins with owners who are tired of caring for them. The ending should connect the two: tired owners let the fish go in lakes, where they cause harm.

Why the others are wrong
A: The text never mentions how many species live in the water, and this choice does not name a problem.
B: Owners who are tired of their pets would not be likely to send them to East Asia for study, and the text never mentions research.
C: "Without damaging effects" contradicts "with problematic results."',
  'published', 'inferences');

-- Q97 · Courbet's realism
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q97', 'information_and_ideas',
  'Painterly "realism" has routinely been cited as the style that motivated French artist Gustave Courbet, whose canvases depict everyday people in unaffected poses. Such an approach seems to thoroughly inform The Painter''s Studio (1855). Here, clusters of people gather around the central figure of a painter at an easel. On closer examination, though, this Courbet canvas reveals that it is not a fully realistic scene. The figures, though unassuming and truthfully modeled, represent diverse individuals (writers, merchants, and beggars) who would be unlikely to gather for a single social event, offering evidence that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 76% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 45s to 1:53.',
  '[
    {"label": "A", "body": "Courbet''s form of realism could accommodate unrealistic scenarios."},
    {"label": "B", "body": "many of Courbet''s paintings revolve around implausible situations."},
    {"label": "C", "body": "only a few of the figures in The Painter''s Studio are recognizable as real people."},
    {"label": "D", "body": "Courbet satirized the techniques used by other realist painters."}]'::jsonb,
  'A', 'Why A is correct: The people in the painting are "truthfully modeled," which fits Courbet''s realist style. The scene itself is unlikely, because such different people would not normally gather together. The painting therefore shows that his realism could include an unrealistic situation.

Why the others are wrong
B: The text discusses only one painting with an unlikely scene. It gives no evidence about many of them.
C: The text never says how many of the figures can be identified as real people.
D: The text does not mention other realist painters or suggest that Courbet was mocking anyone.',
  'published', 'inferences');

-- Q98 · The Kayapo: Out of the Forest
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q98', 'information_and_ideas',
  'Charting the Kayapo people''s organized protest against the building of a dam in their region of Brazil, The Kayapo: Out of the Forest (1989) is an anthropological documentary that reveals its subjects'' attempts to balance competing social forces. Appealing largely for its educational value, the footage is evidence of the filmmakers'' attempts to bring technology into a somewhat accepting traditional setting. Scenes depicting Kayapo chiefs who travel by airplane and visit a large existing dam signal that Kayapo participants ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 50% of its users answer it correctly, in 1:03 on average; the middle half of correct answers take 34s to 1:45.',
  '[
    {"label": "A", "body": "are increasingly likely to adopt advanced technologies in response to economic pressures."},
    {"label": "B", "body": "consulted the filmmakers in order to arrive at a compromise with the builders of the dams."},
    {"label": "C", "body": "continue to see new technologies as capable of threatening the longevity of their culture."},
    {"label": "D", "body": "allowed the use of video and transportation technologies as logistical necessities."}]'::jsonb,
  'D', 'Why D is correct: The text says that the filmmakers brought technology into a "somewhat accepting" setting, and the scenes show chiefs being filmed as they travel by airplane. This suggests that the Kayapo participants accepted cameras and airplanes as practical tools while they organized their protest.

Why the others are wrong
A: The text describes what happened in one film. It does not predict what the Kayapo will do or mention economic pressures.
B: The text says that the Kayapo protested against the dam. It never mentions a compromise.
C: The Kayapo opposed the dam, but these scenes show them using technology, and the text calls the setting "somewhat accepting."',
  'published', 'inferences');

-- Q99 · Hamlet
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q99', 'information_and_ideas',
  'Hamlet is a circa 1601 play by William Shakespeare. In the scene that follows, Prince Hamlet of Denmark is in mourning for his father. Gertrude is Hamlet''s mother.

GERTRUDE: Good Hamlet, cast thy nighted colour off,
And let thine eye look like a friend on Denmark.
Do not for ever with thy vailed lids
Seek for thy noble father in the dust:
Thou know''st ''tis common, all that lives must die,
Passing through nature to eternity.

HAMLET: Ay, madam, it is common.

GERTRUDE: If it be,
Why seems it so particular with thee?

HAMLET: Seems, madam! nay, it is; I know not seems.
''Tis not alone my inky cloak, good mother,
Nor customary suits of solemn black,
Nor windy suspiration of forced breath,
No, nor the fruitful river in the eye,
Nor the dejected haviour of the visage,
Together with all forms, moods, shows of grief,
That can denote me truly.',
  null,
  'What does the text suggest about Hamlet''s interactions with Gertrude?',
  'hard', 'OnePrep rates this hard: 57% of its users answer it correctly, in 1:21 on average; the middle half of correct answers take 53s to 1:59.',
  '[
    {"label": "A", "body": "Hamlet listens when Gertrude is speaking but ultimately does not sympathize with her."},
    {"label": "B", "body": "Hamlet''s grief for his father is aggravated by Gertrude''s own melancholy state."},
    {"label": "C", "body": "Hamlet''s relationship to Gertrude causes strain for Hamlet but provides solace for Gertrude herself."},
    {"label": "D", "body": "Hamlet repeats some of Gertrude''s exact words because he finds her interpretations of especially complex ideas difficult to comprehend."}]'::jsonb,
  'A', 'Why A is correct: Hamlet clearly hears what Gertrude says, because he picks up her words "common" and "seems" in his replies. But he does not accept her view that he should stop grieving. He objects to "seems" and insists that his grief is real and goes deeper than anything that shows on the outside.

Why the others are wrong
B: Gertrude is not melancholy here. She is urging Hamlet to stop mourning.
C: Nothing in the scene shows Gertrude being comforted. She is questioning why her son still grieves.
D: Hamlet repeats her words to challenge them, not because he is confused. He understands her well enough to disagree.',
  'published', 'inferences');

-- Q100 · Neuroplasticity and society
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q100', 'information_and_ideas',
  'Neuroplasticity—that is, the brain''s ability to form new connections over time—has been of much interest to cognitive scientists who study adults. In part, the growing awareness that adult brains retain pronounced flexibility, or "plasticity," has challenged researchers to evaluate how individuals respond to stimuli well beyond late childhood. Recently, considerations surrounding neuroplasticity have broadened further, as Parisa Gazerani and others have noted that societal concerns, from data privacy to public implications, are gaining increased relevance to neuroscience interventions. Thus, it is now best to understand neuroplasticity as ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 52% of its users answer it correctly, in 1:12 on average; the middle half of correct answers take 44s to 1:50.',
  '[
    {"label": "A", "body": "socially consequential despite the narrower focus that guided earlier approaches."},
    {"label": "B", "body": "likely to assume exactly the same forms in children and in adults."},
    {"label": "C", "body": "relevant primarily to the thought processes of individual adults."},
    {"label": "D", "body": "underrepresented in discussions of data privacy, despite its growing acceptance in social science disciplines."}]'::jsonb,
  'A', 'Why A is correct: The text first describes research on how individual brains respond to stimuli. It then says that the topic has "broadened further" to include "societal concerns" such as data privacy. Neuroplasticity should therefore now be seen as something that matters to society, not only to individuals.

Why the others are wrong
B: The text says that adult brains are flexible too, but never that plasticity takes exactly the same form in children and adults.
C: This describes the earlier, narrower focus. The text says that considerations have since broadened.
D: The text says that data privacy is becoming more relevant to this field. It does not say that neuroplasticity is missing from those discussions.',
  'published', 'inferences');

-- Q101 · Negative words and children's memory
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q101', 'information_and_ideas',
  'Researchers such as Cornell University''s Charles Brainerd and Valerie Reyna, who have studied how negative emotions affect children''s memories, face a dilemma: how can they assess responses to negative material without actually upsetting young experiment participants in any lasting way? One solution, which Brainerd, Reyna, and colleagues used in a 2010 study featuring 7-year-olds, 11-year-olds, and young adults, is to present lists of negative words like "pain" and "injury," not more vivid negative stimuli. This indirect method can be an effective answer to the dilemma, indicating that ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 74% of its users answer it correctly, in 55s on average; the middle half of correct answers take 35s to 1:24.',
  '[
    {"label": "A", "body": "children respond to some negative stimuli without becoming deeply upset."},
    {"label": "B", "body": "young adults do not react to word lists as strongly as younger participants do."},
    {"label": "C", "body": "children understand a negative word more easily than a negative situation."},
    {"label": "D", "body": "presenting negative scenarios in an experiment will often lead to invalid results."}]'::jsonb,
  'A', 'Why A is correct: The dilemma is how to study children''s responses to negative material "without actually upsetting" them in a lasting way. If word lists are "an effective answer to the dilemma," they must do both things: get a response from children and avoid deeply upsetting them.

Why the others are wrong
B: The text says that both children and young adults took part, but it never compares how strongly they reacted.
C: The word lists were chosen because they are less upsetting, not because they are easier to understand.
D: The worry about more vivid material is that it could upset children, not that it would give invalid results.',
  'published', 'inferences');

-- Q102 · Egyptian statues without noses
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q102', 'information_and_ideas',
  'According to Elizabeth Treptow of the Brooklyn Museum, the fact that so many ancient Egyptian statues have missing noses is often much more than a coincidence or a product of unintentional wear. Because images were believed to hold power, removing a statue''s nose became a symbolic, or even superstitious, way of impairing that statue''s power. Statues of Egyptian rulers and officials have been found with noses removed by their opponents, as have noseless statues of deities that fell out of favor as new religions emerged. This evidence indicates that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 69% of its users answer it correctly, in 1:08 on average; the middle half of correct answers take 46s to 1:41.',
  '[
    {"label": "A", "body": "Egyptian statues that no longer have noses are considered particularly difficult to interpret."},
    {"label": "B", "body": "removing the noses of statues could be a way of condemning political as well as religious figures."},
    {"label": "C", "body": "religious motivations eventually replaced political motivations for removing the noses of ancient Egyptian statues."},
    {"label": "D", "body": "ancient Egyptians viewed statues of people and statues of divinities as interchangeable."}]'::jsonb,
  'B', 'Why B is correct: The text says that removing a nose was a way to weaken a statue''s power. It then gives two kinds of examples: "rulers and officials," who are political figures, and "deities that fell out of favor," who are religious figures. Removing noses could therefore be used against both.

Why the others are wrong
A: The text never says that noseless statues are hard to interpret.
C: The text gives political and religious examples side by side. It does not say that one motive replaced the other.
D: Both kinds of statue were damaged in the same way, but that does not mean that Egyptians saw them as interchangeable.',
  'published', 'inferences');

-- Q103 · Open road tolling
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q103', 'information_and_ideas',
  'Freeway toll collection systems gather revenue for toll authorities within the US, with the replacement of tollbooths (which require drivers to stop and pay) by digital scanning systems (which can gather tolls without appreciably slowing freeway traffic) known as open road tolling (ORT) potentially minimizing disruptions to traffic flow. Even so, consultant Christopher Tomlinson of the firm Deloitte compellingly explains that such efficiencies have not moved in tandem with the administrative innovations needed for the full efficacy of digital arrangements. By Deloitte''s account, US toll authorities fail to collect more than 2 billion USD annually, most likely because ______',
  null,
  'Which choice most logically completes the text?',
  'hard', 'OnePrep rates this hard: 65% of its users answer it correctly, in 55s on average; the middle half of correct answers take 30s to 1:34.',
  '[
    {"label": "A", "body": "inefficiencies within the backend systems meant to tally and process ORT payments, more than within the digital scanning systems located on freeways, continue to disrupt revenue collection."},
    {"label": "B", "body": "systems that couple traffic deceleration with ORT can more efficiently process tolls than otherwise comparable systems that use neither of these toll collection methods."},
    {"label": "C", "body": "ORT proves most likely to eliminate purely administrative inefficiencies when utilized in such a manner as to both increase traffic volumes and mitigate traffic congestion."},
    {"label": "D", "body": "digital scanning systems introduce problems that are principally bureaucratic, though these inherent weaknesses tend to be exacerbated by the ongoing use of both tollbooths and ORT infrastructure."}]'::jsonb,
  'A', 'Why A is correct: The text says that ORT works well on the road but that "administrative innovations" have not kept pace. The missing money is therefore most likely lost after the scan, in the backend systems that tally and process payments, more than on the freeway itself.

Why the others are wrong
B: ORT is meant to avoid slowing traffic. The text never discusses systems that combine it with slower traffic.
C: The text does not say that more traffic would fix administrative problems, and this would not explain why money goes uncollected.
D: The text never says that scanning systems cause bureaucratic problems or that using tollbooths alongside ORT makes things worse.',
  'published', 'inferences');

-- Q104 · Why websites log users out
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q104', 'information_and_ideas',
  'Websites that frequently log out their users after relatively short periods of inactivity (say, 10–15 minutes) often do so for reasons of security. If a user is on a public device, if a site contains sensitive information, or if there is a risk of inattentiveness, the dangers of improper access to information must be managed. Logging out users is one way to do so. Still, there are other reasons inherent in the resources used by websites and servers that explain frequent logouts. For example, automatically terminating inactive sessions after 10–15 minutes could ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 66% of its users answer it correctly, in 1:02 on average; the middle half of correct answers take 42s to 1:33.',
  '[
    {"label": "A", "body": "cause website visitors to become less attentive even in the course of relatively long sessions on the site."},
    {"label": "B", "body": "help a company with a website to minimize the cost of maintaining the site itself."},
    {"label": "C", "body": "inevitably evolve into a policy of logging out users after a longer period of time."},
    {"label": "D", "body": "limit the accessibility of a website to public devices only."}]'::jsonb,
  'B', 'Why B is correct: "Still" moves from security to "other reasons inherent in the resources used by websites and servers." The example must be about resources. Ending inactive sessions means that the servers have less to keep running, which could lower the cost of maintaining the site.

Why the others are wrong
A: Making visitors less attentive is not a reason for logging them out, and it has nothing to do with resources.
C: The text never suggests that short limits turn into longer ones.
D: The text mentions public devices as a security risk. Logging users out would not restrict a site to those devices.',
  'published', 'inferences');

-- Q105 · Watersheds and drainage
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q105', 'information_and_ideas',
  'A watershed is an area of land that drains rainfall and streams to a common outlet. Within a watershed, soil and vegetation allow some precipitation to infiltrate the ground, reducing the amount that flows over the surface into streams. Engineers designing stormwater drainage systems can imitate these natural processes to reduce flood risk. A drainage system may increase the risk of flooding if it is designed in such a manner that ______',
  null,
  'Which choice most logically completes the text?',
  'medium', 'OnePrep rates this medium: 60% of its users answer it correctly, in 1:13 on average; the middle half of correct answers take 46s to 1:50.',
  '[
    {"label": "A", "body": "so much precipitation infiltrates the ground that less surface water reaches a stream than expected."},
    {"label": "B", "body": "it collects runoff from more than one part of a watershed."},
    {"label": "C", "body": "much of the precipitation outside the area it serves never enters the system."},
    {"label": "D", "body": "it channels runoff into a stream without allowing enough water to infiltrate the ground."}]'::jsonb,
  'D', 'Why D is correct: The text says that when water soaks into the ground, less of it flows into streams, and that copying this process reduces flood risk. A system that does the opposite, sending runoff straight into a stream without letting enough soak in, would increase the risk.

Why the others are wrong
A: If less surface water reaches a stream, flooding becomes less likely, not more.
B: The text gives no reason why collecting runoff from several places would by itself cause flooding.
C: Precipitation outside the area that the system serves would not be expected to enter it, so this is not a design problem.',
  'published', 'inferences');

-- Q106 · Blue jays and structural coloration
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q106', 'information_and_ideas',
  'Structural coloration explains how certain bird feathers attain saturated hues of deep or powder blue, as well as how some feathers display iridescence—the assumption of multiple bright colors that shift with the angle of light. Under structural coloration, a feather''s physical structure—specifically, the arrangement of its proteins and air pockets at a nanostructure level—explains how a specific color emerges in the complete absence of pigments that impart said color. This exact phenomenon, scientists note, accounts for the signature blue coloration of the North American blue jay, whose plumage may serve purposes as diverse as mate selection, signaling among jays themselves, and camouflage from predators.',
  null,
  'What does the text suggest about the feathers of blue jays?',
  'hard', 'OnePrep rates this hard: 35% of its users answer it correctly, in 1:30 on average; the middle half of correct answers take 59s to 2:14.',
  '[
    {"label": "A", "body": "Considerable disruptions to the physical structure of these feathers would be likely to cause the feathers to appear a color other than blue."},
    {"label": "B", "body": "The feathers of blue jays would be most likely to exhibit iridescence to facilitate survival strategies such as camouflage had these jays not developed feathers that exhibit blue coloring through structural coloration."},
    {"label": "C", "body": "Due to structural coloration, the feathers of blue jays that facilitate signaling differ at the nanoscale from the feathers that facilitate mate selection."},
    {"label": "D", "body": "Blue jays exhibit structural coloration as the result of mate selection choices that gradually inhibit the production of blue pigment within the jays'' feathers."}]'::jsonb,
  'A', 'Why A is correct: The text says that a blue jay''s blue comes from the "physical structure" of its feathers, "in the complete absence of pigments" of that color. If the structure creates the blue, then badly damaging the structure would probably make the blue disappear.

Why the others are wrong
B: The text never suggests what blue jays would look like if they had not developed blue feathers.
C: The text lists several purposes for the plumage. It does not say that different feathers serve different purposes or have different structures.
D: The text says that the blue does not come from pigment. It never says that mate selection caused blue pigment to disappear.',
  'published', 'inferences');

-- Q107 · Novels of the leisure class
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q107', 'information_and_ideas',
  'When explaining the proliferation of late nineteenth-century novels depicting the "leisure class" (i.e., a milieu of financially well-off individuals with disposable time for travel and entertainment), scholars sometimes emphasize the correspondences between characters hailing from this "class" and those actual readers of novels who hailed from the "leisure class" themselves. Members of such an audience would possess the free time needed to indulge in novels and would, purportedly, sympathize with protagonists of similar backgrounds, though "leisure class" characters—not having to devote considerable attention to mundane, obligatory work within a realistic novel—would also be able to plausibly spend much of their time navigating personal interactions meant to create moments of particularly high intensity.',
  null,
  'Based on the text, what is one similarity between "leisure class" novel characters and actual people from the same segment of society?',
  'hard', 'OnePrep rates this hard: 72% of its users answer it correctly, in 1:36 on average; the middle half of correct answers take 1:01 to 2:23.',
  '[
    {"label": "A", "body": "Preoccupation with high-intensity relationships within professional contexts"},
    {"label": "B", "body": "A fascination with invented characters whose activities make them easily identifiable as members of the \"leisure class\" itself"},
    {"label": "C", "body": "Sufficient free time to indulge in enjoyable activities without necessarily worrying about financial constraints"},
    {"label": "D", "body": "An aversion to obligatory work in favor of more spontaneous career and travel choices"}]'::jsonb,
  'C', 'Why C is correct: The text defines the "leisure class" as "financially well-off individuals with disposable time for travel and entertainment." That definition fits both groups: the readers have "free time" for novels, and the characters do not have to spend much time on "obligatory work."

Why the others are wrong
A: The high-intensity moments belong to the characters'' personal lives, not to professional settings, and the text does not say that real people shared them.
B: An interest in "leisure class" characters describes the readers. The text does not say that the characters themselves read about such people.
D: The text says that the characters do not have to do much obligatory work. It does not say that either group dislikes work or makes spontaneous career choices.',
  'published', 'inferences');

-- Q108 · Dating planets by their craters
perform seed_bank_item(
  'ENG-PRACTICE-INF-Q108', 'information_and_ideas',
  'One option available to scientists in approximating the age of a moon or planet is counting the number of impact craters. If such craters abound on a planet''s surface, that surface can be understood as relatively "old," since a longer lifespan would result in more opportunities, on average, for meteoroids to collide with it. Though seemingly straightforward, this method becomes an unreliable guide to the age of the planet itself if volcanic activity and resulting lava flows efface meteoroid impact craters. A relatively smooth-surfaced planet ______',
  null,
  'Which choice most logically completes the text?',
  'easy', 'OnePrep rates this easy: 70% of its users answer it correctly, in 1:04 on average; the middle half of correct answers take 40s to 1:35.',
  '[
    {"label": "A", "body": "would exhibit a low count of unusually large impact craters."},
    {"label": "B", "body": "could only be found in a portion of its solar system where meteoroid collisions are rare."},
    {"label": "C", "body": "would be notable for exhibiting little volcanic activity over time."},
    {"label": "D", "body": "could be much older than a count of its impact craters would indicate."}]'::jsonb,
  'D', 'Why D is correct: Few craters would normally suggest a young planet. But the text says that lava can "efface," or wipe away, craters. A smooth planet may therefore have had many craters that are now covered, so it could be much older than the count suggests.

Why the others are wrong
A: The text discusses the number of craters, not their size.
B: The text gives another reason for a smooth surface: lava can cover craters. Collisions do not have to be rare.
C: This reverses the text. Volcanic activity is what makes a surface smooth, so a smooth planet may have had a lot of it.',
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
    'ENG-PRACTICE-INF-Q23',
    'ENG-PRACTICE-INF-Q24',
    'ENG-PRACTICE-INF-Q25',
    'ENG-PRACTICE-INF-Q26',
    'ENG-PRACTICE-INF-Q27',
    'ENG-PRACTICE-INF-Q28',
    'ENG-PRACTICE-INF-Q29',
    'ENG-PRACTICE-INF-Q30',
    'ENG-PRACTICE-INF-Q31',
    'ENG-PRACTICE-INF-Q32',
    'ENG-PRACTICE-INF-Q33',
    'ENG-PRACTICE-INF-Q34',
    'ENG-PRACTICE-INF-Q35',
    'ENG-PRACTICE-INF-Q36',
    'ENG-PRACTICE-INF-Q37',
    'ENG-PRACTICE-INF-Q38',
    'ENG-PRACTICE-INF-Q39',
    'ENG-PRACTICE-INF-Q40',
    'ENG-PRACTICE-INF-Q41',
    'ENG-PRACTICE-INF-Q42',
    'ENG-PRACTICE-INF-Q43',
    'ENG-PRACTICE-INF-Q44',
    'ENG-PRACTICE-INF-Q45',
    'ENG-PRACTICE-INF-Q46',
    'ENG-PRACTICE-INF-Q47',
    'ENG-PRACTICE-INF-Q48',
    'ENG-PRACTICE-INF-Q49',
    'ENG-PRACTICE-INF-Q50',
    'ENG-PRACTICE-INF-Q51',
    'ENG-PRACTICE-INF-Q52',
    'ENG-PRACTICE-INF-Q53',
    'ENG-PRACTICE-INF-Q54',
    'ENG-PRACTICE-INF-Q55',
    'ENG-PRACTICE-INF-Q56',
    'ENG-PRACTICE-INF-Q57',
    'ENG-PRACTICE-INF-Q58',
    'ENG-PRACTICE-INF-Q59',
    'ENG-PRACTICE-INF-Q60',
    'ENG-PRACTICE-INF-Q61',
    'ENG-PRACTICE-INF-Q62',
    'ENG-PRACTICE-INF-Q63',
    'ENG-PRACTICE-INF-Q64',
    'ENG-PRACTICE-INF-Q65',
    'ENG-PRACTICE-INF-Q66',
    'ENG-PRACTICE-INF-Q67',
    'ENG-PRACTICE-INF-Q68',
    'ENG-PRACTICE-INF-Q69',
    'ENG-PRACTICE-INF-Q70',
    'ENG-PRACTICE-INF-Q71',
    'ENG-PRACTICE-INF-Q72',
    'ENG-PRACTICE-INF-Q73',
    'ENG-PRACTICE-INF-Q74',
    'ENG-PRACTICE-INF-Q75',
    'ENG-PRACTICE-INF-Q76',
    'ENG-PRACTICE-INF-Q77',
    'ENG-PRACTICE-INF-Q78',
    'ENG-PRACTICE-INF-Q79',
    'ENG-PRACTICE-INF-Q80',
    'ENG-PRACTICE-INF-Q81',
    'ENG-PRACTICE-INF-Q82',
    'ENG-PRACTICE-INF-Q83',
    'ENG-PRACTICE-INF-Q84',
    'ENG-PRACTICE-INF-Q85',
    'ENG-PRACTICE-INF-Q86',
    'ENG-PRACTICE-INF-Q87',
    'ENG-PRACTICE-INF-Q88',
    'ENG-PRACTICE-INF-Q89',
    'ENG-PRACTICE-INF-Q90',
    'ENG-PRACTICE-INF-Q91',
    'ENG-PRACTICE-INF-Q92',
    'ENG-PRACTICE-INF-Q93',
    'ENG-PRACTICE-INF-Q94',
    'ENG-PRACTICE-INF-Q95',
    'ENG-PRACTICE-INF-Q96',
    'ENG-PRACTICE-INF-Q97',
    'ENG-PRACTICE-INF-Q98',
    'ENG-PRACTICE-INF-Q99',
    'ENG-PRACTICE-INF-Q100',
    'ENG-PRACTICE-INF-Q101',
    'ENG-PRACTICE-INF-Q102',
    'ENG-PRACTICE-INF-Q103',
    'ENG-PRACTICE-INF-Q104',
    'ENG-PRACTICE-INF-Q105',
    'ENG-PRACTICE-INF-Q106',
    'ENG-PRACTICE-INF-Q107',
    'ENG-PRACTICE-INF-Q108'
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

-- All 86 of this batch in, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-INF-Q23',
    'ENG-PRACTICE-INF-Q24',
    'ENG-PRACTICE-INF-Q25',
    'ENG-PRACTICE-INF-Q26',
    'ENG-PRACTICE-INF-Q27',
    'ENG-PRACTICE-INF-Q28',
    'ENG-PRACTICE-INF-Q29',
    'ENG-PRACTICE-INF-Q30',
    'ENG-PRACTICE-INF-Q31',
    'ENG-PRACTICE-INF-Q32',
    'ENG-PRACTICE-INF-Q33',
    'ENG-PRACTICE-INF-Q34',
    'ENG-PRACTICE-INF-Q35',
    'ENG-PRACTICE-INF-Q36',
    'ENG-PRACTICE-INF-Q37',
    'ENG-PRACTICE-INF-Q38',
    'ENG-PRACTICE-INF-Q39',
    'ENG-PRACTICE-INF-Q40',
    'ENG-PRACTICE-INF-Q41',
    'ENG-PRACTICE-INF-Q42',
    'ENG-PRACTICE-INF-Q43',
    'ENG-PRACTICE-INF-Q44',
    'ENG-PRACTICE-INF-Q45',
    'ENG-PRACTICE-INF-Q46',
    'ENG-PRACTICE-INF-Q47',
    'ENG-PRACTICE-INF-Q48',
    'ENG-PRACTICE-INF-Q49',
    'ENG-PRACTICE-INF-Q50',
    'ENG-PRACTICE-INF-Q51',
    'ENG-PRACTICE-INF-Q52',
    'ENG-PRACTICE-INF-Q53',
    'ENG-PRACTICE-INF-Q54',
    'ENG-PRACTICE-INF-Q55',
    'ENG-PRACTICE-INF-Q56',
    'ENG-PRACTICE-INF-Q57',
    'ENG-PRACTICE-INF-Q58',
    'ENG-PRACTICE-INF-Q59',
    'ENG-PRACTICE-INF-Q60',
    'ENG-PRACTICE-INF-Q61',
    'ENG-PRACTICE-INF-Q62',
    'ENG-PRACTICE-INF-Q63',
    'ENG-PRACTICE-INF-Q64',
    'ENG-PRACTICE-INF-Q65',
    'ENG-PRACTICE-INF-Q66',
    'ENG-PRACTICE-INF-Q67',
    'ENG-PRACTICE-INF-Q68',
    'ENG-PRACTICE-INF-Q69',
    'ENG-PRACTICE-INF-Q70',
    'ENG-PRACTICE-INF-Q71',
    'ENG-PRACTICE-INF-Q72',
    'ENG-PRACTICE-INF-Q73',
    'ENG-PRACTICE-INF-Q74',
    'ENG-PRACTICE-INF-Q75',
    'ENG-PRACTICE-INF-Q76',
    'ENG-PRACTICE-INF-Q77',
    'ENG-PRACTICE-INF-Q78',
    'ENG-PRACTICE-INF-Q79',
    'ENG-PRACTICE-INF-Q80',
    'ENG-PRACTICE-INF-Q81',
    'ENG-PRACTICE-INF-Q82',
    'ENG-PRACTICE-INF-Q83',
    'ENG-PRACTICE-INF-Q84',
    'ENG-PRACTICE-INF-Q85',
    'ENG-PRACTICE-INF-Q86',
    'ENG-PRACTICE-INF-Q87',
    'ENG-PRACTICE-INF-Q88',
    'ENG-PRACTICE-INF-Q89',
    'ENG-PRACTICE-INF-Q90',
    'ENG-PRACTICE-INF-Q91',
    'ENG-PRACTICE-INF-Q92',
    'ENG-PRACTICE-INF-Q93',
    'ENG-PRACTICE-INF-Q94',
    'ENG-PRACTICE-INF-Q95',
    'ENG-PRACTICE-INF-Q96',
    'ENG-PRACTICE-INF-Q97',
    'ENG-PRACTICE-INF-Q98',
    'ENG-PRACTICE-INF-Q99',
    'ENG-PRACTICE-INF-Q100',
    'ENG-PRACTICE-INF-Q101',
    'ENG-PRACTICE-INF-Q102',
    'ENG-PRACTICE-INF-Q103',
    'ENG-PRACTICE-INF-Q104',
    'ENG-PRACTICE-INF-Q105',
    'ENG-PRACTICE-INF-Q106',
    'ENG-PRACTICE-INF-Q107',
    'ENG-PRACTICE-INF-Q108'
     ])
     and q.skill = 'inferences'
     and q.status = 'published';
  if n <> 86 then
    raise exception 'Inferences practice questions (batch 2): % of 86 in the English pool', n;
  end if;
end $check$;
