## MediCare Frontend (React + TypeScript + Vite)

This is a frontend-only medical web app prototype that includes:
- Patient appointment booking
- Lab tests browsing and booking
- Role-based login (patient, doctor, admin)
- Separate dashboards per role
- Video consultation demo (local preview, controls; signaling to be added later)

### Tech stack
- React 19 + TypeScript
- Vite 7
- Tailwind CSS 4
- React Router 7

### Getting started
1. Install dependencies:
   ```bash
   npm install
   ```
2. Start the dev server:
   ```bash
   npm run dev
   ```
   The server will print a local URL. Open it in your browser.

3. Build for production:
   ```bash
   npm run build
   npm run preview
   ```

### Project structure
```
src/
  components/        # Navbar, Footer, ProtectedRoute
  context/           # AuthProvider and hooks (mock role-based auth)
  pages/             # Home, Login, Dashboards, BookAppointment, LabTests, VideoCall
  main.tsx           # App bootstrap with AuthProvider
  App.tsx            # Routes and layout
  index.css          # Tailwind entry
```

### Notes
- Authentication is mocked in `AuthContext`. Replace with real backend integration later.
- Video call page uses `getUserMedia` for a local preview only. Integrate WebRTC + signaling for real calls.
- All data (appointments, lab tests) is client-side demo data for now.
