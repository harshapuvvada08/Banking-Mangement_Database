import { createContext, useContext, useEffect, useMemo, useState } from 'react'
import type { ReactNode } from 'react'

export type UserRole = 'patient' | 'doctor' | 'admin'

export interface AuthState {
  role: UserRole | null
  displayName: string | null
}

interface AuthContextValue {
  auth: AuthState
  login: (role: UserRole, displayName?: string) => void
  logout: () => void
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

const STORAGE_KEY = 'medical_frontend_auth'

export function AuthProvider({ children }: { children: ReactNode }) {
  const [auth, setAuth] = useState<AuthState>({ role: null, displayName: null })

  useEffect(() => {
    try {
      const raw = localStorage.getItem(STORAGE_KEY)
      if (raw) {
        const parsed = JSON.parse(raw) as AuthState
        setAuth(parsed)
      }
    } catch (_) {
      // ignore read error
    }
  }, [])

  useEffect(() => {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(auth))
    } catch (_) {
      // ignore write error
    }
  }, [auth])

  const value = useMemo<AuthContextValue>(() => ({
    auth,
    login: (role, displayName) => setAuth({ role, displayName: displayName ?? null }),
    logout: () => setAuth({ role: null, displayName: null }),
  }), [auth])

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}

export function useAuth(): AuthContextValue {
  const ctx = useContext(AuthContext)
  if (!ctx) throw new Error('useAuth must be used within AuthProvider')
  return ctx
}
