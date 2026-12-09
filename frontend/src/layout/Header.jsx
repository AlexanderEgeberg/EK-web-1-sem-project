import { Button, Flex, Layout } from "antd";
import { Link, NavLink } from "react-router";

function Header({ links }) {
  return (
    <Layout.Header style={{ background: "#fff" }}>
      <Flex justify="space-between" align="center">
        <Link to="/">Company</Link>
        <Flex gap="large" align="center" className="nav">
          {links.map((link) => (
            <NavLink key={link.to} to={link.to}>
              {link.label}
            </NavLink>
          ))}
          <Button type="primary">Log out</Button>
        </Flex>
      </Flex>
    </Layout.Header>
  );
}

export default Header;
