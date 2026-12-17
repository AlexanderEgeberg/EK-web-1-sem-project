import { useEffect, useState } from "react";
import { Link, useNavigate, useParams } from "react-router";
import { Alert, Breadcrumb, Col, Flex, Image, Row, Spin, Tag, Typography, message } from "antd";
import { LeftOutlined } from "@ant-design/icons";
import dayjs from "dayjs";
import ConcertForm from "../../components/ConcertForm";
import { getArtist, getStages, getConcert, createConcert, updateConcert, deleteConcert } from "../apiFacade.js";

//artistens default billede
const artistImageUrl = "https://i.guim.co.uk/img/media/fda4045a0f77505c53d8780c4d7b7e8ea4c93bff/0_63_5976_3586/master/5976.jpg?width=1200&height=900&quality=85&auto=format&fit=crop&s=20edc0801102d47e8e4a30774d29f313";

//destrukturering af Ant Design
const { Title, Text } = Typography;

function ConcertFormPage() {
  //id er artistens id fra url. Intet concertId = opret
  const { id, concertId } = useParams();
  const isNew = !concertId;
  const navigate = useNavigate();

  //ant designs måde at vise fejl- eller succesbeskeder på
  const [messageApi, contextHolder] = message.useMessage();

  //data fra databasen
  const [artist, setArtist] = useState(null);
  const [stages, setStages] = useState([]);

  //status for hentning og gem
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [saving, setSaving] = useState(false);

  //om der er ændret noget i formularen
  const [changed, setChanged] = useState(false);

  //værdierne i formularen. Tiderne er dayjs-objekter, som DatePicker bruger
  const [values, setValues] = useState({ stageId: null, startsAt: null, endsAt: null });

  //opdaterer ét felt i formularen
  function handleChange(field, value) {
    setValues({ ...values, [field]: value });
    setChanged(true);
  }

  //henter data når siden åbnes
  useEffect(() => {
    async function loadData() {
      try {
        //Create skal bruge artisten og scenerne, Update skal også bruge koncerten
        const requests = [getArtist(id), getStages()];
        if (!isNew) {
          requests.push(getConcert(concertId));
        }

        const [artistData, stagesData, concert] = await Promise.all(requests);

        setArtist(artistData);
        setStages(stagesData);
        if (isNew) return;

        //udfylder formularen med koncertens data
        setValues({
          stageId: concert.stage_id,
          startsAt: dayjs(concert.starts_at),
          endsAt: concert.ends_at ? dayjs(concert.ends_at) : null,
        });
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    }

    loadData();
  }, [id, concertId]);

  //gemmer koncerten. Tiden sendes uden tidszone, som backenden forventer
  async function handleSave() {
    const concertValues = {
      artist_id: Number(id),
      stage_id: values.stageId,
      starts_at: values.startsAt.format("YYYY-MM-DDTHH:mm:ss"),
      ends_at: values.endsAt ? values.endsAt.format("YYYY-MM-DDTHH:mm:ss") : null,
    };

    setSaving(true);
    try {
      if (isNew) {
        await createConcert(concertValues);
      } else {
        await updateConcert(concertId, concertValues);
      }

      //efter gem vises artistsiden, hvor koncerten står
      navigate(`/admin/artists/${id}`);
    } catch (err) {
      messageApi.error(`Could not save concert: ${err.message}`);
    } finally {
      setSaving(false);
    }
  }

  //"Cancel" går tilbage til artistsiden
  function handleCancel() {
    navigate(`/admin/artists/${id}`);
  }

  //"Delete" sletter koncerten
  async function handleDeleteConcert() {
    try {
      await deleteConcert(concertId);
      navigate(`/admin/artists/${id}`);
    } catch (err) {
      messageApi.error(`Could not delete concert: ${err.message}`);
    }
  }

  //Loading/Error som vises mens data hentes eller hvis det fejler
  if (loading) return <Spin size="large" />;
  if (error) return <Alert type="error" title="Could not load concert" description={error} />;

  return (
    <Flex vertical gap={40} style={{ padding: "35px 84px" }}>
      {contextHolder}

      <Breadcrumb
        items={[
          {
            title: (
              <Link to="/admin/artists">
                <LeftOutlined /> Back to Artists
              </Link>
            ),
          },
          { title: <Link to={`/admin/artists/${id}`}>{artist.name}</Link> },
          { title: isNew ? "Create Concert" : "Edit Concert" },
        ]}
      />

      {/*billede og formular*/}
      <Row gutter={32}>
        <Col span={12}>
          <Image src={artistImageUrl} alt={artist.name} width="100%" height={530} preview={false} style={{ objectFit: "cover", borderRadius: 24 }} />
        </Col>
        <Col span={12}>
          <Flex vertical gap={32}>
            {/*artistens info. Kun til læsning, derfor nedtonet*/}
            <Flex vertical gap={20} style={{ opacity: 0.3 }}>
              <Flex vertical>
                <Title level={1} style={{ margin: 0 }}>
                  {artist.name}
                </Title>
                <Title level={3} style={{ margin: 0 }}>
                  {artist.country}
                </Title>
              </Flex>
              <Flex gap={10}>
                {artist.genres.map((genre) => (
                  <Tag key={genre.id} color="blue">
                    {genre.genre}
                  </Tag>
                ))}
              </Flex>
              <Flex vertical>
                <Title level={3} style={{ margin: 0 }}>
                  Bio
                </Title>
                <Text>{artist.bio}</Text>
              </Flex>
            </Flex>

            <ConcertForm values={values} stages={stages} isNew={isNew} saving={saving} changed={changed} onChange={handleChange} onSave={handleSave} onCancel={handleCancel} onDelete={handleDeleteConcert} />
          </Flex>
        </Col>
      </Row>
    </Flex>
  );
}

export default ConcertFormPage;
