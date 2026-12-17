import { useEffect, useState } from "react";
import { Link, useNavigate, useParams } from "react-router";
import { Alert, Breadcrumb, Card, Col, Flex, Image, Row, Spin, Typography, message } from "antd";
import { CameraOutlined, LeftOutlined, PlusOutlined } from "@ant-design/icons";
import ArtistForm from "../../components/ArtistForm";
import ConcertCard from "../../components/ConcertCard";
import { getArtist, createArtist, updateArtist, deleteArtist, addGenreToArtist, removeGenreFromArtist, getGenres, deleteConcert } from "../apiFacade.js";

//artistens default billede
const artistImageUrl = "https://i.guim.co.uk/img/media/fda4045a0f77505c53d8780c4d7b7e8ea4c93bff/0_63_5976_3586/master/5976.jpg?width=1200&height=900&quality=85&auto=format&fit=crop&s=20edc0801102d47e8e4a30774d29f313";

//destrukturering af Ant Design
const { Title, Text } = Typography;

function ArtistPage() {
  //id fra url. Intet id = opret
  const { id } = useParams();
  const isNew = !id;
  const navigate = useNavigate();

  //ant designs måde at vise fejl- eller succesbeskeder på
  const [messageApi, contextHolder] = message.useMessage();

  //data fra databasen
  const [artist, setArtist] = useState(null);
  const [genres, setGenres] = useState([]);

  //status for hentning og gem
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [saving, setSaving] = useState(false);

  //om der er ændret noget i formularen
  const [changed, setChanged] = useState(false);

  //værdierne i formularen
  const [values, setValues] = useState({ name: "", country: "", bio: "", genreIds: [], imageUrl: "" });

  //opdaterer ét felt i formularen
  function handleChange(field, value) {
    setValues({ ...values, [field]: value });
    setChanged(true);
  }

  //billedet opdateres når man forlader feltet
  const [imageUrl, setImageUrl] = useState("");

  //url der ikke kunne indlæses
  const [brokenImageUrl, setBrokenImageUrl] = useState(null);
  const imageBroken = Boolean(imageUrl) && imageUrl === brokenImageUrl;

  //henter data når siden åbnes
  useEffect(() => {
    async function loadData() {
      try {
        //Create (/new) skal kun bruge genrer, Update (/edit) skal også bruge artisten med genrer og koncerter
        const requests = [getGenres()];
        if (!isNew) {
          requests.push(getArtist(id));
        }

        //Promise.all venter på at alle kald er færdige,
        //fremfor at await hvert kald for sig
        const [genresData, artistData] = await Promise.all(requests);

        setGenres(genresData);
        if (isNew) return;

        setArtist(artistData);
        fillForm(artistData);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    }

    loadData();
  }, [id]);

  //udfylder formularen med artistens data
  function fillForm(artistData) {
    setValues({
      name: artistData.name,
      country: artistData.country,
      bio: artistData.bio,
      genreIds: artistData.genres.map((genre) => genre.id),
      imageUrl: artistImageUrl,
    });
    setImageUrl(artistImageUrl);
    setChanged(false);
  }

  //tilføjer nye genrer og fjerner fravalgte
  async function saveGenres(artistId, oldGenres, newGenres) {
    const added = newGenres.filter((genreId) => !oldGenres.includes(genreId));
    const removed = oldGenres.filter((genreId) => !newGenres.includes(genreId));

    await Promise.all([...added.map((genreId) => addGenreToArtist(artistId, genreId)), ...removed.map((genreId) => removeGenreFromArtist(artistId, genreId))]);
  }

  //gemmer artist
  async function handleSave() {
    const artistValues = {
      name: values.name,
      country: values.country,
      bio: values.bio,
    };

    //"Save changes" gemmer artist og genrer, viser besked bagefter. Gem-knappen viser loading imens
    setSaving(true);
    try {
      const saved = isNew ? await createArtist(artistValues) : await updateArtist(id, artistValues);
      const oldGenres = artist ? artist.genres.map((genre) => genre.id) : [];
      const newGenres = values.genreIds;
      await saveGenres(saved.id, oldGenres, newGenres);

      messageApi.success("Artist saved");
      setChanged(false);

      if (isNew) {
        //efter opret vises rediger-siden
        navigate(`/admin/artists/${saved.id}`);
      } else {
        //gemmer de nye værdier til cancel og brødkrumme
        setArtist({ ...artist, ...saved, genres: genres.filter((genre) => newGenres.includes(genre.id)) });
      }
    } catch (err) {
      messageApi.error(`Could not save artist: ${err.message}`);
    } finally {
      setSaving(false);
    }
  }

  //"Cancel" fortryder ændringer
  function handleCancel() {
    if (isNew) {
      navigate("/admin/artists");
    } else {
      fillForm(artist);
    }
  }

  //"Delete" sletter artisten
  async function handleDeleteArtist() {
    try {
      await deleteArtist(id);
      navigate("/admin/artists");
    } catch (err) {
      messageApi.error(`Could not delete artist: ${err.message}`);
    }
  }

  //"Delete Concert" på kortet sletter koncerten og fjerner den fra listen
  async function handleDeleteConcert(concertId) {
    try {
      await deleteConcert(concertId);
      setArtist({ ...artist, concerts: artist.concerts.filter((concert) => concert.id !== concertId) });
      messageApi.success("Concert deleted");
    } catch (err) {
      messageApi.error(`Could not delete concert: ${err.message}`);
    }
  }

  //Loading/Error som vises mens data hentes eller hvis det fejler
  if (loading) return <Spin size="large" />;
  if (error) return <Alert type="error" title="Could not load artist" description={error} />;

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
          { title: isNew ? "Create New Artist" : artist?.name },
        ]}
      />

      {/*billede og formular*/}
      <Row gutter={32}>
        <Col span={12}>
          {imageUrl && !imageBroken ? (
            <Image src={imageUrl} alt={artist?.name} width="100%" height={530} preview={false} style={{ objectFit: "cover", borderRadius: 24 }} onError={() => setBrokenImageUrl(imageUrl)} />
          ) : (
            //placeholder når der ikke er et billede
            <Flex vertical align="center" justify="center" gap={16} style={{ height: 530, borderRadius: 20, background: "#d9d9d9", border: "3px dashed rgba(0, 0, 0, 0.25)" }}>
              <CameraOutlined style={{ fontSize: 70, color: "rgba(0, 0, 0, 0.45)" }} />
              <Text strong style={{ fontSize: 20 }}>
                Add the image as an URL
              </Text>
            </Flex>
          )}
        </Col>
        <Col span={12}>
          <ArtistForm values={values} genres={genres} isNew={isNew} imageBroken={imageBroken} saving={saving} changed={changed} onChange={handleChange} onSave={handleSave} onCancel={handleCancel} onDelete={handleDeleteArtist} onImageUrlBlur={setImageUrl} />
        </Col>
      </Row>

      {/*koncerter. Kun ved "edit"*/}
      {!isNew && artist && (
        <Flex vertical gap={15}>
          <Title level={3} style={{ margin: 0 }}>
            Concerts
          </Title>
          <Row gutter={[25, 25]}>
            {/*kort til at tilføje en concert*/}
            <Col span={7}>
              <Link to={`/admin/artists/${id}/concerts/new`}>
                <Card hoverable style={{ height: "100%", borderRadius: 20, background: "#d9d9d9" }} styles={{ body: { height: "100%" } }}>
                  <Flex vertical align="center" justify="center" gap={16} style={{ height: "100%" }}>
                    <PlusOutlined style={{ fontSize: 43 }} />
                    <Text strong style={{ fontSize: 20 }}>
                      Add concert
                    </Text>
                  </Flex>
                </Card>
              </Link>
            </Col>
            {/*et kort pr. concert*/}
            {artist.concerts.map((concert) => (
              <Col span={7} key={concert.id}>
                <ConcertCard concert={concert} onEdit={() => navigate(`/admin/artists/${id}/concerts/${concert.id}`)} onDelete={() => handleDeleteConcert(concert.id)} />
              </Col>
            ))}
          </Row>
        </Flex>
      )}
    </Flex>
  );
}

export default ArtistPage;
