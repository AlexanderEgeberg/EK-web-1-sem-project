import { useEffect, useState } from "react";
import { Link, Navigate, useOutletContext } from "react-router";
import {
  Alert,
  Button,
  Col,
  Divider,
  Empty,
  Flex,
  Grid,
  Row,
  Spin,
  Tag,
  Typography,
  message,
} from "antd";
import { EnvironmentOutlined, HeartFilled } from "@ant-design/icons";

const { Title, Text } = Typography;

const API_URL = "http://localhost:3000";

function getDay(date) {
  return new Date(date).toLocaleDateString("en-GB", { weekday: "long" });
}

function getTime(date) {
  return new Date(date).toLocaleTimeString("en-GB", {
    hour: "2-digit",
    minute: "2-digit",
  });
}

function MyProgramPage() {
  const { userId: guestId } = useOutletContext();
  const [program, setProgram] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [selectedDay, setSelectedDay] = useState("All Days");
  const [messageApi, contextHolder] = message.useMessage();

  // Skærmstørrelse: under "md" (768px) regnes som mobil
  const screens = Grid.useBreakpoint();
  const isMobile = !screens.md;

  useEffect(() => {
    if (!guestId) return;

    async function fetchProgram() {
      try {
        const response = await fetch(`${API_URL}/guests/${guestId}/program`);
        const data = await response.json();

        if (!response.ok) throw new Error(data.message);

        setProgram(data);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    }

    fetchProgram();
  }, [guestId]);

  async function removeConcert(concertId) {
    try {
      const response = await fetch(
        `${API_URL}/guests/${guestId}/program/${concertId}`,
        { method: "DELETE" },
      );

      if (!response.ok) {
        const data = await response.json();
        throw new Error(data.message);
      }

      setProgram(program.filter((concert) => concert.id !== concertId));
      setSelectedDay("All Days");
      messageApi.success("Removed from your program");
    } catch (err) {
      messageApi.error(err.message);
    }
  }

  const allDays = program.map((concert) => getDay(concert.starts_at));
  const days = allDays.filter((day, index) => day !== allDays[index - 1]);

  const shownDays = selectedDay === "All Days" ? days : [selectedDay];

  if (!guestId) return <Navigate to="/login" replace />;

  if (loading) return <Spin size="large" />;

  if (error) {
    return (
      <Alert
        type="error"
        showIcon
        title="Could not load your program"
        description={error}
      />
    );
  }

  return (
    <>
      {contextHolder}
      <Title level={2}>My program</Title>

      {program.length === 0 ? (
        <Empty description="You haven't added any concerts yet">
          <Link to="/concerts">
            <Button type="primary">Find concerts</Button>
          </Link>
        </Empty>
      ) : (
        <>
          {/* Dagfilter: den valgte dag er en blå knap */}
          <Flex gap="small" wrap>
            {["All Days", ...days].map((day) => (
              <Button
                key={day}
                type={selectedDay === day ? "primary" : "default"}
                onClick={() => setSelectedDay(day)}
              >
                {day}
              </Button>
            ))}
          </Flex>

          {shownDays.map((day) => (
            <section key={day}>
              <Title
                level={isMobile ? 2 : 1}
                style={{ marginTop: isMobile ? 32 : 48 }}
              >
                {day}
              </Title>

              {program
                .filter((concert) => getDay(concert.starts_at) === day)
                .map((concert) => {
                  return (
                    <div key={concert.id}>
                      <Divider
                        style={{
                          borderColor: "rgba(0, 0, 0, 0.88)",
                          margin: 0,
                        }}
                      />

                      <Row
                        align="top"
                        gutter={16}
                        style={{
                          padding: isMobile ? "16px 0 24px" : "24px 0 48px",
                        }}
                      >
                        {/* Tid */}
                        <Col xs={6} md={4}>
                          <Title level={isMobile ? 4 : 3} style={{ margin: 0 }}>
                            {getTime(concert.starts_at)}
                          </Title>
                        </Col>

                        {/* Kunstner og genrer (og scene på mobil) */}
                        <Col xs={14} md={10}>
                          <Flex vertical gap={isMobile ? "small" : "middle"}>
                            <Link to={`/concerts/${concert.id}`}>
                              <Title
                                level={isMobile ? 4 : 3}
                                style={{ margin: 0 }}
                              >
                                {concert.artist}
                              </Title>
                            </Link>

                            {/* På mobil vises scenen under kunstneren */}
                            {isMobile && (
                              <Text>
                                <EnvironmentOutlined /> {concert.stage}
                              </Text>
                            )}

                            {/* Genrer vises, når backenden sender dem med */}
                            {concert.genres && (
                              <Flex gap="small" wrap>
                                {concert.genres.map((genre) => (
                                  <Tag key={genre.id} color="blue">
                                    {genre.genre}
                                  </Tag>
                                ))}
                              </Flex>
                            )}
                          </Flex>
                        </Col>

                        {/* Scene: egen kolonne på større skærme */}
                        {!isMobile && (
                          <Col md={8}>
                            <Text style={{ fontSize: 20 }}>
                              <EnvironmentOutlined /> {concert.stage}
                            </Text>
                          </Col>
                        )}

                        {/* Fjern fra program */}
                        <Col xs={4} md={2}>
                          <Flex justify="flex-end">
                            <Button
                              shape="circle"
                              size="large"
                              icon={<HeartFilled />}
                              onClick={() => removeConcert(concert.id)}
                            />
                          </Flex>
                        </Col>
                      </Row>
                    </div>
                  );
                })}
            </section>
          ))}
        </>
      )}
    </>
  );
}

export default MyProgramPage;
