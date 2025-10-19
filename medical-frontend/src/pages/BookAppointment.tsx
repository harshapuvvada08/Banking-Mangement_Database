import { useState } from 'react'
import type { FormEvent } from 'react'

interface AppointmentForm {
  specialty: string
  doctor: string
  date: string
  time: string
  notes: string
}

const doctorsBySpecialty: Record<string, string[]> = {
  Cardiology: ['Dr. Heart', 'Dr. Artery'],
  Dermatology: ['Dr. Skin', 'Dr. Dermis'],
  Pediatrics: ['Dr. Kids', 'Dr. Child'],
}

const times = ['10:00', '10:30', '11:00', '11:30', '12:00']

export default function BookAppointment() {
  const [form, setForm] = useState<AppointmentForm>({ specialty: '', doctor: '', date: '', time: '', notes: '' })
  const [success, setSuccess] = useState<string | null>(null)

  function onSubmit(e: FormEvent) {
    e.preventDefault()
    setSuccess(`Booked ${form.specialty} with ${form.doctor} on ${form.date} at ${form.time}`)
  }

  const specialties = Object.keys(doctorsBySpecialty)
  const doctors = form.specialty ? doctorsBySpecialty[form.specialty] : []

  return (
    <div className="max-w-2xl mx-auto">
      <h2 className="text-2xl font-semibold mb-4">Book Appointment</h2>
      <form onSubmit={onSubmit} className="space-y-4 bg-white border rounded-xl p-6">
        <div className="grid md:grid-cols-2 gap-4">
          <div>
            <label className="block text-sm mb-1">Specialty</label>
            <select value={form.specialty} onChange={(e) => setForm({ ...form, specialty: e.target.value, doctor: '' })} className="w-full border rounded px-3 py-2" required>
              <option value="" disabled>Select specialty</option>
              {specialties.map((s) => (
                <option key={s} value={s}>{s}</option>
              ))}
            </select>
          </div>
          <div>
            <label className="block text-sm mb-1">Doctor</label>
            <select value={form.doctor} onChange={(e) => setForm({ ...form, doctor: e.target.value })} className="w-full border rounded px-3 py-2" required disabled={!form.specialty}>
              <option value="" disabled>Select doctor</option>
              {doctors.map((d) => (
                <option key={d} value={d}>{d}</option>
              ))}
            </select>
          </div>
        </div>
        <div className="grid md:grid-cols-2 gap-4">
          <div>
            <label className="block text-sm mb-1">Date</label>
            <input type="date" value={form.date} onChange={(e) => setForm({ ...form, date: e.target.value })} className="w-full border rounded px-3 py-2" required />
          </div>
          <div>
            <label className="block text-sm mb-1">Time</label>
            <select value={form.time} onChange={(e) => setForm({ ...form, time: e.target.value })} className="w-full border rounded px-3 py-2" required>
              <option value="" disabled>Select time</option>
              {times.map((t) => (
                <option key={t} value={t}>{t}</option>
              ))}
            </select>
          </div>
        </div>
        <div>
          <label className="block text-sm mb-1">Notes</label>
          <textarea value={form.notes} onChange={(e) => setForm({ ...form, notes: e.target.value })} className="w-full border rounded px-3 py-2" rows={4} placeholder="Symptoms, history, etc." />
        </div>
        <button type="submit" className="px-5 py-2 rounded bg-brand-600 text-white">Confirm Booking</button>
      </form>
      {success && (
        <div className="mt-4 p-4 rounded border border-green-300 bg-green-50 text-green-800 text-sm">{success}</div>
      )}
    </div>
  )
}
