import { useState } from "react";
import { Button, Col, DatePicker, Flex, Form, Popconfirm, Row, Select } from "antd";

function ConcertForm({ values, stages, isNew, saving, changed, onChange, onSave, onCancel, onDelete }) {
  const stageOptions = stages.map((stage) => ({
    value: stage.id,
    label: stage.name,
  }));

  //bliver true når man trykker save, så fejl først vises der
  const [submitted, setSubmitted] = useState(false);

  //felter man har klikket væk fra
  const [touched, setTouched] = useState({});

  //scene og starttid skal udfyldes. Sluttid er valgfri
  const stageMissing = (submitted || touched.stageId) && !values.stageId;
  const startsAtMissing = (submitted || touched.startsAt) && !values.startsAt;

  //gemmer kun hvis scene og starttid er udfyldt
  function handleSubmit() {
    setSubmitted(true);
    if (!values.stageId || !values.startsAt) return;
    onSave();
  }

  return (
    <Form layout="vertical" onFinish={handleSubmit}>
      <Row gutter={32}>
        <Col span={8}>
          <Form.Item label="Stage" validateStatus={stageMissing ? "error" : undefined} help={stageMissing ? "Please pick a stage" : undefined}>
            <Select placeholder="Pick a stage" options={stageOptions} value={values.stageId} onChange={(stageId) => onChange("stageId", stageId)} onBlur={() => setTouched({ ...touched, stageId: true })} style={{ width: "100%" }} />
          </Form.Item>
        </Col>
        <Col span={8}>
          <Form.Item label="Starts at" validateStatus={startsAtMissing ? "error" : undefined} help={startsAtMissing ? "Please pick a start time" : undefined}>
            <DatePicker showTime={{ format: "HH:mm" }} format="dddd HH.mm" placeholder="Pick a time" value={values.startsAt} onChange={(startsAt) => onChange("startsAt", startsAt)} onBlur={() => setTouched({ ...touched, startsAt: true })} style={{ width: "100%" }} />
          </Form.Item>
        </Col>
        <Col span={8}>
          <Form.Item label="Ends at">
            <DatePicker showTime={{ format: "HH:mm" }} format="dddd HH.mm" placeholder="Pick a time" value={values.endsAt} onChange={(endsAt) => onChange("endsAt", endsAt)} style={{ width: "100%" }} />
          </Form.Item>
        </Col>
      </Row>

      <Flex justify={isNew ? "flex-end" : "space-between"}>
        {!isNew && (
          <Popconfirm title="Delete concert" description="Are you sure you want to delete this concert?" okText="Delete" okButtonProps={{ danger: true }} onConfirm={onDelete}>
            <Button danger size="large">
              Delete Concert
            </Button>
          </Popconfirm>
        )}
        <Flex gap={15}>
          <Button size="large" onClick={onCancel}>
            Cancel
          </Button>
          <Button type="primary" size="large" htmlType="submit" loading={saving} disabled={!isNew && !changed}>
            {isNew ? "Create Concert" : "Save Changes"}
          </Button>
        </Flex>
      </Flex>
    </Form>
  );
}

export default ConcertForm;
