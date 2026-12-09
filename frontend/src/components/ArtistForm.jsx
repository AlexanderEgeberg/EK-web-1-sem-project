import { Button, Col, Flex, Form, Input, Popconfirm, Row, Select } from "antd";

function ArtistForm({ form, genres, isNew, imageBroken, saving, changed, onChange, onSave, onCancel, onDelete, onImageUrlBlur }) {
  const genreOptions = genres.map((genre) => ({
    value: genre.id,
    label: genre.genre,
  }));

  return (
    <Form form={form} layout="vertical" onFinish={onSave} onValuesChange={onChange} requiredMark={false}>
      <Form.Item label="Name" name="name" rules={[{ required: true, message: "Please enter a name" }]}>
        <Input />
      </Form.Item>

      <Row gutter={32}>
        <Col span={12}>
          <Form.Item label="Country" name="country">
            <Input />
          </Form.Item>
        </Col>
        <Col span={12}>
          <Form.Item label="Genre" name="genreIds">
            <Select mode="multiple" options={genreOptions} />
          </Form.Item>
        </Col>
      </Row>

      <Form.Item label="Bio" name="bio">
        <Input.TextArea autoSize={{ minRows: 2 }} />
      </Form.Item>

      {/* TBD: gemmes ikke i databasen endnu – ingen billed-kolonne i artists */}
      <Form.Item label="Image URL" name="imageUrl" validateStatus={imageBroken ? "error" : undefined} help={imageBroken ? "This URL is not a valid image" : undefined}>
        <Input placeholder="https://..." allowClear onBlur={(e) => onImageUrlBlur(e.target.value)} />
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
