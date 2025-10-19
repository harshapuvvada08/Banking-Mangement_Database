import { Link } from 'react-router-dom'

export default function PatientDashboard() {
  return (
    <div className="space-y-6">
      <h2 className="text-2xl font-semibold">Patient Dashboard</h2>
      <div className="grid md:grid-cols-3 gap-4">
        <Link to="/appointments/book" className="border rounded-lg p-4 hover:shadow">Book Appointment</Link>
        <Link to="/lab-tests" className="border rounded-lg p-4 hover:shadow">Book Lab Test</Link>
        <Link to="/video-call" className="border rounded-lg p-4 hover:shadow">Start Video Consult</Link>
      </div>
    </div>
  )
}
