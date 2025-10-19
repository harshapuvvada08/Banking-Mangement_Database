export default function AdminDashboard() {
  return (
    <div className="space-y-6">
      <h2 className="text-2xl font-semibold">Admin Dashboard</h2>
      <div className="grid md:grid-cols-3 gap-4">
        <div className="border rounded-lg p-4">
          <h3 className="font-medium mb-2">Overview</h3>
          <p className="text-sm text-gray-600">Manage doctors, appointments, and lab tests.</p>
        </div>
        <div className="border rounded-lg p-4">
          <h3 className="font-medium mb-2">Doctors</h3>
          <p className="text-sm text-gray-600">Add or remove doctors.</p>
        </div>
        <div className="border rounded-lg p-4">
          <h3 className="font-medium mb-2">Reports</h3>
          <p className="text-sm text-gray-600">View platform metrics.</p>
        </div>
      </div>
    </div>
  )
}
