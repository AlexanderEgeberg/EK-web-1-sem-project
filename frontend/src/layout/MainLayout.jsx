import { Grid, Layout } from "antd";
import { Outlet } from "react-router";
import Header from "./Header";

const guestLinks = [
  { to: "/concerts", label: "Concerts" },
  { to: "/my-program", label: "My Program" },
];

function MainLayout() {
  // Mindre luft i siderne på mobil (under "md" = 768px)
  const screens = Grid.useBreakpoint();
  const padding = screens.md ? "24px 48px" : "16px";

  return (
    <Layout style={{ minHeight: "100vh" }}>
      <Header links={guestLinks} />

      <Layout.Content style={{ padding }}>
        <Outlet />
      </Layout.Content>

      <Layout.Footer>FestiPlan</Layout.Footer>
    </Layout>
  );
}

export default MainLayout;
