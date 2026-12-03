import { useState } from "react";
import { useParams } from "react-router";
import { Button } from "antd";
import { EditOutlined } from "@ant-design/icons";

function ArtistPage() {
  const { id } = useParams();
  const [isEditing, setIsEditing] = useState(false);

  if (!id) {
    return <h1>Create artist</h1>;
  }

  if (isEditing) {
    return (
      <>
        <h1>Edit artist {id}</h1>
        <Button onClick={() => setIsEditing(false)}>Cancel</Button>
      </>
    );
  }

  return (
    <>
      <h1>Artist {id}</h1>
      <Button
        type="primary"
        icon={<EditOutlined />}
        onClick={() => setIsEditing(true)}
      >
        Edit
      </Button>
    </>
  );
}

export default ArtistPage;
