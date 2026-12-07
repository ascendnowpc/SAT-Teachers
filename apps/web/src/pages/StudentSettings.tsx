import { useEffect, useState, type FormEvent } from 'react'
import { Navigate } from 'react-router-dom'
import { StudentShell } from '../components/StudentShell'
import { PinInput } from '../components/PinInput'
import { Notice } from '../components/ui'
import { storeStudentKey, storedStudentKey } from '../lib/studentAccount'
import { changeStudentPin, loadStudentReports, setStudentName } from '../lib/studentApi'
import { formatUtc } from '../lib/time'

/**
 * The student's settings (0100): who they are, and a new PIN when they want
 * one. The current PIN is asked for, so a device left signed in is not enough
 * to change it; a changed PIN signs every other device out.
 */
export function StudentSettings() {
  const [key] = useState(() => storedStudentKey())
  const [me, setMe] = useState<{ full_name: string; display_id: string; pc: string | null } | null>(null)
  const [signedOut, setSignedOut] = useState(false)

  useEffect(() => {
    if (!key) return
    loadStudentReports(key)
      .then((l) => setMe(l.student))
      .catch((err: unknown) => {
        if (err instanceof Error && /signed out/i.test(err.message)) {
          storeStudentKey(null)
          setSignedOut(true)
        }
      })
  }, [key])

  if (!key || signedOut) return <Navigate to="/login?as=student" replace />

  return (
    <StudentShell student={me}>
      <main className="student-main dashboard settings-main">
        <h1 className="dash-hello">Settings</h1>

        <div className="settings-grid">
          <section className="dash-panel">
            <div className="dash-panel-head">
              <h2>Your details</h2>
            </div>
            <dl className="settings-facts">
              <dt>Name</dt>
              <dd>
                {me ? (
                  <NameEdit
                    name={me.full_name}
                    onSave={async (n) => {
                      const saved = await setStudentName(key, n)
                      setMe({ ...me, full_name: saved })
                    }}
                  />
                ) : (
                  '…'
                )}
              </dd>
              <dt>Student ID</dt>
              <dd className="num">{me?.display_id ?? '…'}</dd>
              <dt>PC</dt>
              <dd>{me ? (me.pc ?? 'Not assigned yet') : '…'}</dd>
            </dl>
            <p className="settings-note">Your Student ID stays the same. To change your PC, ask your teacher.</p>
          </section>

          <ChangePin pinKey={key} />
        </div>
      </main>
    </StudentShell>
  )
}

function ChangePin({ pinKey }: { pinKey: string }) {
  const [current, setCurrent] = useState('')
  const [next, setNext] = useState('')
  const [again, setAgain] = useState('')
  const [show, setShow] = useState(false)
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [done, setDone] = useState(false)

  const four = (v: string) => /^[0-9]{4}$/.test(v)
  const mismatch = again !== '' && next !== again
  const ready = !busy && four(current) && four(next) && next === again

  async function submit(e: FormEvent) {
    e.preventDefault()
    if (!ready) return
    setBusy(true)
    setError(null)
    setDone(false)
    try {
      const r = await changeStudentPin(pinKey, current, next)
      if (r.ok) {
        setDone(true)
        setCurrent('')
        setNext('')
        setAgain('')
      } else if (r.reason === 'wrong') setError('That isn’t your current PIN.')
      else if (r.reason === 'locked') setError(`Too many tries. Try again after ${formatUtc(r.until)}.`)
      else if (r.reason === 'same') setError('Choose a PIN different from your current one.')
      else setError('A PIN is four digits.')
    } catch (err) {
      setError(err instanceof Error ? err.message : String(err))
    }
    setBusy(false)
  }

  return (
    <section className="dash-panel">
      <div className="dash-panel-head">
        <h2>Change PIN</h2>
        <button type="button" className="link-btn" onClick={() => setShow((s) => !s)}>
          {show ? 'Hide' : 'Show'}
        </button>
      </div>
      <form className="settings-form" onSubmit={submit} noValidate>
        {done && <Notice kind="ok">PIN changed. Other devices have been signed out.</Notice>}
        {error && <Notice kind="error">{error}</Notice>}
        <PinField label="Current PIN">
          <PinInput label="Current PIN" value={current} onChange={setCurrent} masked={!show} />
        </PinField>
        <PinField label="New PIN">
          <PinInput label="New PIN" value={next} onChange={setNext} masked={!show} autoComplete="new-password" />
        </PinField>
        <PinField label="New PIN again" hint={mismatch ? 'The two don’t match.' : undefined}>
          <PinInput
            label="New PIN again"
            value={again}
            onChange={setAgain}
            masked={!show}
            autoComplete="new-password"
            invalid={mismatch}
          />
        </PinField>
        <button type="submit" className="btn btn-primary" disabled={!ready}>
          {busy ? 'Saving…' : 'Save new PIN'}
        </button>
      </form>
    </section>
  )
}

function PinField({ label, hint, children }: { label: string; hint?: string; children: React.ReactNode }) {
  return (
    <div className="field">
      <span className="label">{label}</span>
      {children}
      {hint && <span className="hint">{hint}</span>}
    </div>
  )
}

/** Their name, and an Edit that turns it into a box (0110). */
function NameEdit({ name, onSave }: { name: string; onSave: (name: string) => Promise<void> }) {
  const [editing, setEditing] = useState(false)
  const [value, setValue] = useState(name)
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)

  if (!editing) {
    return (
      <span className="name-edit">
        {name}{' '}
        <button
          type="button"
          className="link-btn"
          onClick={() => {
            setValue(name)
            setEditing(true)
          }}
        >
          Edit
        </button>
      </span>
    )
  }

  async function save(e: FormEvent) {
    e.preventDefault()
    setBusy(true)
    setError(null)
    try {
      await onSave(value)
      setEditing(false)
    } catch (err) {
      setError(err instanceof Error ? err.message : String(err))
    }
    setBusy(false)
  }

  return (
    <form className="name-edit-form" onSubmit={save}>
      <input className="input" maxLength={80} autoComplete="name" aria-label="Your name" value={value} onChange={(e) => setValue(e.target.value)} />
      <button type="submit" className="btn btn-primary btn-sm" disabled={busy}>
        {busy ? 'Saving…' : 'Save'}
      </button>
      <button type="button" className="btn btn-ghost btn-sm" disabled={busy} onClick={() => setEditing(false)}>
        Cancel
      </button>
      {error && <Notice kind="error">{error}</Notice>}
    </form>
  )
}
