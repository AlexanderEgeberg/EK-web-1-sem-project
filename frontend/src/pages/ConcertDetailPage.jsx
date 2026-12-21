import { EnvironmentOutlined, HeartFilled, HeartOutlined, LeftOutlined } from "@ant-design/icons";
import { Alert, Breadcrumb, Button, Col, Flex, Grid, Image, Row, Spin, Tag, Typography, message } from "antd";
import { Link, useOutletContext, useParams } from "react-router";
import useFetch from "../hooks/useFetch.js";
import { getDay, getTime } from "../utils.js";
import { addToProgram, getArtist, getConcert, getProgram, removeFromProgram } from "./apiFacade.js";

//artistens default billede
const artistImageUrl =
  "https://i.guim.co.uk/img/media/fda4045a0f77505c53d8780c4d7b7e8ea4c93bff/0_63_5976_3586/master/5976.jpg?width=1200&height=900&quality=85&auto=format&fit=crop&s=20edc0801102d47e8e4a30774d29f313";

const { Title, Text, Paragraph } = Typography;

function ConcertDetailPage() {
  const { id } = useParams();

  const [messageApi, contextHolder] = message.useMessage();

  const { userId: guestId } = useOutletContext();

  const screens = Grid.useBreakpoint();
  const isMobile = !screens.md;

  const {
    data,
    error: dataError,
    loading: loadingData,
  } = useFetch(async () => {
    const concert = await getConcert(id);
    const artist = await getArtist(concert.artist_id);
    return { concert, artist };
  }, [id]);

  const {
    data: program,
    setData: setProgram,
    error: programError,
    loading: loadingProgram,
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

  const error = dataError || programError;

  if (error) return <Alert type="error" showIcon title="Could not load" description={error} />;
  if (loadingData || loadingProgram)
    return (
      <Flex justify="center" align="center" style={{ minHeight: "100vh" }}>
        <Spin size="large" />
      </Flex>
    );

  const { concert, artist } = data;
  const isLiked = program.some((c) => c.id === concert.id);

  return (
    <Flex vertical gap={40} style={{ padding: isMobile ? 16 : "35px 84px" }}>
      {contextHolder}

      <Breadcrumb
        items={[
          {
            title: (
              <Link to="/concerts">
                <LeftOutlined /> Back to Concerts
              </Link>
            ),
          },
          { title: concert.artist },
        ]}
      />

      <Row gutter={[32, 32]}>
        <Col xs={24} md={12}>
          <div style={{ position: "relative" }}>
            <Image
              src={artistImageUrl}
              width="100%"
              height={530}
              preview={false}
              style={{ objectFit: "cover", borderRadius: 24 }}
            />
            {guestId && (
              <Button
                shape="circle"
                size="large"
                aria-label={isLiked ? "Remove from program" : "Add to program"}
                icon={isLiked ? <HeartFilled /> : <HeartOutlined />}
                onClick={() => toggleProgram(concert, isLiked)}
                style={{ position: "absolute", top: 16, right: 16 }}
              />
            )}
          </div>
        </Col>

        <Col xs={24} md={12}>
          <Flex vertical gap="middle">
            <Title level={1} style={{ margin: 0 }}>
              {concert.artist}
            </Title>

            <Text style={{ fontSize: 20 }}>
              {getDay(concert.starts_at)} · {getTime(concert.starts_at)}
              {concert.ends_at && ` – ${getTime(concert.ends_at)}`}
            </Text>

            <Text style={{ fontSize: 20 }}>
              <EnvironmentOutlined /> {concert.stage}
            </Text>

            <Flex gap="small" wrap>
              {concert.genres.map((genre) => (
                <Tag key={genre.id} color="blue">
                  {genre.genre}
                </Tag>
              ))}
            </Flex>

            {artist.country && <Text strong>{artist.country}</Text>}

            {artist.bio && <Paragraph style={{ fontSize: 16 }}>{artist.bio}</Paragraph>}
          </Flex>
        </Col>
      </Row>
    </Flex>
  );
}

export default ConcertDetailPage;
