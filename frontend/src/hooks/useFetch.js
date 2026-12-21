import { useCallback, useEffect, useState } from "react";

function useFetch(fetchData, dependencies = []) {
  const [data, setData] = useState(null);
  const [error, setError] = useState(null);
  const [loading, setLoading] = useState(true);

  // eslint-disable-next-line react-hooks/exhaustive-deps, react-hooks/use-memo
  const getData = useCallback(fetchData, dependencies);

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

  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect
    refetch();
  }, [refetch]);

  return { data, setData, loading, error, refetch };
}

export default useFetch;
