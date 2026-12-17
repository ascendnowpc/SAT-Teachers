import { useMemo, useState, type CSSProperties } from 'react'
import {
  LEVELS,
  countAt,
  levelLabel,
  practiceDomains,
  topicTitle,
  type Level,
  type PracticeMenu,
} from '../lib/practice'
import { SUBJECT_ORDER, SUBJECT_VIEW } from '../lib/subjectProgress'
import type { Subject } from '../lib/types'
import { Icon } from './Icon'
import { SUBJECT_ICON } from './StudentDashboard'

export type PracticePick = { subject: Subject; section: string; skill: string | null; level: Level }

/**
 * Practise on your own (0112), under the teacher's target tests: a set left
 * half done to carry on with, and a topic and a level to start a new one.
 */
export function PractiseOwn({
  menu,
  onStart,
  onContinue,
}: {
  menu: PracticeMenu
  onStart: (pick: PracticePick) => Promise<void>
  onContinue: (id: string) => void
}) {
  const [picking, setPicking] = useState(false)
  const [subject, setSubject] = useState<Subject>('english')
  const [topic, setTopic] = useState('')
  const [level, setLevel] = useState<Level>('medium')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const domains = useMemo(() => practiceDomains(menu.topics, subject), [menu.topics, subject])
  // "section|skill"; the skill is empty for the whole domain.
  const value = topic || (domains[0] ? `${domains[0].section}|` : '')
  const [section, skillPart] = value.split('|')
  const skill = skillPart || null
  const countOf = (l: Level) => (section ? countAt(domains, section, skill, l) : 0)
  // The level asked, unless this topic has nothing at it: then the nearest that has.
  const lvl = countOf(level) > 0 ? level : (LEVELS.find((l) => countOf(l.value) > 0)?.value ?? level)
  const available = countOf(lvl)
  const open = menu.open

  async function start() {
    if (!section || available === 0) return
    setBusy(true)
    setError(null)
    try {
      await onStart({ subject, section, skill, level: lvl })
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not start. Try again.')
      setBusy(false)
    }
  }

  if (picking) {
    return (
      <div className="own-pick" role="group" aria-label="Practise on your own">
        <div className="own-pick-head">
          <strong>Practise on your own</strong>
          <button type="button" className="own-x" aria-label="Close" onClick={() => setPicking(false)}>
            <Icon name="x" size={16} />
          </button>
        </div>

        <div className="confidence own-seg" role="radiogroup" aria-label="Subject">
          {SUBJECT_ORDER.map((s) => (
            <button
              key={s}
              type="button"
              role="radio"
              aria-checked={subject === s}
              className={`conf-btn ${subject === s ? 'on' : ''}`}
              onClick={() => {
                setSubject(s)
                setTopic('')
              }}
            >
              {SUBJECT_VIEW[s].name}
            </button>
          ))}
        </div>

        <label className="own-field">
          <span>Topic</span>
          <select className="select" value={value} onChange={(e) => setTopic(e.target.value)}>
            {domains.map((d) => (
              <optgroup key={d.section} label={d.label}>
                <option value={`${d.section}|`}>All of {d.label}</option>
                {d.skills.map((s) => (
                  <option key={s.skill} value={`${d.section}|${s.skill}`}>
                    {s.label}
                  </option>
                ))}
              </optgroup>
            ))}
          </select>
        </label>

        <div className="own-field">
          <span id="own-level">Level</span>
          <div className="confidence own-seg" role="radiogroup" aria-labelledby="own-level">
            {LEVELS.map((l) => {
              const none = countOf(l.value) === 0
              return (
                <button
                  key={l.value}
                  type="button"
                  role="radio"
                  aria-checked={lvl === l.value}
                  className={`conf-btn ${lvl === l.value ? 'on' : ''}`}
                  disabled={none}
                  title={none ? 'Nothing at this level yet' : undefined}
                  onClick={() => setLevel(l.value)}
                >
                  {l.label}
                </button>
              )
            })}
          </div>
        </div>

        {error && <p className="own-error">{error}</p>}

        <button
          type="button"
          className="ui-btn ui-btn--go own-go"
          disabled={busy || available === 0}
          onClick={() => void start()}
        >
          <Icon name="play" size={13} />
          {busy ? 'Starting…' : `Start ${Math.min(10, available)} questions`}
        </button>
      </div>
    )
  }

  return (
    <ul className="test-rows own-rows">
      {open && (
        <li className="is-ready" style={{ ['--i' as string]: 0 } as CSSProperties}>
          <span className="test-icon">
            <Icon name={SUBJECT_ICON[open.subject]} size={17} />
          </span>
          <div className="test-main">
            <strong>{topicTitle(open)}</strong>
            <span>
              {levelLabel(open.level)} · {open.answered} of {open.total} done
            </span>
          </div>
          <span />
          <button type="button" className="ui-btn ui-btn--go ui-btn--sm" onClick={() => onContinue(open.id)}>
            <Icon name="play" size={13} />
            Continue
          </button>
        </li>
      )}
      <li style={{ ['--i' as string]: open ? 1 : 0 } as CSSProperties}>
        <span className="test-icon own-icon">
          <Icon name="target" size={17} />
        </span>
        <div className="test-main">
          <strong>Practise on your own</strong>
          <span>Pick a topic and a level</span>
        </div>
        <span />
        <button type="button" className="ui-btn ui-btn--ghost ui-btn--sm" onClick={() => setPicking(true)}>
          Choose
        </button>
      </li>
    </ul>
  )
}
