import { Form, Input, Alert, Button, Row, Col, Flex } from "antd";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";
import { useNavigate, Link } from "react-router";
import { useState } from "react";
import { login } from "./../apiFacadel.js";
import ErrorBanner from "./ErrorBanner.jsx";

function LoginPage() {
  const navigate = useNavigate();
  const [errorMsg, setErrorMsg] = useState(null);

  async function handleLogin(formObject) {
    try {
      await login(formObject.email);
      navigate("/concerts");
    } catch (error) {
      console.error("MESSAGE", error);
      setErrorMsg(error);
    }
  }

  return (
    <>
      <Row gutter={[24, 24]} align="middle">
        <Col span={12} xs={24} md={12}>
          <img src={img} alt="Hero.png" style={{ width: "100%", height: "auto" }}></img>
        </Col>
        <Col span={12} xs={24} md={12} style={{ width: "100%", maxWidth: 360 }}>
          <h1>FestiPlan</h1>
          <h2>Login</h2>
          <Alert title="Login is not secure" type="info" style={{ marginBottom: "10px" }} />

          <Form onFinish={handleLogin}>
            {/* onFinish er antdesigns onSubmit */}
            <Form.Item label="Email" name="email">
              <Input type="text" placeholder="mette@email.dk" />
            </Form.Item>
            {errorMsg && <ErrorBanner errorMsg={errorMsg} onClear={() => setErrorMsg(null)} />}
            <Button type="primary" htmlType="submit">
              Log in
            </Button>
          </Form>

          <p style={{ gap: "12px", marginBottom: "10px" }}>
            New user? <Link to="/create-account">Sign up here!</Link>
          </p>
          <Link to="/admin">Go to admin</Link>
        </Col>
      </Row>
    </>
  );
}
export default LoginPage;
