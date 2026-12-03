import { BrowserRouter, Navigate, Route, Routes } from "react-router";
import "./App.css";
import AdminLayout from "./layout/AdminLayout";
import MainLayout from "./layout/MainLayout";
import ConcertDetailPage from "./pages/ConcertDetailPage";
import ConcertsPage from "./pages/ConcertsPage";
import MyProgramPage from "./pages/MyProgramPage";
import NotFoundPage from "./pages/NotFoundPage";
import ArtistPage from "./pages/admin/ArtistPage";
import ArtistsPage from "./pages/admin/ArtistsPage";
import ConcertFormPage from "./pages/admin/ConcertFormPage";
import CreateAccountPage from "./pages/auth/CreateAccountPage";
import LoginPage from "./pages/auth/LoginPage";

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route element={<MainLayout />}>
          <Route path="login" element={<LoginPage />} />
          <Route path="create-account" element={<CreateAccountPage />} />

          <Route index element={<Navigate to="/concerts" replace />} />
          <Route path="concerts" element={<ConcertsPage />} />
          <Route path="concerts/:id" element={<ConcertDetailPage />} />
          <Route path="my-program" element={<MyProgramPage />} />

          <Route path="*" element={<NotFoundPage />} />
        </Route>

        <Route path="admin" element={<AdminLayout />}>
          <Route index element={<Navigate to="artists" replace />} />
          <Route path="artists" element={<ArtistsPage />} />
          <Route path="artists/new" element={<ArtistPage />} />
          <Route path="artists/:id" element={<ArtistPage />} />
          <Route
            path="artists/:id/concerts/new"
            element={<ConcertFormPage />}
          />
          <Route
            path="artists/:id/concerts/:concertId"
            element={<ConcertFormPage />}
          />
        </Route>
      </Routes>
    </BrowserRouter>
  );
}

export default App;
