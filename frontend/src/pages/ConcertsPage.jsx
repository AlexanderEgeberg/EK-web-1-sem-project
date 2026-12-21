import { EnvironmentOutlined, HeartFilled, HeartOutlined } from "@ant-design/icons";
import { Alert, Button, Col, Divider, Flex, Grid, Input, Row, Spin, Tag, Typography, message } from "antd";
import { useState } from "react";
import { Link } from "react-router";
import useFetch from "../hooks/useFetch.js";
import { addToProgram, getConcerts, getProgram, removeFromProgram } from "./apiFacade.js";

const { Title, Text } = Typography;

const ALL_DAYS = "All Days";

function getDay(date) {
  const day = new Date(date);
  const weekday = day.toLocaleDateString("da-DK", { weekday: "long" });
  return `${weekday} ${day.getDate()}/${day.getMonth() + 1}`;
}

function getTime(date) {
  return new Date(date).toLocaleTimeString("da-DK", {
    hour: "2-digit",
    minute: "2-digit",
  });
}

function DayFilter({ days, selectedDay, onSelect }) {
  return (
    <Flex gap="small" wrap>
      {[ALL_DAYS, ...days].map((day) => (
        <Button key={day} type={selectedDay === day ? "primary" : "default"} onClick={() => onSelect(day)}>
          {day}
        </Button>
      ))}
    </Flex>
  );
}

function ConcertsPage() {
  const [selectedDay, setSelectedDay] = useState(ALL_DAYS);
  const [search, setSearch] = useState("");

  const [messageApi, contextHolder] = message.useMessage();

  const guestId = localStorage.getItem("userId");

  const screens = Grid.useBreakpoint();
  const isMobile = !screens.md;

  const {
    data: concerts,
    error: concertsError,
    loading: loadingConcerts,
  } = useFetch(() => getConcerts(search), [search]);

  const {
    data: program,
    setData: setProgram,
    error: programError,
    loading: loadingPrograms,
  } = useFetch(() => (guestId ? getProgram(guestId) : Promise.resolve([])), [guestId]);

  async function toggleProgram(concert, isLiked) {
    try {
      if (isLiked) {
        await removeFromProgram(guestId, concert.id);
        setProgram(program.filter((c) => c.id !== concert.id));
      } else {
        await addToProgram(guestId, concert.id);
        setProgram([...program, concert]);
      }
    } catch (err) {
      messageApi.error(err.message);
    }
  }

  const header = (
    <>
      {contextHolder}

      <Title level={2}>Concerts</Title>

      <Input.Search
        placeholder="Search artists"
        allowClear
        defaultValue={search}
        onSearch={setSearch}
        loading={loadingConcerts}
        style={{ maxWidth: 360, marginBottom: 16 }}
      />
    </>
  );

  const error = concertsError || programError;

  if (error) {
    return (
      <>
        {header}
        <Alert type="error" showIcon title="Could not load" description={error} />
      </>
    );
  }

  if (loadingConcerts || loadingPrograms) {
    return (
      <>
        {header}
        <Spin size="large" />
      </>
    );
  }

  const programIds = program.map((concert) => concert.id);

  const days = [...new Set(concerts.map((concert) => getDay(concert.starts_at)))];

  const shownDays = selectedDay === ALL_DAYS ? days : days.filter((day) => day === selectedDay);

  return (
    <>
      {header}

      <DayFilter days={days} selectedDay={selectedDay} onSelect={setSelectedDay} />

      {shownDays.map((day) => (
        <section key={day}>
          <Title level={isMobile ? 2 : 1} style={{ marginTop: isMobile ? 32 : 48 }}>
            {day}
          </Title>

          {concerts
            .filter((concert) => getDay(concert.starts_at) === day)
            .map((concert) => (
              <div key={concert.id}>
                <Divider />
                <Row
                  align="top"
                  gutter={16}
                  style={{
                    padding: isMobile ? "16px 0 24px" : "24px 0 48px",
                  }}
                >
                  <Col xs={6} md={4}>
                    <Title level={isMobile ? 4 : 3} style={{ margin: 0 }}>
                      {getTime(concert.starts_at)}
                    </Title>
                  </Col>

                  <Col xs={14} md={10}>
                    <Flex vertical gap={isMobile ? "small" : "middle"}>
                      <Link to={`/concerts/${concert.id}`}>
                        <Title level={isMobile ? 4 : 3} style={{ margin: 0 }}>
                          {concert.artist}
                        </Title>
                      </Link>

                      {isMobile && (
                        <Text>
                          <EnvironmentOutlined /> {concert.stage}
                        </Text>
                      )}

                      <Flex gap="small" wrap>
                        {concert.genres.map((genre) => (
                          <Tag key={genre.id} color="blue">
                            {genre.genre}
                          </Tag>
                        ))}
                      </Flex>
                    </Flex>
                  </Col>

                  {!isMobile && (
                    <Col md={8}>
                      <Text style={{ fontSize: 20 }}>
                        <EnvironmentOutlined /> {concert.stage}
                      </Text>
                    </Col>
                  )}

                  {guestId && (
                    <Col xs={4} md={2}>
                      <Flex justify="flex-end">
                        <Button
                          shape="circle"
                          size="large"
                          icon={programIds.includes(concert.id) ? <HeartFilled /> : <HeartOutlined />}
                          onClick={() => toggleProgram(concert, programIds.includes(concert.id))}
                        />
                      </Flex>
                    </Col>
                  )}
                </Row>
              </div>
            ))}
        </section>
      ))}
    </>
  );
}

export default ConcertsPage;
