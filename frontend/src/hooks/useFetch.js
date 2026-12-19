import { useEffect, useState } from "react";

// Henter data når komponenten vises, og igen når en af dependencies ændrer sig.
// fetchData er en funktion fra apiFacade, fx getConcerts.
// setData bruges til at opdatere data bagefter uden at hente igen.
function useFetch(fetchData, dependencies = []) {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    //ignore bliver true, hvis et nyere kald er startet (fx ny søgning), så et gammelt svar ikke overskriver det nye
    let ignore = false;

    async function load() {
      setLoading(true);
      setError(null);
      try {
        const result = await fetchData();
        if (!ignore) setData(result);
      } catch (err) {
        if (!ignore) setError(err.message);
      } finally {
        if (!ignore) setLoading(false);
      }
    }

    load();

    return () => {
      ignore = true;
    };
    // fetchData er en ny funktion ved hver render, så den må ikke stå i listen
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, dependencies);

  return { data, setData, loading, error };
}

export default useFetch;
