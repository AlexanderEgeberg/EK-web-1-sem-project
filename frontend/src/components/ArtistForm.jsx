import { Button, Col, Flex, Form, Input, Popconfirm, Row, Select } from "antd";

function ArtistForm({ values, genres, isNew, imageBroken, saving, changed, onChange, onSave, onCancel, onDelete, onImageUrlBlur }) {
  const genreOptions = genres.map((genre) => ({
    value: genre.id,
    label: genre.genre,
  }));

  //navn, land og bio skal udfyldes
  const nameMissing = changed && !values.name.trim();
  const countryMissing = changed && !values.country.trim();
  const bioMissing = changed && !values.bio.trim();

  return (
    <Form layout="vertical" onFinish={onSave}>
      <Form.Item label="Name" validateStatus={nameMissing ? "error" : undefined} help={nameMissing ? "Please enter a name" : undefined}>
        <Input value={values.name} onChange={(e) => onChange("name", e.target.value)} />
      </Form.Item>

      <Row gutter={32}>
        <Col span={12}>
          <Form.Item label="Country" validateStatus={countryMissing ? "error" : undefined} help={countryMissing ? "Please enter a country" : undefined}>
            <Input value={values.country} onChange={(e) => onChange("country", e.target.value)} />
          </Form.Item>
        </Col>
        <Col span={12}>
          <Form.Item label="Genre">
            <Select mode="multiple" options={genreOptions} value={values.genreIds} onChange={(genreIds) => onChange("genreIds", genreIds)} />
          </Form.Item>
        </Col>
      </Row>

      <Form.Item label="Bio" validateStatus={bioMissing ? "error" : undefined} help={bioMissing ? "Please enter a bio" : undefined}>
        <Input.TextArea autoSize={{ minRows: 2 }} value={values.bio} onChange={(e) => onChange("bio", e.target.value)} />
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
          <Button type="primary" size="large" htmlType="submit" loading={saving} disabled={!changed || nameMissing || countryMissing || bioMissing}>
            Save Changes
          </Button>
        </Flex>
      </Flex>
    </Form>
  );
}

export default ArtistForm;
