import { Link, NavLink, useNavigate } from 'react-router-dom'
import { useAuth } from '../context/AuthContext'

export default function Navbar() {
  const { auth, logout } = useAuth()
  const navigate = useNavigate()

  function handleLogout() {
    logout()
    navigate('/')
  }

  return (
    <header className="border-b bg-white sticky top-0 z-20">
      <div className="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
        <Link to="/" className="flex items-center gap-2">
          <span className="inline-flex h-8 w-8 items-center justify-center rounded bg-brand-600 text-white font-bold">M</span>
          <span className="font-semibold text-lg">MediCare</span>
        </Link>
        <nav className="hidden md:flex items-center gap-6 text-sm">
          <NavLink to="/" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Home</NavLink>
          {auth.role === 'patient' && (
            <>
              <NavLink to="/appointments/book" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Book Appointment</NavLink>
              <NavLink to="/lab-tests" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Lab Tests</NavLink>
              <NavLink to="/patient" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Patient Dashboard</NavLink>
            </>
          )}
          {auth.role === 'doctor' && (
            <NavLink to="/doctor" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Doctor Dashboard</NavLink>
          )}
          {auth.role === 'admin' && (
            <NavLink to="/admin" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Admin Dashboard</NavLink>
          )}
          {(auth.role === 'patient' || auth.role === 'doctor') && (
            <NavLink to="/video-call" className={({ isActive }) => isActive ? 'text-brand-700 font-medium' : 'text-gray-700 hover:text-brand-700'}>Video Call</NavLink>
          )}
        </nav>
        <div className="flex items-center gap-3">
          {auth.role ? (
            <>
              <span className="hidden sm:inline text-sm text-gray-600">{auth.displayName ?? auth.role}</span>
              <button onClick={handleLogout} className="px-3 py-1.5 rounded bg-gray-900 text-white text-sm">Logout</button>
            </>
          ) : (
            <Link to="/login" className="px-3 py-1.5 rounded bg-brand-600 text-white text-sm">Login</Link>
          )}
        </div>
      </div>
    </header>
  )
}
