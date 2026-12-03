import { BrowserRouter, Route, Routes } from "react-router";
import "./App.css";
import GuestLayout from "./layouts/GuestLayout";
import AdminLayout from "./layouts/AdminLayout";
import Home from "./pages/Home";
import NotFound from "./pages/NotFound";

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route element={<GuestLayout />}>
          <Route index element={<Home />} />
          <Route path="login" element={<h1>Login</h1>} />
          <Route path="create-account" element={<h1>Create account</h1>} />
          <Route path="concerts" element={<h1>Concerts</h1>} />
          <Route path="concerts/:id" element={<h1>Concert</h1>} />
          <Route path="my-program" element={<h1>My program</h1>} />
        </Route>

        <Route path="admin" element={<AdminLayout />}>
          <Route index element={<h1>Admin</h1>} />
        </Route>

        <Route path="*" element={<NotFound />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
