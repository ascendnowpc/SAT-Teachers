import { useEffect, useState } from 'react'
import { Link, Navigate } from 'react-router-dom'
import { SatGuide } from '../components/SatGuide'
import { StudentShell } from '../components/StudentShell'
import { storeStudentKey, storedStudentKey } from '../lib/studentAccount'
import { loadStudentReports } from '../lib/studentApi'

/**
 * About the SAT, in the student's own account: the page the staff have, so a
 * student — or a parent signed in with their ID and PIN — can read again what
 * the mentor walked them through, at home and before the diagnostic. Nothing
 * on it is theirs but the name in the bar; the page itself is the same for
 * everyone.
 */
export function StudentAboutSat() {
  const [key] = useState(() => storedStudentKey())
  const [me, setMe] = useState<{ full_name: string; display_id: string } | null>(null)
  const [signedOut, setSignedOut] = useState(false)

  useEffect(() => {
    if (!key) return
    let active = true
    // Only for the chip in the bar. The guide is drawn whatever this says,
    // unless the key no longer works.
    loadStudentReports(key)
      .then((l) => active && setMe(l.student))
      .catch((err: unknown) => {
        if (active && err instanceof Error && /signed out/i.test(err.message)) {
          storeStudentKey(null)
          setSignedOut(true)
        }
      })
    return () => {
      active = false
    }
  }, [key])

  if (!key || signedOut) return <Navigate to="/login?as=student" replace />

  return (
    <StudentShell student={me}>
      <main className="student-main dashboard sat-guide">
        <header className="dash-greet sg-greet">
          <div>
            <h1 className="dash-hello">What is the SAT?</h1>
            <p>
              The test many colleges use to compare applicants. Digital, adaptive, and in two halves:
              English, then Math.
            </p>
          </div>
        </header>

        <SatGuide
          next={{
            title: 'Now, let’s see where you are',
            text: 'Your diagnostic is real SAT questions, live with your mentor. It shows what you already know and which skills to work on first. Your sessions and their reports are on My tests.',
            action: (
              <Link className="btn btn-primary btn-lg" to="/student">
                Go to My tests
              </Link>
            ),
          }}
        />
      </main>
    </StudentShell>
  )
}
