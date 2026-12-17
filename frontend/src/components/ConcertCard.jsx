import { Button, Card, Flex, Space, Typography } from "antd";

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
function ConcertCard({ concert }) {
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

        {/* ToDoooo: rediger og slet koncert er ikke lavet endnu fordi logikken på siderne ikke lavet endnu*/}
        <Flex gap={15}>
          <Button type="primary" size="large" block>
            Edit Concert
          </Button>
          <Button danger size="large" block>
            Delete Concert
          </Button>
        </Flex>
      </Flex>
    </Card>
  );
}

export default ConcertCard;
