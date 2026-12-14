import { Input, Alert, Button, Row, Col, Flex } from "antd";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";
import { useNavigate, Link } from "react-router";
import { useState } from "react";
import { login } from "../apiFacade.js";

function LoginPage() {
  const navigate = useNavigate();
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

  async function handleLogin(event) {
    event.preventDefault();

    // 1. Tjek felterne i frontenden
    const errors = validate();
    setFieldErrors(errors);
    if (errors.email) return;

    // 2. Kald backenden og vent på svar
    setLoading(true);
    setServerError(null);
    try {
      await login(email.trim());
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
        <Col span={12} xs={24} md={12}>
          <img src={img} alt="Hero.png" style={{ width: "100%", height: "auto" }}></img>
        </Col>
        <Col span={12} xs={24} md={12}>
          <Flex vertical style={{ marginInline: "100px" }}>
            <h1>FestiPlan</h1>
            <h2>Login</h2>
            <Alert title="Login is not secure" type="info" style={{ marginBottom: "10px" }} />

            <form onSubmit={handleLogin}>
              <Flex vertical gap="middle">
                <label>
                  Email
                  <Input value={email} onChange={(e) => setEmail(e.target.value)} status={fieldErrors.email ? "error" : ""} type="text" placeholder="mette@hansen.dk" />
                  {fieldErrors.email && <p style={{ color: "red" }}>{fieldErrors.email}</p>}
                </label>

                {serverError && <Alert title={serverError} type="error" />}

                <Button type="primary" htmlType="submit" loading={loading}>
                  Log in
                </Button>
              </Flex>
            </form>

            <p style={{ marginBottom: "10px" }}>
              New user? <Link to="/create-account">Sign up here!</Link>
            </p>
            <Link to="/admin">Go to admin</Link>
          </Flex>
        </Col>
      </Row>
    </>
  );
}
export default LoginPage;
