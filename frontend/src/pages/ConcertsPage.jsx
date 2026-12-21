import { HeartFilled, HeartOutlined } from "@ant-design/icons";
import { Alert, Button, Card, Col, Flex, Grid, Input, Row, Spin, Tag, Typography, message } from "antd";
import { useState } from "react";
import { Link } from "react-router";
import img from "../assets/pexels-photo-by-lisa-fotios.png";
import useFetch from "../hooks/useFetch.js";
import { addToProgram, getConcerts, getProgram, removeFromProgram } from "./apiFacade.js";

const { Title, Text } = Typography;

const ALL_DAYS = { label: "All days", date: null };

const DAYS = [
  { label: "Sunday 27/6", date: "2027-06-27" },
  { label: "Monday 28/6", date: "2027-06-28" },
  { label: "Tuesday 29/6", date: "2027-06-29" },
  { label: "Wednesday 30/6", date: "2027-06-30" },
  { label: "Thursday 1/7", date: "2027-07-01" },
  { label: "Friday 2/7", date: "2027-07-02" },
  { label: "Saturday 3/7", date: "2027-07-03" },
];

function getWeekday(date) {
  return new Date(date).toLocaleDateString("en-GB", { weekday: "long" });
}

function getTime(date) {
  return new Date(date).toLocaleTimeString("en-GB", { hour: "2-digit", minute: "2-digit" });
}

function ConcertCard({ concert, isLiked, onToggle }) {
  return (
    <Link to={`/concerts/${concert.id}`}>
      <Card
        hoverable
        style={{ borderRadius: 12 }}
        cover={<img draggable={false} alt={concert.artist} src={img} style={{ height: 220, objectFit: "cover" }} />}
      >
        <Flex vertical gap="middle">
          <Flex justify="space-between" align="center">
            <Title level={4} style={{ margin: 0, textTransform: "uppercase" }}>
              {concert.artist}
            </Title>

            {onToggle && (
              <Button
                shape="circle"
                size="large"
                icon={isLiked ? <HeartFilled /> : <HeartOutlined />}
                onClick={(e) => {
                  e.preventDefault();
                  e.stopPropagation();
                  onToggle();
                }}
              />
            )}
          </Flex>

          <Text style={{ fontSize: 16 }}>
            {getWeekday(concert.starts_at)} {getTime(concert.starts_at)}
            {concert.ends_at && `-${getTime(concert.ends_at)}`} - {concert.stage}
          </Text>

          <Flex gap="small" wrap>
            {concert.genres.map((genre) => (
              <Tag key={genre.id} color="blue">
                {genre.genre}
              </Tag>
            ))}
          </Flex>
        </Flex>
      </Card>
    </Link>
  );
}

function ConcertsPage() {
  const [selectedDay, setSelectedDay] = useState(ALL_DAYS);
  const [search, setSearch] = useState("");
  const [hasMore, setHasMore] = useState(false);
  const [loadingMore, setLoadingMore] = useState(false);

  const [messageApi, contextHolder] = message.useMessage();

  const guestId = localStorage.getItem("userId");

  const screens = Grid.useBreakpoint();
  const isMobile = screens.md === false;
  const pageSize = isMobile ? 3 : 6;

  const {
    data: concerts,
    setData: setConcerts,
    error: concertsError,
    loading: loadingConcerts,
  } = useFetch(async () => {
    const data = await getConcerts(search, selectedDay.date, pageSize, 0);
    setHasMore(data.length === pageSize);
    return data;
  }, [search, selectedDay, pageSize]);

  const {
    data: program,
    setData: setProgram,
    error: programError,
    loading: loadingPrograms,
  } = useFetch(() => (guestId ? getProgram(guestId) : Promise.resolve([])), [guestId]);

  async function handleLoadMore() {
    setLoadingMore(true);
    try {
      const data = await getConcerts(search, selectedDay.date, pageSize, concerts.length);
      setConcerts([...concerts, ...data]);
      setHasMore(data.length === pageSize);
    } catch (err) {
      messageApi.error(err.message);
    } finally {
      setLoadingMore(false);
    }
  }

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

  const error = concertsError || programError;
  const loading = loadingConcerts || loadingPrograms;

  return (
    <>
      {contextHolder}

      <Title level={2}>Concerts</Title>

      <Flex justify="space-between" align="center" gap="middle" wrap style={{ marginBottom: 24 }}>
        <Flex gap="small" wrap>
          {[ALL_DAYS, ...DAYS].map((day) => (
            <Button
              key={day.label}
              type={selectedDay === day ? "primary" : "default"}
              onClick={() => setSelectedDay(day)}
            >
              {day.label}
            </Button>
          ))}
        </Flex>

        <Input.Search
          placeholder="Search for artists"
          allowClear
          onSearch={setSearch}
          loading={loadingConcerts}
          style={{ maxWidth: 360 }}
        />
      </Flex>

      {error && <Alert type="error" showIcon title="Could not load" description={error} />}

      {loading && !error && <Spin size="large" />}

      {!loading && !error && (
        <>
          <Text type="secondary">
            Showing {concerts.length} concerts - {selectedDay.label}
          </Text>

          <Row gutter={[24, 24]} style={{ marginTop: 16 }}>
            {concerts.map((concert) => {
              const isLiked = program.some((c) => c.id === concert.id);
              return (
                <Col key={concert.id} xs={24} md={12} lg={8}>
                  <ConcertCard
                    concert={concert}
                    isLiked={isLiked}
                    onToggle={guestId && (() => toggleProgram(concert, isLiked))}
                  />
                </Col>
              );
            })}
          </Row>

          {hasMore && (
            <Flex justify="center" style={{ marginTop: 48 }}>
              <Button type="primary" onClick={handleLoadMore} loading={loadingMore}>
                Load More
              </Button>
            </Flex>
          )}
        </>
      )}
    </>
  );
}

export default ConcertsPage;
