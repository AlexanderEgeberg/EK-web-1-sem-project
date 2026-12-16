import { Input, Select, Button, Row, Col, Flex, Alert } from "antd";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";
import { useNavigate, Link } from "react-router";
import { useState } from "react";
import { createUser } from "../apiFacade.js";

function CreateAccountPage() {
  const navigate = useNavigate();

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

  async function handleCreate(event) {
    event.preventDefault();

    // 1. Tjek felterne i frontenden
    const errors = validate();
    setFieldErrors(errors);
    if (errors.firstName || errors.lastName || errors.email) return;

    // 2. Kald backenden og vent på svar
    setLoading(true);
    setServerError(null);
    try {
      await createUser({
        first_name: firstName.trim(),
        last_name: lastName.trim(),
        email: email.trim(),
        wristband_id: wristbandId,
      });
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
            <h2>Create Account</h2>

            <form onSubmit={handleCreate}>
              <Flex vertical gap="middle">
                <label htmlFor="firstName">
                  First Name
                  <Input value={firstName} onChange={(e) => setFirstName(e.target.value)} status={fieldErrors.firstName ? "error" : ""} type="text" placeholder="Mette" />
                  {fieldErrors.firstName && <p style={{ color: "red" }}>{fieldErrors.firstName}</p>}
                </label>

                <label>
                  Last name
                  <Input value={lastName} onChange={(e) => setLastName(e.target.value)} status={fieldErrors.lastName ? "error" : ""} type="text" placeholder="Hansen" />
                  {fieldErrors.lastName && <p style={{ color: "red" }}>{fieldErrors.lastName}</p>}
                </label>

                <label>
                  Email
                  <Input value={email} onChange={(e) => setEmail(e.target.value)} status={fieldErrors.email ? "error" : ""} type="text" placeholder="mette@hansen.dk" />
                  {fieldErrors.email && <p style={{ color: "red" }}>{fieldErrors.email}</p>}
                </label>

                <label htmlFor="type">
                  Ticket Type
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
                </label>

                {serverError && <Alert title={serverError} type="error" />}

                <Button type="primary" htmlType="submit" loading={loading}>
                  Create Account
                </Button>
              </Flex>
            </form>
            <p>
              Already have an account? <Link to="/login">Log in here</Link>
            </p>
          </Flex>
        </Col>
      </Row>
    </>
  );
}

export default CreateAccountPage;
