import { useState } from "react";
import { Button, Col, Flex, Form, Input, Popconfirm, Row, Select } from "antd";

function ArtistForm({ values, genres, isNew, imageBroken, saving, changed, onChange, onSave, onCancel, onDelete, onImageUrlBlur }) {
  const genreOptions = genres.map((genre) => ({
    value: genre.id,
    label: genre.genre,
  }));

  //bliver true når man trykker save, så fejl først vises der
  const [submitted, setSubmitted] = useState(false);

  //felter man har klikket væk fra
  const [touched, setTouched] = useState({});

  //navn, land og bio skal udfyldes
  const nameMissing = (submitted || touched.name) && !values.name.trim();
  const countryMissing = (submitted || touched.country) && !values.country.trim();
  const bioMissing = (submitted || touched.bio) && !values.bio.trim();

  //gemmer kun hvis alle felter er udfyldt
  function handleSubmit() {
    setSubmitted(true);
    if (!values.name.trim() || !values.country.trim() || !values.bio.trim()) return;
    onSave();
  }

  return (
    <Form layout="vertical" onFinish={handleSubmit}>
      <Form.Item label="Name" validateStatus={nameMissing ? "error" : undefined} help={nameMissing ? "Please enter a name" : undefined}>
        <Input value={values.name} onChange={(e) => onChange("name", e.target.value)} onBlur={() => setTouched({ ...touched, name: true })} />
      </Form.Item>

      <Row gutter={32}>
        <Col span={12}>
          <Form.Item label="Country" validateStatus={countryMissing ? "error" : undefined} help={countryMissing ? "Please enter a country" : undefined}>
            <Input value={values.country} onChange={(e) => onChange("country", e.target.value)} onBlur={() => setTouched({ ...touched, country: true })} />
          </Form.Item>
        </Col>
        <Col span={12}>
          <Form.Item label="Genre">
            <Select mode="multiple" options={genreOptions} value={values.genreIds} onChange={(genreIds) => onChange("genreIds", genreIds)} />
          </Form.Item>
        </Col>
      </Row>

      <Form.Item label="Bio" validateStatus={bioMissing ? "error" : undefined} help={bioMissing ? "Please enter a bio" : undefined}>
        <Input.TextArea autoSize={{ minRows: 2 }} value={values.bio} onChange={(e) => onChange("bio", e.target.value)} onBlur={() => setTouched({ ...touched, bio: true })} />
      </Form.Item>

      {/* TBD: gemmes ikke i databasen endnu – ingen billed-kolonne i artists */}
      <Form.Item label="Image URL" validateStatus={imageBroken ? "error" : undefined} help={imageBroken ? "This URL is not a valid image" : undefined}>
        <Input placeholder="https://..." allowClear value={values.imageUrl} onChange={(e) => onChange("imageUrl", e.target.value)} onBlur={(e) => onImageUrlBlur(e.target.value)} />
      </Form.Item>

      <Flex justify={isNew ? "flex-end" : "space-between"}>
        {!isNew && (
          <Popconfirm title="Delete artist" description="Are you sure you want to delete this artist?" okText="Delete" okButtonProps={{ danger: true }} onConfirm={onDelete}>
            <Button danger size="large">
              Delete Artist
            </Button>
          </Popconfirm>
        )}
        <Flex gap={15}>
          <Button size="large" onClick={onCancel} disabled={!isNew && !changed}>
            Cancel
          </Button>
          <Button type="primary" size="large" htmlType="submit" loading={saving} disabled={!changed}>
            Save Changes
          </Button>
        </Flex>
      </Flex>
    </Form>
  );
}

export default ArtistForm;
