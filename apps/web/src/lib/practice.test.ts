import { describe, expect, it } from 'vitest'
import {
  countAt,
  firstOpen,
  levelLabel,
  practiceDomains,
  practiceScore,
  topicTitle,
  type PracticeItem,
  type PracticeSet,
  type PracticeTopic,
} from './practice'

const topics: PracticeTopic[] = [
  { subject: 'mathematics', section: 'advanced_math', skill: 'nonlinear_functions', easy: 5, medium: 9, hard: 0 },
  { subject: 'mathematics', section: 'algebra', skill: 'linear_functions', easy: 8, medium: 5, hard: 3 },
  { subject: 'mathematics', section: 'algebra', skill: 'linear_equations_in_one_variable', easy: 6, medium: 2, hard: 0 },
  { subject: 'english', section: 'craft_and_structure', skill: 'words_in_context', easy: 14, medium: 5, hard: 6 },
]

function item(position: number, answered: boolean, right: boolean | null = null): PracticeItem {
  return {
    position,
    answered,
    chosen: null,
    entered: null,
    is_correct: right,
    correct_option: null,
    accepted: null,
    explanation: null,
    question: { id: `q${position}`, answer_kind: 'choice', passage: null, passage_underline: null, stem: '', image_url: null, options: [] },
  }
}

function set(items: PracticeItem[]): PracticeSet {
  return { id: 's', subject: 'mathematics', section: 'algebra', skill: null, level: 'medium', finished_at: null, items }
}

describe('practiceDomains', () => {
  it('keeps one subject, in the SAT’s order, with the levels summed', () => {
    const d = practiceDomains(topics, 'mathematics')
    expect(d.map((x) => x.section)).toEqual(['algebra', 'advanced_math'])
    expect(d[0].counts).toEqual({ easy: 14, medium: 7, hard: 3 })
    expect(d[0].skills.map((s) => s.skill)).toEqual(['linear_equations_in_one_variable', 'linear_functions'])
  })

  it('names a skill the lists do not know in plain words', () => {
    const d = practiceDomains(
      [{ subject: 'english', section: 'information_and_ideas', skill: 'command_of_evidence', easy: 1, medium: 1, hard: 1 }],
      'english',
    )
    expect(d[0].skills[0].label).toBe('Command of evidence')
  })
})

describe('countAt', () => {
  const d = practiceDomains(topics, 'mathematics')
  it('counts a whole domain, or one skill', () => {
    expect(countAt(d, 'algebra', null, 'hard')).toBe(3)
    expect(countAt(d, 'algebra', 'linear_equations_in_one_variable', 'hard')).toBe(0)
    expect(countAt(d, 'geometry_and_trigonometry', null, 'easy')).toBe(0)
  })
})

describe('a set', () => {
  it('opens on the first question not answered', () => {
    expect(firstOpen(set([item(1, true, true), item(2, false), item(3, false)]))).toBe(1)
    expect(firstOpen(set([item(1, true, true)]))).toBe(-1)
  })

  it('scores what was right', () => {
    expect(practiceScore(set([item(1, true, true), item(2, true, false), item(3, true, true)]))).toEqual({ right: 2, of: 3 })
  })

  it('is called by its skill, or its domain', () => {
    expect(topicTitle({ section: 'algebra', skill: null })).toBe('Algebra')
    expect(topicTitle({ section: 'algebra', skill: 'linear_functions' })).toBe('Linear Functions')
    expect(levelLabel('hard')).toBe('Hard')
  })
})
