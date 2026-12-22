import { useCallback, useEffect, useState } from "react";

function useFetch(fetchData, dependencies = []) {
  const [data, setData] = useState(null);
  const [error, setError] = useState(null);
  const [loading, setLoading] = useState(true);

  // eslint-disable-next-line react-hooks/exhaustive-deps, react-hooks/use-memo
  const getData = useCallback(fetchData, dependencies);

  // useCallback bliver brugt til at kigge på dependencies og kalde fetch igen hvis dependencies ændrer sig
  const refetch = useCallback(async () => {
    setLoading(true);
    try {
      setData(await getData());
      setError(null);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  }, [getData]);

  // det her gør at hvis man kalder refetch() så fetcher man samme endpoint igen. I stedet for at skulle reload siden.
  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect
    refetch();
  }, [refetch]);

  return { data, setData, loading, error, refetch };
}

export default useFetch;
