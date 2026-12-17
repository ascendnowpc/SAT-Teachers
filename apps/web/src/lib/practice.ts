import { SECTIONS, sectionLabel, skillLabel } from './constants'
import type { OptionLabel, Subject } from './types'

/**
 * Practise on your own (0112): a topic and a level, ten questions, each marked
 * as soon as it is answered. Nothing here is a check-in: it counts toward no
 * progress line and no report.
 */

export type Level = 'easy' | 'medium' | 'hard'

export const LEVELS: { value: Level; label: string }[] = [
  { value: 'easy', label: 'Easy' },
  { value: 'medium', label: 'Medium' },
  { value: 'hard', label: 'Hard' },
]

export type LevelCounts = Record<Level, number>

/** One skill's questions per level, as the server counts them. */
export interface PracticeTopic extends LevelCounts {
  subject: Subject
  section: string
  skill: string
}

/** The set they left half done. */
export interface PracticeOpen {
  id: string
  subject: Subject
  section: string
  skill: string | null
  level: Level
  answered: number
  total: number
}

export interface PracticeMenu {
  topics: PracticeTopic[]
  open: PracticeOpen | null
}

export interface PracticeQuestion {
  id: string
  answer_kind: 'choice' | 'entry'
  passage: string | null
  passage_underline: string | null
  stem: string
  image_url: string | null
  options: { label: OptionLabel; body: string; image_url: string | null }[]
}

export interface PracticeItem {
  position: number
  answered: boolean
  chosen: OptionLabel | null
  entered: string | null
  is_correct: boolean | null
  /** These three only once it is answered. */
  correct_option: OptionLabel | null
  accepted: string | null
  explanation: string | null
  question: PracticeQuestion
}

export interface PracticeSet {
  id: string
  subject: Subject
  section: string
  skill: string | null
  level: Level
  finished_at: string | null
  items: PracticeItem[]
}

/** A domain, with what it holds at each level, and its skills. */
export interface PracticeDomain {
  section: string
  label: string
  counts: LevelCounts
  skills: { skill: string; label: string; counts: LevelCounts }[]
}

/** "nonlinear_functions" → "Nonlinear functions", for a skill the lists do not name. */
function humanise(value: string): string {
  const words = value.replace(/_/g, ' ').trim()
  return words.charAt(0).toUpperCase() + words.slice(1)
}

export function practiceSkillLabel(skill: string): string {
  const named = skillLabel(skill)
  return named && named !== skill ? named : humanise(skill)
}

export function practiceSectionLabel(section: string): string {
  const named = sectionLabel(section)
  return named && named !== section ? named : humanise(section)
}

/** "Algebra" or "Linear functions": the skill when there is one. */
export function topicTitle(t: { section: string; skill: string | null }): string {
  return t.skill ? practiceSkillLabel(t.skill) : practiceSectionLabel(t.section)
}

export function levelLabel(level: Level): string {
  return LEVELS.find((l) => l.value === level)?.label ?? level
}

/** A subject's domains, in the order the SAT lists them, each with its skills. */
export function practiceDomains(topics: PracticeTopic[], subject: Subject): PracticeDomain[] {
  const order = SECTIONS[subject].map((s) => s.value)
  const bySection = new Map<string, PracticeDomain>()
  for (const t of topics) {
    if (t.subject !== subject) continue
    let d = bySection.get(t.section)
    if (!d) {
      d = {
        section: t.section,
        label: practiceSectionLabel(t.section),
        counts: { easy: 0, medium: 0, hard: 0 },
        skills: [],
      }
      bySection.set(t.section, d)
    }
    const counts = { easy: t.easy, medium: t.medium, hard: t.hard }
    for (const l of LEVELS) d.counts[l.value] += counts[l.value]
    d.skills.push({ skill: t.skill, label: practiceSkillLabel(t.skill), counts })
  }
  const rank = (s: string) => {
    const i = order.indexOf(s)
    return i === -1 ? order.length : i
  }
  return [...bySection.values()]
    .sort((a, b) => rank(a.section) - rank(b.section) || a.label.localeCompare(b.label))
    .map((d) => ({ ...d, skills: [...d.skills].sort((a, b) => a.label.localeCompare(b.label)) }))
}

/** How many questions a topic holds at a level; a whole domain when no skill is named. */
export function countAt(domains: PracticeDomain[], section: string, skill: string | null, level: Level): number {
  const d = domains.find((x) => x.section === section)
  if (!d) return 0
  if (!skill) return d.counts[level]
  return d.skills.find((s) => s.skill === skill)?.counts[level] ?? 0
}

/** The first question not yet answered; -1 when every one is. */
export function firstOpen(set: PracticeSet): number {
  return set.items.findIndex((i) => !i.answered)
}

export function practiceScore(set: PracticeSet): { right: number; of: number } {
  return {
    right: set.items.filter((i) => i.is_correct === true).length,
    of: set.items.length,
  }
}
