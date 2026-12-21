import { Form, Input, Select, Alert, Button, Row, Col, Flex } from "antd";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";
import { useNavigate, useOutletContext, Link } from "react-router";
import { useState } from "react";
import { createUser } from "../apiFacade.js";

function CreateAccountPage() {
  const navigate = useNavigate();
  const { setUserId } = useOutletContext();

  // Controlled components
  const [firstName, setFirstName] = useState("");
  const [lastName, setLastName] = useState("");
  const [email, setEmail] = useState("");
  const [wristbandId, setWristbandId] = useState(1);

  // Fejl og loading
  const [fieldErrors, setFieldErrors] = useState({});
  const [serverError, setServerError] = useState(null);
  const [loading, setLoading] = useState(false);

  function validate() {
    const errors = {};
    if (!firstName.trim()) errors.firstName = "First name is required";
    if (!lastName.trim()) errors.lastName = "Last name is required";
    if (!email.trim()) errors.email = "Email is required";
    else if (!email.includes("@")) errors.email = "That is not a valid email";
    return errors;
  }

  async function handleCreate() {
    // 1. Tjek felterne i frontenden
    const errors = validate();
    setFieldErrors(errors);
    if (errors.firstName || errors.lastName || errors.email) return;

    // 2. Kald backenden og vent på svar
    setLoading(true);
    setServerError(null);
    try {
      const user = await createUser({
        first_name: firstName.trim(),
        last_name: lastName.trim(),
        email: email.trim(),
        wristband_id: wristbandId,
      });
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
            <h2>Create Account</h2>
            <Alert title="Login is not secure" type="info" style={{ marginBottom: "20px" }} />

            <Form layout="vertical" onFinish={handleCreate}>
              <Form.Item label="First Name" validateStatus={fieldErrors.firstName ? "error" : undefined} help={fieldErrors.firstName}>
                <Input value={firstName} onChange={(e) => setFirstName(e.target.value)} type="text" placeholder="Mette" />
              </Form.Item>

              <Form.Item label="Last Name" validateStatus={fieldErrors.lastName ? "error" : undefined} help={fieldErrors.lastName}>
                <Input value={lastName} onChange={(e) => setLastName(e.target.value)} type="text" placeholder="Hansen" />
              </Form.Item>

              <Form.Item label="Email" validateStatus={fieldErrors.email ? "error" : undefined} help={fieldErrors.email}>
                <Input value={email} onChange={(e) => setEmail(e.target.value)} type="text" placeholder="mette@hansen.dk" />
              </Form.Item>

              <Form.Item label="Ticket Type">
                <Select
                  value={wristbandId}
                  onChange={(value) => setWristbandId(value)}
                  style={{ width: "100%" }}
                  options={[
                    { value: 1, label: "Partout - Thu-Sat" },
                    { value: 2, label: "Wednesday - One Day Ticket" },
                    { value: 3, label: "Thursday - One Day Ticket" },
                    { value: 4, label: "Friday - One Day Ticket" },
                    { value: 5, label: "Saturday - One Day Ticket" },
                  ]}
                />
              </Form.Item>

              {serverError && <Alert title={serverError} type="error" style={{ marginBottom: "16px" }} />}
              <Flex vertical align="center" gap="middle">
                <Button type="primary" htmlType="submit" loading={loading}>
                  Create Account
                </Button>
              </Flex>
            </Form>
            <Flex vertical align="center" style={{ marginTop: "25px" }}>
              <p>
                Already have an account? <Link to="/login">Log in here</Link>
              </p>
            </Flex>
          </Flex>
        </Col>
      </Row>
    </>
  );
}

export default CreateAccountPage;
