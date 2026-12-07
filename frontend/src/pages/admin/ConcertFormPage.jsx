import { useParams } from "react-router";

function ConcertFormPage() {
  const { id, concertId } = useParams();

  if (!concertId) {
    return <h1>New concert for artist {id}</h1>;
  }

  return <h1>Edit concert {concertId} for artist {id}</h1>;
}

export default ConcertFormPage;
