import { Grid, Layout } from "antd";
import { useState } from "react";
import { Outlet } from "react-router";
import Header from "./Header";

function MainLayout() {
  const [userId, setUserIdState] = useState(localStorage.getItem("userId"));

  function setUserId(id) {
    if (id) {
      localStorage.setItem("userId", id);
    } else {
      localStorage.removeItem("userId");
    }

    setUserIdState(id);
  }

  const guestLinks = [
    { to: "/concerts", label: "Concerts" },
    ...(userId ? [{ to: "/my-program", label: "My Program" }] : []),
  ];

  // Mindre luft i siderne på mobil (under "md" = 768px)
  const screens = Grid.useBreakpoint();
  const padding = screens.md ? "24px 48px" : "16px";

  return (
    <Layout style={{ minHeight: "100vh" }}>
      <Header links={guestLinks} showAuth userId={userId} onLogout={() => setUserId(null)} />

      <Layout.Content style={{ padding }}>
        <Outlet context={{ userId, setUserId }} />
      </Layout.Content>

      <Layout.Footer>FestiPlan</Layout.Footer>
    </Layout>
  );
}

export default MainLayout;
