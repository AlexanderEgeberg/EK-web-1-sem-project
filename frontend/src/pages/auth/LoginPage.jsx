import { Form, Input, Select, Button, Row, Col } from "antd";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";

function LoginPage() {
  return (
    <>
      <Row gutter={[24, 24]} align="middle">
        <Col span={12} xs={24} md={12}>
          <img src={img} alt="Hero.png" style={{ width: "100%", height: "auto" }}></img>
        </Col>
        <Col span={12} xs={24} md={12}>
          <h1>FestiPlan</h1>
          <h2>Login</h2>
          <Form layout="vertical">
            <Form.Item label="First Name" name="firstName">
              <Input type="text" placeholder="Mette" />
            </Form.Item>

            <Form.Item label="Last Name" name="lastName">
              <Input type="text" placeholder="Hansen" />
            </Form.Item>

            <Form.Item label="Email" name="email">
              <Input type="text" placeholder="mette@email.dk" />
            </Form.Item>

            <Form.Item label="Ticket Type" name="type">
              <Select
                defaultValue="partout"
                style={{ width: 200 }}
                options={[
                  { value: "partout", label: "Partout - Thu-Sun" },
                  { value: "thur", label: "Thursday - One Day Ticket" },
                  { value: "fri", label: "Friday - One Day Ticket" },
                  { value: "sat", label: "Saturday - One Day Ticket" },
                  { value: "sun", label: "Sunday - One Day Ticket" },
                ]}
              />
            </Form.Item>

            <Button type="primary">Log in</Button>
          </Form>
        </Col>
      </Row>
    </>
  );
}

export default LoginPage;
