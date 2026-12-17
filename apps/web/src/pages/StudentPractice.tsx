import { useCallback, useEffect, useState } from 'react'
import { Link, Navigate, useNavigate, useParams } from 'react-router-dom'
import { Explanation } from '../components/Explanation'
import { Icon } from '../components/Icon'
import { IconBack } from '../components/icons'
import { MathText } from '../components/MathText'
import { MathToolButtons, MathToolsPanel, type MathTool } from '../components/MathTools'
import { Notice, Passage } from '../components/ui'
import {
  firstOpen,
  levelLabel,
  practiceScore,
  topicTitle,
  type PracticeItem,
  type PracticeSet,
} from '../lib/practice'
import { storeStudentKey, storedStudentKey } from '../lib/studentAccount'
import { answerPractice, loadPractice, startPractice } from '../lib/studentApi'
import type { OptionLabel } from '../lib/types'

/**
 * Practise on your own (0112): one question at a time, the exam's own screen,
 * marked the moment it is checked — right or not, the answer and why — then
 * the next. At the end, the score and another go.
 */
export function StudentPractice() {
  const { id = '' } = useParams()
  const navigate = useNavigate()
  const [key] = useState(() => storedStudentKey())
  const [set, setSet] = useState<PracticeSet | null>(null)
  // The question on screen; the length of the set means the score.
  const [at, setAt] = useState(0)
  const [error, setError] = useState<string | null>(null)
  const [signedOut, setSignedOut] = useState(false)
  const [tool, setTool] = useState<MathTool | null>(null)
  const [again, setAgain] = useState(false)

  const fail = useCallback((err: unknown, fallback: string) => {
    const message = err instanceof Error ? err.message : fallback
    if (/signed out/i.test(message)) {
      storeStudentKey(null)
      setSignedOut(true)
    } else {
      setError(message)
    }
  }, [])

  useEffect(() => {
    if (!key || !id) return
    let active = true
    setSet(null)
    setError(null)
    loadPractice(key, id)
      .then((s) => {
        if (!active) return
        const next = firstOpen(s)
        setSet(s)
        setAt(next === -1 ? s.items.length : next)
      })
      .catch((err: unknown) => active && fail(err, 'Could not load this practice.'))
    return () => {
      active = false
    }
  }, [key, id, fail])

  if (!key || signedOut) return <Navigate to="/login?as=student" replace />

  const math = set?.subject === 'mathematics'
  const item = set && at < set.items.length ? set.items[at] : null

  async function answer(a: { option: OptionLabel | null; entered: string | null }) {
    if (!key || !set || !item) return
    const marked = await answerPractice(key, set.id, item.position, a)
    setSet((s) => (s ? { ...s, items: s.items.map((i) => (i.position === marked.position ? marked : i)) } : s))
  }

  function next() {
    if (!set) return
    const after = set.items.findIndex((i, n) => n > at && !i.answered)
    setAt(after === -1 ? set.items.length : after)
    window.scrollTo({ top: 0 })
  }

  async function practiseAgain() {
    if (!key || !set) return
    setAgain(true)
    try {
      const fresh = await startPractice(key, set)
      navigate(`/student/practice/${fresh}`)
    } catch (err) {
      fail(err, 'Could not start another set.')
    } finally {
      setAgain(false)
    }
  }

  return (
    <div className="exam practice">
      <header className="exam-head">
        <div className="exam-title">
          <Link className="exam-back" to="/student" aria-label="Back to My tests">
            <IconBack />
          </Link>
          <span>{set ? `${topicTitle(set)} · ${levelLabel(set.level)}` : 'Practice'}</span>
        </div>
        {set && item && (
          <div className="exam-progress-plain">
            {at + 1} of {set.items.length}
          </div>
        )}
        <div className="exam-actions">{math && item && <MathToolButtons tool={tool} onTool={setTool} />}</div>
      </header>

      {error && (
        <div className="exam-notice">
          <Notice kind="error">{error}</Notice>
        </div>
      )}

      <div className="exam-main">
        <div className="exam-content">
          {!set ? (
            !error && (
              <div className="exam-wait">
                <div className="ring" aria-hidden="true" />
              </div>
            )
          ) : item ? (
            <Question
              key={item.position}
              item={item}
              number={at + 1}
              last={set.items.every((i, n) => n === at || i.answered)}
              math={math}
              onAnswer={answer}
              onNext={next}
            />
          ) : (
            <Done set={set} busy={again} onAgain={() => void practiseAgain()} />
          )}
        </div>
        {math && item && (
          <MathToolsPanel tool={tool} onTool={setTool} className="exam-tools" noteTitle={`Question ${at + 1}`} />
        )}
      </div>
    </div>
  )
}

/* ------------------------------------------------------------ question --- */

