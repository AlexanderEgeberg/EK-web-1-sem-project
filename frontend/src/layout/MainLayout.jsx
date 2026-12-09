import { Layout } from "antd";
import { Outlet } from "react-router";
import Header from "./Header";

const guestLinks = [
  { to: "/concerts", label: "Concerts" },
  { to: "/my-program", label: "My Program" },
];

function MainLayout() {
  return (
    <Layout style={{ minHeight: "100vh" }}>
      <Header links={guestLinks} />

      <Layout.Content style={{ padding: "24px 48px" }}>
        <Outlet />
      </Layout.Content>

      <Layout.Footer>FestiPlan</Layout.Footer>
    </Layout>
  );
}

export default MainLayout;
