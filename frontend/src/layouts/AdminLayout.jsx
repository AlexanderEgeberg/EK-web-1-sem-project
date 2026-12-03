import { Outlet } from "react-router";

function AdminLayout() {
  return (
    <>
      {/* TBD header */}
      <Outlet />
      {/* TBD footer? */}
    </>
  );
}

export default AdminLayout;
