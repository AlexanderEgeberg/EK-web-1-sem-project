import { Layout } from "antd";
import { Outlet } from "react-router";
import Header from "./Header";

const adminLinks = [{ to: "/admin/artists", label: "Artists" }];

function AdminLayout() {
  return (
    <Layout style={{ minHeight: "100vh" }}>
      <Header links={adminLinks} />

      <Layout.Content style={{ padding: "24px 48px" }}>
        <Outlet />
      </Layout.Content>

      <Layout.Footer>FestiPlan</Layout.Footer>
    </Layout>
  );
}

export default AdminLayout;
