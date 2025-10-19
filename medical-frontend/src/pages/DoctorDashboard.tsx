export default function DoctorDashboard() {
  return (
    <div className="space-y-6">
      <h2 className="text-2xl font-semibold">Doctor Dashboard</h2>
      <div className="grid md:grid-cols-2 gap-4">
        <div className="border rounded-lg p-4">
          <h3 className="font-medium mb-2">Today's Appointments</h3>
          <ul className="text-sm text-gray-600 space-y-2">
            <li>10:00 AM - John Doe</li>
            <li>10:30 AM - Alice Smith</li>
            <li>11:00 AM - Bob Johnson</li>
          </ul>
        </div>
        <div className="border rounded-lg p-4">
          <h3 className="font-medium mb-2">Actions</h3>
          <ul className="text-sm text-gray-600 space-y-2">
            <li>Review lab reports</li>
            <li>Start video consults</li>
          </ul>
        </div>
      </div>
    </div>
  )
}
