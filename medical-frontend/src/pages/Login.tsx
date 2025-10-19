import { useState } from 'react'
import type { FormEvent } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../context/AuthContext'
import type { UserRole } from '../context/AuthContext'

export default function Login() {
  const { login } = useAuth()
  const navigate = useNavigate()
  const [role, setRole] = useState<UserRole>('patient')
  const [name, setName] = useState('')

  function onSubmit(e: FormEvent) {
    e.preventDefault()
    login(role, name || undefined)
    if (role === 'admin') navigate('/admin')
    else if (role === 'doctor') navigate('/doctor')
    else navigate('/patient')
  }

  return (
    <div className="max-w-md mx-auto p-6 bg-white rounded-xl shadow">
      <h2 className="text-xl font-semibold mb-4">Login</h2>
      <form onSubmit={onSubmit} className="space-y-4">
        <div>
          <label className="block text-sm mb-1">Role</label>
          <select value={role} onChange={(e) => setRole(e.target.value as UserRole)} className="w-full border rounded px-3 py-2">
            <option value="patient">Patient</option>
            <option value="doctor">Doctor</option>
            <option value="admin">Admin</option>
          </select>
        </div>
        <div>
          <label className="block text-sm mb-1">Display name (optional)</label>
          <input value={name} onChange={(e) => setName(e.target.value)} placeholder="e.g. John Doe" className="w-full border rounded px-3 py-2" />
        </div>
        <button type="submit" className="w-full py-2 rounded bg-brand-600 text-white">Continue</button>
      </form>
    </div>
  )
}
