import { useState } from "react";
import { Link, useSearchParams } from "react-router";
import {
  Alert,
  Button,
  Col,
  Divider,
  Flex,
  Grid,
  Input,
  Row,
  Spin,
  Tag,
  Typography,
  message,
} from "antd";
import {
  EnvironmentOutlined,
  HeartFilled,
  HeartOutlined,
} from "@ant-design/icons";
import {
  getConcerts,
  getProgram,
  addToProgram,
  removeFromProgram,
} from "./apiFacade.js";
import useFetch from "../hooks/useFetch.js";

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
        <Button
          key={day}
          type={selectedDay === day ? "primary" : "default"}
          onClick={() => onSelect(day)}
        >
          {day}
        </Button>
      ))}
    </Flex>
  );
}

function ConcertsPage() {
  const [selectedDay, setSelectedDay] = useState(ALL_DAYS);

  //søgeteksten gemmes i url'en (?search=...) ligesom på ArtistsPage
  const [searchParams, setSearchParams] = useSearchParams();
  const search = searchParams.get("search") || "";

  //kaldes ved Enter, klik på luppen eller når feltet ryddes med krydset.
  //replace, så hvert søgeord ikke bliver et nyt punkt i browserens historik
  function handleSearch(text) {
    setSearchParams({ search: text }, { replace: true });
  }

  const [messageApi, contextHolder] = message.useMessage();

  const guestId = localStorage.getItem("userId");

  const screens = Grid.useBreakpoint();
  const isMobile = !screens.md;

  //data og error omdøbes, fordi der er to kald på samme side
  const { data: concerts, error: concertsError } = useFetch(() => getConcerts(search), [search]);

  //uden login er programmet bare tomt
  const {
    data: program,
    setData: setProgram,
    error: programError,
  } = useFetch(
    () => (guestId ? getProgram(guestId) : Promise.resolve([])),
    [guestId],
  );

  const error = concertsError || programError;

  //spinner kun før første svar. Ved en ny søgning bliver den gamle liste stående, til den nye kommer
  const ready = concerts && program;

  //hjertet tilføjer koncerten, eller fjerner den hvis den allerede er i programmet
  async function toggleProgram(concert) {
    try {
      if (program.some((c) => c.id === concert.id)) {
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

  //data er null indtil første svar, så der bruges tomme lister imens
  const programIds = (program ?? []).map((concert) => concert.id);

  const allDays = (concerts ?? []).map((concert) => getDay(concert.starts_at));
  const days = allDays.filter((day, index) => day !== allDays[index - 1]);

  //filter i stedet for [selectedDay], så en dag uden søgeresultater ikke vises tom
  const shownDays =
    selectedDay === ALL_DAYS ? days : days.filter((day) => day === selectedDay);

  return (
    <>
      {contextHolder}
      <Title level={2}>Concerts</Title>

      {/*defaultValue: feltet styrer selv teksten, og der søges først ved Enter*/}
      <Input.Search
        placeholder="Search artists"
        allowClear
        defaultValue={search}
        onSearch={handleSearch}
        style={{ maxWidth: 360, marginBottom: 16 }}
      />

      {/*søgefeltet bliver stående mens der hentes, så det ikke mister fokus*/}
      {!ready && !error && <Spin size="large" />}
      {error && (
        <Alert
          type="error"
          showIcon
          title="Could not load concerts"
          description={error}
        />
      )}

      {ready && !error && (
        <DayFilter
          days={days}
          selectedDay={selectedDay}
          onSelect={setSelectedDay}
        />
      )}

      {ready && !error && concerts.length === 0 && <p>No concerts found</p>}

      {ready &&
        !error &&
        shownDays.map((day) => (
          <section key={day}>
            <Title
              level={isMobile ? 2 : 1}
              style={{ marginTop: isMobile ? 32 : 48 }}
            >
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

                        {/* På mobil vises scenen under kunstneren */}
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
                            icon={
                              programIds.includes(concert.id) ? (
                                <HeartFilled />
                              ) : (
                                <HeartOutlined />
                              )
                            }
                            onClick={() => toggleProgram(concert)}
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
