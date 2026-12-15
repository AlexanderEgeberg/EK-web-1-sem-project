import { Input, Alert, Button, Row, Col, Flex, Card } from "antd";
import { PlusOutlined, EditOutlined } from "@ant-design/icons";
import img from "./../../assets/pexels-photo-by-lisa-fotios.png";
import { Link, useSearchParams } from "react-router";
import { useState, useEffect } from "react";
import { getArtists } from "../apiFacade.js";

const PAGE_SIZE = 11; // 11 artister + "Add artist"-kortet = 12 kort vises

function ArtistsPage() {
  const [artists, setArtists] = useState([]);

  //søgeteksten gemmes i url'en (?search=...), så den bliver der ved genindlæsning
  const [searchParams, setSearchParams] = useSearchParams();
  const search = searchParams.get("search") || "";

  //om der er flere artister at hente med "Load more"
  const [hasMore, setHasMore] = useState(true);

  //status mens data hentes, og fejl hvis backenden ikke svarer
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  //henter første side af artister når siden åbner, og igen hver gang søgningen ændrer sig
  useEffect(() => {
    async function loadArtists() {
      setLoading(true);
      setError(null);
      try {
        const data = await getArtists(search, PAGE_SIZE, 0);
        setArtists(data);
        setHasMore(data.length === PAGE_SIZE);
      } catch (error) {
        setError(error.message);
      } finally {
        setLoading(false);
      }
    }
    loadArtists();
  }, [search]);

  //henter næste side og lægger den efter de artister vi allerede har
  async function handleLoadMore() {
    try {
      //offset = antal artister vi allerede har, så backenden springer dem over
      const offset = artists.length;
      const data = await getArtists(search, PAGE_SIZE, offset);

      //spread (...) pakker begge lister ud, så de nye artister lægges efter dem vi allerede har
      setArtists([...artists, ...data]);
      setHasMore(data.length === PAGE_SIZE);
    } catch (error) {
      setError(error.message);
    }
  }

  return (
    <>
      <h1>Artists</h1>

      {/*søgefelt - controlled component, værdien kommer fra url'en*/}
      <Input.Search placeholder="Search artists" allowClear value={search} onChange={(e) => setSearchParams({ search: e.target.value })} style={{ maxWidth: 360 }} />

      {loading && <p>Loading...</p>}
      {error && <Alert title={error} type="error" />}

      <Row gutter={[16, 16]} style={{ marginTop: 24 }}>
        {/*første kort: opret ny artist*/}
        <Col span={8}>
          <Link to="/admin/artists/new">
            <Card hoverable style={{ height: "100%" }} styles={{ body: { height: "100%" } }}>
              <Flex vertical align="center" justify="center" gap="small" style={{ height: "100%" }}>
                <PlusOutlined style={{ fontSize: 32 }} />
                <p>Add artist</p>
              </Flex>
            </Card>
          </Link>
        </Col>

        {/*et kort pr. artist med billede, navn og rediger-knap*/}
        {artists.map((artist) => (
          <Col key={artist.id} span={8}>
            <Card hoverable styles={{ body: { padding: "10px 12px" } }} cover={<img draggable={false} alt={artist.name} src={img} style={{ height: 200, objectFit: "cover" }} />}>
              <Flex justify="space-between" align="center">
                <Card.Meta title={artist.name} />
                <Link to={`/admin/artists/${artist.id}`}>
                  <Button shape="circle" icon={<EditOutlined />} />
                </Link>
              </Flex>
            </Card>
          </Col>
        ))}
      </Row>

      {/*vises kun hvis der er flere artister at hente*/}
      {hasMore && !loading && (
        <Flex justify="center" style={{ marginTop: 24 }}>
          <Button type="primary" onClick={handleLoadMore} style={{ marginTop: 24 }}>
            Load more
          </Button>
        </Flex>
      )}
    </>
  );
}

export default ArtistsPage;
