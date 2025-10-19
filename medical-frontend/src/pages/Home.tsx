import { Link } from 'react-router-dom'

export default function Home() {
  return (
    <main>
      <section className="bg-gradient-to-b from-brand-50 to-white">
        <div className="max-w-6xl mx-auto px-4 py-16 md:py-24 grid md:grid-cols-2 gap-10 items-center">
          <div>
            <h1 className="text-3xl md:text-5xl font-bold tracking-tight mb-4">Your health, simplified.</h1>
            <p className="text-gray-600 mb-6">Book doctor appointments, schedule lab tests, and connect via secure video calls. All in one place.</p>
            <div className="flex items-center gap-3">
              <Link to="/appointments/book" className="px-5 py-2.5 rounded bg-brand-600 text-white">Book Appointment</Link>
              <Link to="/lab-tests" className="px-5 py-2.5 rounded border border-gray-300">Browse Lab Tests</Link>
            </div>
          </div>
          <div className="rounded-xl border p-6 bg-white shadow-sm">
            <ul className="space-y-3 text-sm">
              <li>• Trusted doctors across specialties</li>
              <li>• Fast lab test booking with home sample collection</li>
              <li>• Secure video consultation</li>
              <li>• Mobile-friendly interface</li>
            </ul>
          </div>
        </div>
      </section>
    </main>
  )
}
