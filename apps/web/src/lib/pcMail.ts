/**
 * What a PC is sent, word for word.
 *
 * Two mails: the link an admin's "Add a PC" sends, to choose a password (and
 * the same link again, for a new one), and a generated report. Written here
 * rather than inside the functions that send them so that the suite reads the
 * same words a PC does — and so that a teacher's name with a "<" in it is escaped once, in
 * one place, in both.
 */

export interface Email {
  subject: string
  html: string
  text: string
}

export function escapeHtml(text: string): string {
  return text
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;')
}

/** The address the app is served from, with no trailing slash. */
export function appBase(url: string | undefined | null): string {
  return (url?.trim() || 'https://sat-teachers.vercel.app').replace(/\/+$/, '')
}

// ------------------------------------------------------------------ layout --

const INK = '#1E2752'
const MUTED = '#5F73B3'
const FAINT = '#8796C6'
const LIME = '#CEE177'

function button(href: string, label: string): string {
  return (
    `<a href="${escapeHtml(href)}" style="display:inline-block;background:${LIME};color:${INK};` +
    `padding:11px 20px;border-radius:999px;text-decoration:none;font-weight:600">${escapeHtml(label)}</a>`
  )
}

function frame(inner: string): string {
  return (
    `<div style="font-family:system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;color:${INK};` +
    `line-height:1.55;font-size:15px;max-width:560px">${inner}</div>`
  )
}

// -------------------------------------------------------------- invitation --

/**
 * The link to choose a password: a new PC's first, or a new one for a PC who
 * has one already. No password is ever in a mail — the PC chooses it on the
 * page the link opens, where their address is already filled in.
 */
export function inviteEmail(input: {
  name: string
  link: string
  /** The PC has chosen a password before: this one replaces it. */
  joined?: boolean
  /** How long the link works. */
  days: number
}): Email {
  const first = input.name.trim().split(/\s+/)[0] || 'there'
  const subject = input.joined ? 'Choose a new password for Ascend Now' : 'Your Ascend Now PC account'

  const opening = input.joined
    ? 'An admin has sent you a link to choose a new password for your PC account on Ascend Now. Your current password keeps working until you do.'
    : 'An admin has made you a PC account on Ascend Now. Once you are in you will see the sessions and reports of the students assigned to you, and every report is emailed to you, as a PDF, the moment it is generated.'
  const ask = input.joined
    ? 'Choose the new one here:'
    : 'All that is left is a password. Your email address is already filled in — choose one and you are in:'
  const label = input.joined ? 'Choose a new password' : 'Set up my account'
  const expiry = `The link works once, for ${input.days} days. If it has run out, ask an admin to send another.`

  const html = frame(`
    <p style="margin:0 0 14px">Hello ${escapeHtml(first)},</p>
    <p style="margin:0 0 14px">${escapeHtml(opening)}</p>
    <p style="margin:0 0 18px">${escapeHtml(ask)}</p>
    <p style="margin:0 0 20px">${button(input.link, label)}</p>
    <p style="margin:0 0 6px;color:${MUTED};font-size:13px">${escapeHtml(expiry)}</p>
    <p style="margin:0 0 6px;color:${MUTED};font-size:13px">Or paste this into your browser: <span style="word-break:break-all">${escapeHtml(input.link)}</span></p>
    <p style="margin:0;color:${FAINT};font-size:13px">If you were not expecting this, you can ignore it.</p>
  `)

  const text = [
    `Hello ${first},`,
    '',
    opening,
    '',
    ask,
    input.link,
    '',
    expiry,
    '',
    'If you were not expecting this, you can ignore it.',
  ].join('\n')

  return { subject, html, text }
}

// ----------------------------------------------------------------- report --

export interface ReportEmailInput {
  pcName: string
  studentName: string
  teacherName: string
  subjectLabel: string
  /** "28 Sep 2026, 14:30 UTC" — the session's time, as every screen writes it. */
  when: string
  sessionId: string
  appUrl: string
  /** One line of the numbers: "13 of 18 correct (72%) · 21m 30s on questions". */
  headline: string | null
  /** An earlier generation of this report was already emailed to this PC. */
  updated: boolean
  /** The PDF is attached. False when it could not be made, and the mail says so. */
  attached: boolean
  /**
   * A targeted test's report (0062): sent by hand, never generated, so it is
   * "ready" rather than "generated", and a second one is simply another copy.
   */
  targeted?: boolean
}

/**
 * A generated report, to the student's PC: the PDF, and the way to the
 * session. Sent every time the report is generated — a second one says it
 * replaces the first, so nobody forwards the older PDF believing it current.
 */
