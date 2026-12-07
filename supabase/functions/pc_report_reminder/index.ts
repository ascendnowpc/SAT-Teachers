import { createClient } from 'npm:@supabase/supabase-js@2.45.4'

import { transportFrom } from '../../../apps/web/src/lib/mail.ts'
import { appBase, pcReminderEmail } from '../../../apps/web/src/lib/pcMail.ts'
import { CORS, json } from '../_shared/http.ts'
import { sendMail } from '../_shared/send.ts'

/**
 * The PC's monthly reminder to send the parent report (0110).
 *
 *   POST /functions/v1/pc_report_reminder   {}
 *     from queue_pc_reminders on the 1st of each month, through pg_net, with
 *     no token  →  { sent, failed, errors }
 *
 * Every active PC not yet reminded this month is sent their students who have
 * done a check-in, each with when the Section Progress Report last went to the
 * parent and a link to it. Each PC is marked, sent or failed: a sent one is
 * not sent again this month, a failed one is tried at the next call.
 *
 * ## What this does NOT trust
 *
 * The request: it carries nothing. Whom to remind is what the database says,
 * read on the service role, and nothing happens while the reminder is off. A
 * stranger who calls it can at most send this month's reminder early, once.
 */

interface Due {
  pc_id: string
  name: string | null
  email: string
  students: { id: string; full_name: string; display_id: string | null; last_sent: string | null }[] | null
}

const MONTHS = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December']

Deno.serve(async (req: Request): Promise<Response> => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: CORS })
  if (req.method !== 'POST') return json({ error: 'POST only' }, 405)

  const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, {
    auth: { persistSession: false },
  })
  const { data: policy, error: policyError } = await db.from('pc_reminder_policy').select('enabled').maybeSingle()
  if (policyError) return json({ error: policyError.message }, 500)
  if (!policy?.enabled) return json({ sent: 0, failed: 0, reason: 'off' })

  const now = new Date()
  const month = `${MONTHS[now.getUTCMonth()]} ${now.getUTCFullYear()}`
  const base = appBase(Deno.env.get('APP_URL'))
  const transport = transportFrom((key) => Deno.env.get(key))

  const { data, error } = await db.rpc('pc_reminders_due')
  if (error) return json({ error: error.message }, 500)

  let sent = 0
  let failed = 0
  const errors: string[] = []
  for (const pc of (data ?? []) as Due[]) {
    const students = (pc.students ?? []).map((s) => ({
      id: s.id,
      name: s.full_name,
      displayId: s.display_id,
      lastSent: s.last_sent,
    }))
    if (students.length === 0) continue
    const mail = pcReminderEmail({ pcName: pc.name, month, students, base })
    const result = await sendMail(transport, { to: [pc.email], ...mail })
    const problem = result.sent ? null : (result.reason ?? 'not sent')
    if (problem) {
      failed += 1
      errors.push(`${pc.name ?? pc.email}: ${problem}`)
    } else {
      sent += 1
    }
    await db.rpc('pc_reminder_mark', { p_pc: pc.pc_id, p_students: students.length, p_error: problem })
  }

  return json({ sent, failed, errors })
})
