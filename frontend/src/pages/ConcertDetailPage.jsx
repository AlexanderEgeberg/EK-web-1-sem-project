import { useParams } from "react-router";

function ConcertDetailPage() {
  const { id } = useParams();
  return <h1>Concert {id}</h1>;
}

export default ConcertDetailPage;