export function reportEmail(input: ReportEmailInput): Email {
  const base = appBase(input.appUrl)
  const sessionUrl = `${base}/sessions/${input.sessionId}`
  const reportUrl = `${base}/sessions/${input.sessionId}/report`
  const first = input.pcName.trim().split(/\s+/)[0] || 'there'

  const day = input.when.replace(/, \d\d:\d\d UTC$/, '')
  const subject = input.targeted
    ? `Targeted test: ${input.studentName} — ${input.subjectLabel}, ${day}`
    : `${input.updated ? 'Updated report' : 'Report'}: ${input.studentName} — ${input.subjectLabel}, ${day}`

  // Who pressed Generate is not said: it may have been the teacher or an admin,
  // and the PC's question is whose lesson it was.
  const session = `${input.studentName}'s ${input.subjectLabel} session with ${input.teacherName} on ${input.when}`
  const lead = input.targeted
    ? `The report on ${input.studentName}'s ${input.subjectLabel} targeted test, set by ${input.teacherName}, on ${input.when}.`
    : input.updated
      ? `The report on ${session} has been generated again. It replaces the one sent before.`
      : `The report on ${session} has been generated.`

  const attachedLine = input.attached
    ? 'The report is attached as a PDF.'
    : 'The PDF could not be made this time, so it is not attached — the report is in full on the page below.'

  const html = frame(`
    <p style="margin:0 0 14px">Hello ${escapeHtml(first)},</p>
    <p style="margin:0 0 12px">${escapeHtml(lead)}</p>
    ${input.headline ? `<p style="margin:0 0 12px;font-weight:600">${escapeHtml(input.headline)}</p>` : ''}
    <p style="margin:0 0 20px">${escapeHtml(attachedLine)}</p>
    <p style="margin:0 0 12px">${button(sessionUrl, 'Open the session')}</p>
    <p style="margin:0 0 20px">Or read the report online: <a href="${escapeHtml(reportUrl)}" style="color:${MUTED}">${escapeHtml(reportUrl)}</a></p>
    <p style="margin:0;color:${FAINT};font-size:13px">You are receiving this as ${escapeHtml(input.studentName)}'s PC.</p>
  `)

  const text = [
    `Hello ${first},`,
    '',
    lead,
    ...(input.headline ? ['', input.headline] : []),
    '',
    attachedLine,
    '',
    `Open the session: ${sessionUrl}`,
    `Read the report:  ${reportUrl}`,
    '',
    `You are receiving this as ${input.studentName}'s PC.`,
  ].join('\n')

  return { subject, html, text }
}

// ---------------------------------------------- the parent's progress report --

export interface ParentReportEmailInput {
  studentName: string
  pcName: string
  parentName: string | null
  /** The PC's own lines, first in the mail. */
  note: string | null
  /** Each subject's one-sentence headline, as the report prints it: "Math: Algebra improved …". */
  headlines: string[]
  /** The PDF is attached. False when it could not be made, and the mail says so. */
  attached: boolean
}

/**
 * The Section Progress Report, to a parent, from the student's PC (0103): the
 * PC's note, each subject's headline, and the PDF. No link into the platform:
 * a parent has no login, and the report is the PDF.
 */
export function parentReportEmail(input: ParentReportEmailInput): Email {
  const first = input.parentName?.trim().split(/\s+/)[0] || null
  const pcFirst = input.pcName.trim().split(/\s+/)[0] || input.pcName
  const subject = `${input.studentName}: SAT progress by section`
  const greeting = first ? `Hello ${first},` : 'Hello,'
  const lead = `Here is ${input.studentName}'s SAT progress, domain by domain, from their check-ins with us.`
  const attachedLine = input.attached
    ? 'The full report is attached as a PDF: one page for each subject.'
    : 'The PDF could not be attached this time; please ask me and I will send it again.'
  const noteLines = input.note?.trim() ? input.note.trim().split(/\r?\n/) : []

  const html = frame(`
    <p style="margin:0 0 14px">${escapeHtml(greeting)}</p>
    ${noteLines.length > 0 ? `<p style="margin:0 0 14px">${noteLines.map(escapeHtml).join('<br>')}</p>` : ''}
    <p style="margin:0 0 12px">${escapeHtml(lead)}</p>
    ${input.headlines.map((h) => `<p style="margin:0 0 10px;font-weight:600">${escapeHtml(h)}</p>`).join('')}
    <p style="margin:12px 0 20px">${escapeHtml(attachedLine)}</p>
    <p style="margin:0 0 4px">${escapeHtml(pcFirst)}</p>
    <p style="margin:0;color:${FAINT};font-size:13px">${escapeHtml(input.pcName)} · Performance coach, Ascend Now. Level scores measure our check-ins only; they are not a predicted SAT score.</p>
  `)

  const text = [
    greeting,
    '',
    ...(noteLines.length > 0 ? [...noteLines, ''] : []),
    lead,
    '',
    ...input.headlines,
    '',
    attachedLine,
    '',
    pcFirst,
    `${input.pcName} · Performance coach, Ascend Now`,
    'Level scores measure our check-ins only; they are not a predicted SAT score.',
  ].join('\n')

  return { subject, html, text }
}

