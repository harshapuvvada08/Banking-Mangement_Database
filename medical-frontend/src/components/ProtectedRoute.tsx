import { Navigate, Outlet } from 'react-router-dom'
import { useAuth } from '../context/AuthContext'
import type { UserRole } from '../context/AuthContext'

export default function ProtectedRoute({ role }: { role?: UserRole }) {
  const { auth } = useAuth()

  if (!auth.role) {
    return <Navigate to="/login" replace />
  }
  if (role && auth.role !== role) {
    return <Navigate to="/" replace />
  }
  return <Outlet />
}
