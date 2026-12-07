import { useCallback, useEffect, useState } from 'react'
import { dayLabel } from '../lib/bluebook'
import { supabase } from '../lib/supabase'
import { Notice } from './ui'

interface Status {
  enabled: boolean
  this_month: string
  sent: number
  failed: { pc: string; error: string }[]
  next_on: string
}

/**
 * The monthly reminder to PCs to send the parent report (0110): on the 1st,
 * each PC with students who have done a check-in is emailed the list. On by
 * default; the admin can turn it off.
 */
export function PcReminderSettings() {
  const [status, setStatus] = useState<Status | null>(null)
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const load = useCallback(async () => {
    const { data, error: err } = await supabase.rpc('pc_reminder_status')
    if (err) setError(err.message)
    else setStatus(data as Status)
  }, [])

  useEffect(() => {
    void load()
  }, [load])

  async function toggle(on: boolean) {
    setBusy(true)
    setError(null)
    const { error: err } = await supabase.rpc('set_pc_reminders', { p_enabled: on })
    if (err) setError(err.message)
    await load()
    setBusy(false)
  }

  return (
    <section className="card card-pad">
      <div className="section-title">Monthly reminder to PCs</div>
      <p className="settings-lead">
        On the 1st of each month, every PC is emailed their students who have done a check-in, with when each parent
        report was last sent and a link to it.
      </p>
      {error && <Notice kind="error">{error}</Notice>}
      {status && (
        <>
          <div className="retention-actions">
            <span className={`badge ${status.enabled ? 'badge-ok' : 'badge-neutral'}`}>{status.enabled ? 'On' : 'Off'}</span>
            <button type="button" className="btn btn-ghost btn-sm" disabled={busy} onClick={() => void toggle(!status.enabled)}>
              {status.enabled ? 'Turn off' : 'Turn on'}
            </button>
          </div>
          <p className="retention-last">
            This month: {status.sent} PC{status.sent === 1 ? '' : 's'} reminded
            {status.failed.length > 0 && ` · not sent to ${status.failed.map((f) => f.pc).join(', ')} (${status.failed[0].error})`}
            {status.enabled && ` · next on ${dayLabel(status.next_on)}`}
          </p>
        </>
      )}
    </section>
  )
}