// ------------------------------------------------------- an inactive student --

export interface RetentionNoticeInput {
  studentName: string
  displayId: string | null
  /** The PC (or admin) told. */
  toName: string | null
  /** YYYY-MM-DD: their last check-in or session. */
  lastActive: string
  /** YYYY-MM-DD: when they go if nobody answers. */
  deleteOn: string
  days: number
  /** The page that answers it: My students, signed in. */
  base: string
  studentId: string
}

/** "4 Dec 2026", in English, whatever the server's locale. */
function longDay(day: string): string {
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']
  const [y, m, d] = day.slice(0, 10).split('-').map(Number)
  return `${d} ${months[m - 1]} ${y}`
}

/**
 * The 60-day notice (0107): a student has had no check-in or session, and is
 * deleted on a day unless the PC keeps them. Both buttons open My students,
 * signed in — the mail itself decides nothing.
 */
export function retentionNoticeEmail(input: RetentionNoticeInput): Email {
  const first = input.toName?.trim().split(/\s+/)[0] || 'there'
  const who = `${input.studentName}${input.displayId ? ` (${input.displayId})` : ''}`
  const keep = `${input.base}/students?retention=keep&student=${encodeURIComponent(input.studentId)}`
  const drop = `${input.base}/students?retention=delete&student=${encodeURIComponent(input.studentId)}`
  const subject = `Keep ${input.studentName}'s account?`
  const lead =
    `${who} has had no check-in or session for ${input.days} days — the last was on ${longDay(input.lastActive)}. ` +
    `Unless you keep the account, it will be deleted on ${longDay(input.deleteOn)}. Their reports are saved as PDFs first.`

  const html = frame(`
    <p style="margin:0 0 14px">Hello ${escapeHtml(first)},</p>
    <p style="margin:0 0 18px">${escapeHtml(lead)}</p>
    <p style="margin:0 0 10px">${button(keep, `Keep ${input.studentName.split(' ')[0]}`)}
      &nbsp; <a href="${escapeHtml(drop)}" style="color:${MUTED};font-weight:600">Delete now</a></p>
    <p style="margin:18px 0 0;color:${FAINT};font-size:13px">Both open My students on Ascend Now, where you confirm. Keeping them gives another ${input.days} days.</p>
  `)
  const text =
    `Hello ${first},\n\n${lead}\n\nKeep them: ${keep}\nDelete now: ${drop}\n\n` +
    `Both open My students on Ascend Now, where you confirm. Keeping them gives another ${input.days} days.\n`
  return { subject, html, text }
}

// --------------------------------------------------- the monthly reminder --

export interface PcReminderInput {
  pcName: string | null
  /** "December 2026". */
  month: string
  students: { id: string; name: string; displayId: string | null; lastSent: string | null }[]
  /** The app's address, no trailing slash. */
  base: string
}

/**
 * The PC's monthly reminder (0110): each of their students who has done a
 * check-in, with when the Section Progress Report last went to the parent and
 * a link straight to it.
 */
export function pcReminderEmail(input: PcReminderInput): Email {
  const first = input.pcName?.trim().split(/\s+/)[0] || 'there'
  const subject = `Parent reports for ${input.month}`
  const lead = `A reminder to send this month's Section Progress Report to the parents of your students.`
  const rows = input.students.map((s) => ({
    who: `${s.name}${s.displayId ? ` (${s.displayId})` : ''}`,
    when: s.lastSent ? `last sent ${longDay(s.lastSent)}` : 'not sent yet',
    link: `${input.base}/students/${encodeURIComponent(s.id)}/section-report`,
  }))

  const html = frame(`
    <p style="margin:0 0 14px">Hello ${escapeHtml(first)},</p>
    <p style="margin:0 0 14px">${escapeHtml(lead)}</p>
    <ul style="margin:0 0 18px;padding-left:18px">${rows
      .map(
        (r) =>
          `<li style="margin:0 0 6px"><a href="${escapeHtml(r.link)}" style="color:${INK};font-weight:600">${escapeHtml(r.who)}</a>` +
          ` <span style="color:${MUTED}">— ${escapeHtml(r.when)}</span></li>`,
      )
      .join('')}</ul>
    <p style="margin:0 0 10px">${button(`${input.base}/students`, 'Open My students')}</p>
    <p style="margin:18px 0 0;color:${FAINT};font-size:13px">Each name opens that student's report, with Download PDF and Email to parent.</p>
  `)
  const text =
    `Hello ${first},\n\n${lead}\n\n` +
    rows.map((r) => `- ${r.who} — ${r.when}: ${r.link}`).join('\n') +
    `\n\nMy students: ${input.base}/students\n`
  return { subject, html, text }
}
