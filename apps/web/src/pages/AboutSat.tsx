import { Link } from 'react-router-dom'
import { SatGuide } from '../components/SatGuide'
import { useAuth } from '../context/AuthContext'

/**
 * What the SAT is, before the first diagnostic.
 *
 * A student new to the SAT dropped straight into a test does not know what it
 * is a test of. This is what the mentor shows first — the day, how the
 * adaptive modules work, what each half asks — and then: let's see your level.
 * The student has the same page in their own account (`StudentAboutSat`).
 */
export function AboutSat() {
  const { isTeacher } = useAuth()

  return (
    <div className="page sat-guide">
      <div className="page-head">
        <div>
          <h1>What is the SAT?</h1>
          <p className="sub">
            The test many colleges use to compare applicants. Digital, adaptive, and in two halves:
            English, then Math.
          </p>
        </div>
      </div>

      <SatGuide
        next={{
          title: 'Now, let’s see where you are',
          text: 'A diagnostic with your mentor: real SAT questions, live. It shows what you already know and which skills to work on first.',
          action: isTeacher && (
            <Link className="btn btn-primary btn-lg" to="/sessions/new">
              Book the diagnostic
            </Link>
          ),
        }}
      />
    </div>
  )
}
