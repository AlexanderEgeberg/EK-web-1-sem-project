import { Form, Input, Alert, Button, Row, Col, Flex } from "antd";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";
import { useNavigate, useOutletContext, Link } from "react-router";
import { useState } from "react";
import { login } from "../apiFacade.js";

function LoginPage() {
  const navigate = useNavigate();
  const { setUserId } = useOutletContext();
  // Controlled components
  const [email, setEmail] = useState("");

  // Fejl og loading
  const [fieldErrors, setFieldErrors] = useState({});
  const [serverError, setServerError] = useState(null);
  const [loading, setLoading] = useState(false);

  function validate() {
    const errors = {};
    if (!email.trim()) errors.email = "Email is required";
    else if (!email.includes("@")) errors.email = "That is not a valid email";
    return errors;
  }

  async function handleLogin() {
    // 1. Tjek felterne i frontenden
    const errors = validate();
    setFieldErrors(errors);
    if (errors.email) return;

    // 2. Kald backenden og vent på svar
    setLoading(true);
    setServerError(null);
    try {
      const user = await login(email.trim());
      setUserId(user.id);
      navigate("/concerts");
    } catch (error) {
      setServerError(error.message);
    } finally {
      setLoading(false);
    }
  }

  return (
    <>
      <Row gutter={[24, 24]} align="middle">
        <Col xs={24} md={12}>
          <img src={img} alt="Hero.png" style={{ width: "100%", height: "auto" }}></img>
        </Col>
        <Col xs={24} md={12}>
          <Flex vertical gap="middle" style={{ marginInline: "100px" }}>
            <h1>FestiPlan</h1>
            <h2>Login</h2>
            <Alert title="Login is not secure" type="info" style={{ marginBottom: "20px" }} />

            <Form layout="vertical" onFinish={handleLogin}>
              <Form.Item label="Email" validateStatus={fieldErrors.email ? "error" : undefined} help={fieldErrors.email}>
                <Input value={email} onChange={(e) => setEmail(e.target.value)} placeholder="mette@hansen.dk" />
              </Form.Item>

              {serverError && <Alert title={serverError} type="error" style={{ marginBottom: "16px" }} />}

              <Flex vertical gap="middle" align="center">
                <Button type="primary" htmlType="submit" loading={loading}>
                  Log in
                </Button>
              </Flex>
            </Form>

            <Flex vertical gap="middle" align="center" style={{ marginTop: "20px" }}>
              <p>
                New user? <Link to="/create-account">Sign up here!</Link>
              </p>
              <Link to="/admin">Go to admin</Link>
            </Flex>
          </Flex>
        </Col>
      </Row>
    </>
  );
}
export default LoginPage;
