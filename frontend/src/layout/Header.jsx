import { useState } from "react";
import { Button, Drawer, Flex, Grid, Layout } from "antd";
import { MenuOutlined } from "@ant-design/icons";
import { Link, NavLink } from "react-router";

function Header({ links, showAuth, userId, onLogout }) {
  const [menuOpen, setMenuOpen] = useState(false);

  // Skærmstørrelse: under "md" (768px) regnes som mobil
  const screens = Grid.useBreakpoint();
  const isMobile = !screens.md;

  // Links og log ud-knap bruges både i den almindelige menu og i mobilmenuen
  const navItems = (
    <>
      {links.map((link) => (
        <NavLink key={link.to} to={link.to} onClick={() => setMenuOpen(false)}>
          {link.label}
        </NavLink>
      ))}
      {showAuth &&
        (userId ? (
          <Button type="primary" onClick={onLogout}>
            Log out
          </Button>
        ) : (
          <Link to="/login" onClick={() => setMenuOpen(false)}>
            <Button type="primary">Log in</Button>
          </Link>
        ))}
    </>
  );

  return (
    <Layout.Header
      style={{
        borderBottom: "1px solid #e5e5e5",
        padding: isMobile ? "0 16px" : "0 48px",
      }}
    >
      <Flex justify="space-between" align="center" style={{ height: "100%" }}>
        <Link to="/">Concerts</Link>

        {isMobile ? (
          <>
            {/* Burgermenu på mobil */}
            <Button type="text" icon={<MenuOutlined />} onClick={() => setMenuOpen(true)} aria-label="Open menu" />
            <Drawer title="Menu" placement="right" open={menuOpen} onClose={() => setMenuOpen(false)}>
              <Flex vertical gap="large" align="flex-start" className="nav">
                {navItems}
              </Flex>
            </Drawer>
          </>
        ) : (
          <Flex gap="large" align="center" className="nav">
            {navItems}
          </Flex>
        )}
      </Flex>
    </Layout.Header>
  );
}

export default Header;
