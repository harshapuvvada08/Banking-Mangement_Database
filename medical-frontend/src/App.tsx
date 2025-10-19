import { BrowserRouter, Route, Routes } from 'react-router-dom'
import Navbar from './components/Navbar'
import Footer from './components/Footer'
import Home from './pages/Home'
import Login from './pages/Login'
import PatientDashboard from './pages/PatientDashboard'
import DoctorDashboard from './pages/DoctorDashboard'
import AdminDashboard from './pages/AdminDashboard'
import BookAppointment from './pages/BookAppointment'
import LabTests from './pages/LabTests'
import VideoCall from './pages/VideoCall'
import ProtectedRoute from './components/ProtectedRoute'

function App() {
  return (
    <BrowserRouter>
      <div className="min-h-dvh flex flex-col bg-gray-50 text-gray-900">
        <Navbar />
        <main className="flex-1">
          <div className="max-w-6xl mx-auto px-4 py-8">
            <Routes>
              <Route path="/" element={<Home />} />
              <Route path="/login" element={<Login />} />

              <Route element={<ProtectedRoute role="patient" />}> 
                <Route path="/patient" element={<PatientDashboard />} />
                <Route path="/appointments/book" element={<BookAppointment />} />
                <Route path="/lab-tests" element={<LabTests />} />
              </Route>

              <Route element={<ProtectedRoute role="doctor" />}> 
                <Route path="/doctor" element={<DoctorDashboard />} />
              </Route>

              <Route element={<ProtectedRoute role="admin" />}> 
                <Route path="/admin" element={<AdminDashboard />} />
              </Route>

              <Route element={<ProtectedRoute />}> 
                <Route path="/video-call" element={<VideoCall />} />
              </Route>
            </Routes>
          </div>
        </main>
        <Footer />
      </div>
    </BrowserRouter>
  )
}

export default App