function Question({
  item,
  number,
  last,
  math,
  onAnswer,
  onNext,
}: {
  item: PracticeItem
  number: number
  last: boolean
  math: boolean
  onAnswer: (a: { option: OptionLabel | null; entered: string | null }) => Promise<void>
  onNext: () => void
}) {
  const q = item.question
  const entry = q.answer_kind === 'entry'
  const [selected, setSelected] = useState<OptionLabel | null>(item.chosen)
  const [typed, setTyped] = useState(item.entered ?? '')
  const [busy, setBusy] = useState(false)
  const [err, setErr] = useState<string | null>(null)
  const done = item.answered
  const ready = entry ? typed.trim() !== '' : selected !== null

  async function check() {
    if (!ready || busy) return
    setBusy(true)
    setErr(null)
    try {
      await onAnswer(entry ? { option: null, entered: typed.trim() } : { option: selected, entered: null })
    } catch (e) {
      setErr(e instanceof Error ? e.message : 'Could not check that. Try again.')
    } finally {
      setBusy(false)
    }
  }

  return (
    <div className="exam-body">
      <section className="exam-stimulus">
        {q.passage ? (
          <Passage body={q.passage} underline={q.passage_underline} className="stim" math={math} />
        ) : q.image_url ? null : (
          <p className="stim-empty">This question stands on its own — read it on the right.</p>
        )}
        {q.image_url && <img className="stim-figure" src={q.image_url} alt="Figure for this question" />}
      </section>

      <section className="exam-question">
        <div className="exam-qhead">
          <span className="qn">{String(number).padStart(2, '0')}</span>
          <span className="spring" />
        </div>

        {err && <Notice kind="error">{err}</Notice>}

        <h2 className="exam-stem">
          <MathText text={q.stem} math={math} />
        </h2>

        {entry ? (
          <div className="exam-entry">
            <label className="exam-entry-label" htmlFor={`entry-${item.position}`}>
              Your answer
            </label>
            <input
              id={`entry-${item.position}`}
              className="exam-entry-box"
              type="text"
              autoComplete="off"
              spellCheck={false}
              value={typed}
              disabled={busy || done}
              onChange={(e) => setTyped(e.target.value)}
              onKeyDown={(e) => e.key === 'Enter' && void check()}
              placeholder="e.g. 403 or 3/17"
            />
          </div>
        ) : (
          <div className="exam-choices">
            {q.options.map((o) => {
              const mark = done
                ? o.label === item.correct_option
                  ? 'right'
                  : o.label === item.chosen
                    ? 'wrong'
                    : ''
                : selected === o.label
                  ? 'selected'
                  : ''
              return (
                <div key={o.label} className={`ch ${mark}`}>
                  <button
                    type="button"
                    className="ch-main"
                    disabled={busy || done}
                    aria-pressed={selected === o.label}
                    onClick={() => setSelected(o.label)}
                  >
                    <span className="lab">{o.label}</span>
                    <span className="body">
                      {o.image_url ? (
                        <img className="ch-figure" src={o.image_url} alt={`Option ${o.label}`} />
                      ) : (
                        <MathText text={o.body} math={math} />
                      )}
                    </span>
                  </button>
                </div>
              )
            })}
          </div>
        )}

        <div className="exam-after">
          {done ? (
            <>
              <div className={`verdict ${item.is_correct ? 'ok' : 'bad'}`} role="status">
                <span className="practice-mark">
                  <Icon name={item.is_correct ? 'tick' : 'x'} size={16} />
                </span>
                <span>
                  <span className="t">{item.is_correct ? 'Right' : 'Not quite'}</span>
                  {!item.is_correct && <span className="s">{answerLine(item)}</span>}
                </span>
              </div>
              <Explanation text={item.explanation} math={math} title="Why" />
              <button type="button" className="btn btn-primary btn-lg btn-block practice-next" onClick={onNext}>
                {last ? 'See your score' : 'Next question'}
              </button>
            </>
          ) : (
            <button
              type="button"
              className="btn btn-primary btn-lg btn-block"
              disabled={!ready || busy}
              onClick={() => void check()}
            >
              {busy ? 'Checking…' : ready ? 'Check' : entry ? 'Write an answer' : 'Pick an answer'}
            </button>
          )}
        </div>
      </section>
    </div>
  )
}

/** "The answer is C", or "The answer is 3/17 or .1764". */
function answerLine(item: PracticeItem): string {
  if (item.correct_option) return `The answer is ${item.correct_option}.`
  if (item.accepted) return `The answer is ${item.accepted.split(', ').join(' or ')}.`
  return ''
}

/* ---------------------------------------------------------------- done --- */

function Done({ set, busy, onAgain }: { set: PracticeSet; busy: boolean; onAgain: () => void }) {
  const { right, of } = practiceScore(set)
  return (
    <div className="exam-done practice-done">
      <div className="exam-done-head">
        <h2>Practice done</h2>
        <p>
          {topicTitle(set)} · {levelLabel(set.level)}
        </p>
      </div>
      <section className="score-card" aria-label="Your score">
        <div className="score-main">
          <div className="score-label">Your score</div>
          <div className="score-big">
            {right} of {of}
          </div>
        </div>
        <ol className="practice-dots" aria-label="Each question">
          {set.items.map((i) => (
            <li
              key={i.position}
              className={i.is_correct ? 'is-right' : 'is-wrong'}
              title={`Question ${i.position}: ${i.is_correct ? 'right' : 'wrong'}`}
            >
              {i.position}
            </li>
          ))}
        </ol>
      </section>
      <div className="practice-done-actions">
        <button type="button" className="btn btn-primary btn-lg" disabled={busy} onClick={onAgain}>
          {busy ? 'Starting…' : 'Practise again'}
        </button>
        <Link className="btn btn-ghost btn-lg" to="/student">
          Back to My tests
        </Link>
      </div>
    </div>
  )
}
