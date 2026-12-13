import type { ReactNode } from 'react'
import { NavLink, useNavigate } from 'react-router-dom'
import { storeStudentKey, storedStudentKey } from '../lib/studentAccount'
import { studentSignOut } from '../lib/studentApi'
import { Icon, type IconName } from './Icon'
import { Logo } from './Logo'

/**
 * The frame of every page in a student's own account (0067, 0070, 0098): the
 * bar with who is signed in, and the places a student or a parent goes — the
 * tests, what the SAT is, every report the teachers have written, the progress
 * card, and their settings.
 */
export function StudentShell({
  student,
  actions,
  children,
}: {
  student?: { full_name: string; display_id: string } | null
  /** Buttons for this page alone — Print, say — beside Sign out. */
  actions?: ReactNode
  children: ReactNode
}) {
  const navigate = useNavigate()

  async function signOut() {
    const key = storedStudentKey()
    if (key) await studentSignOut(key)
    storeStudentKey(null)
    navigate('/login?as=student', { replace: true })
  }

  return (
    <div className="student-home">
      <header className="student-bar no-print">
        <Logo />
        <nav className="student-nav" aria-label="Your account">
          {PLACES.map((p) => (
            <NavLink
              key={p.to}
              to={p.to}
              end={p.end}
              className={({ isActive }) => `student-nav-link${isActive ? ' on' : ''}`}
              // Whichever of the two names is showing, it is called by its whole one.
              aria-label={p.short ? p.label : undefined}
            >
              <Icon name={p.icon} size={17} />
              {p.short ? (
                <>
                  <span className="nav-long">{p.label}</span>
                  <span className="nav-short" aria-hidden="true">
                    {p.short}
                  </span>
                </>
              ) : (
                <span>{p.label}</span>
              )}
            </NavLink>
          ))}
        </nav>
        <div className="student-bar-who">
          {student && (
            <span className="student-chip" title={`${student.full_name} · ${student.display_id}`}>
              <span className="student-avatar" aria-hidden="true">
                {initials(student.full_name)}
              </span>
              <span className="student-chip-name">{student.full_name}</span>
              <span className="student-chip-id num">{student.display_id}</span>
            </span>
          )}
          {actions}
          {/* Named here too: where the bar is short of room, only its icon shows. */}
          <button
            type="button"
            className="btn btn-ghost btn-sm signout-btn"
            aria-label="Sign out"
            title="Sign out"
            onClick={() => void signOut()}
          >
            <Icon name="logout" size={16} />
            <span>Sign out</span>
          </button>
        </div>
      </header>
      {children}
    </div>
  )
}

const PLACES: {
  to: string
  label: string
  /** What the tab says in the phone's bottom bar, when the label is too long for it. */
  short?: string
  icon: IconName
  end: boolean
}[] = [
  { to: '/student', label: 'My tests', icon: 'home', end: true },
  // Second, as on the staff side: what the SAT is comes before the tests on it.
  { to: '/student/about-sat', label: 'About the SAT', short: 'The SAT', icon: 'book', end: true },
  { to: '/student/reports', label: 'Reports', icon: 'reports', end: false },
  { to: '/student/report', label: 'Progress', icon: 'chart', end: true },
  { to: '/student/settings', label: 'Settings', icon: 'sliders', end: true },
]

/** Up to two letters, for the chip in the bar. */
export function initials(name: string): string {
  const parts = name.trim().split(/\s+/).filter(Boolean)
  if (parts.length === 0) return '?'
  const letters = parts.length === 1 ? parts[0].slice(0, 2) : parts[0][0] + parts[parts.length - 1][0]
  return letters.toUpperCase()
}
