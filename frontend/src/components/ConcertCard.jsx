
import { Button, Card, Flex, Popconfirm, Space, Typography } from "antd";

const { Text } = Typography;

// Ulæseligt "2026-07-03T18:00:00" bliver til "Friday" / "18:00"
function formatDay(dateString) {
  return new Date(dateString).toLocaleDateString("en-GB", { weekday: "long", timeZone: "Europe/Copenhagen" });
}

function formatTime(dateString) {
  return new Date(dateString).toLocaleTimeString("da-DK", {
    hour: "2-digit",
    minute: "2-digit",
    timeZone: "Europe/Copenhagen",
  });
}

//viser én koncert fra artistens liste
function ConcertCard({ concert, onEdit, onDelete }) {
  return (
    <Card style={{ borderRadius: 20 }}>
      <Flex vertical gap={16}>
        <Flex vertical gap={6}>
          <Text strong style={{ fontSize: 20 }}>
            {formatDay(concert.starts_at)}
          </Text>
          <Space separator="•" size={16}>
            <Text style={{ fontSize: 20 }}>
              {formatTime(concert.starts_at)}
              {concert.ends_at && ` - ${formatTime(concert.ends_at)}`}
            </Text>
            <Text style={{ fontSize: 20 }}>{concert.stage}</Text>
          </Space>
        </Flex>

        {/*edit åbner koncertsiden, delete sletter direkte fra kortet*/}
        <Flex gap={15}>
          <Button type="primary" size="large" block onClick={onEdit}>
            Edit Concert
          </Button>
          <Popconfirm title="Delete concert" description="Are you sure you want to delete this concert?" okText="Delete" okButtonProps={{ danger: true }} onConfirm={onDelete}>
            <Button danger size="large" block>
              Delete Concert
            </Button>
          </Popconfirm>
        </Flex>
      </Flex>
    </Card>
  );
}

export default ConcertCard;
