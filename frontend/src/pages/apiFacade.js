const API_URL = "http://localhost:3000";

async function login(email) {
  const response = await fetch(`${API_URL}/guests?email=${email}`);

  if (!response.ok) {
    throw new Error("No existing user with this email");
  }

  const data = await response.json();
  localStorage.setItem("userId", data.id);
  return data;
}

async function createUser(guest) {
  const response = await fetch(`${API_URL}/guests`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(guest),
  });

  const data = await response.json();

  if (!response.ok) {
    throw new Error(typeof data.message === "string" ? data.message : "Could not create user");
  }
  localStorage.setItem("userId", data.id);
  return data;
}
//udkommenteret for at benytte search via backenden
// async function getArtists(search = "") {
//   const response = await fetch(`${API_URL}/artists?search=${search}`);

//   if (!response.ok) {
//     throw new Error("Problem fetching artists");
//   }

//   return response.json();
// }

async function getArtists(search = "", limit = 11, offset = 0) {
  const response = await fetch(`${API_URL}/artists?search=${search}&limit=${limit}&offset=${offset}`);

  if (!response.ok) {
    throw new Error("Problem fetching artists");
  }

  return response.json();
}

//henter én artist med genrer og koncerter
async function getArtist(id) {
  const response = await fetch(`${API_URL}/artists/${id}`);

  if (!response.ok) {
    throw new Error("Problem fetching artist");
  }

  return response.json();
}

//opretter en artist (name, country, bio)
async function createArtist(artist) {
  const response = await fetch(`${API_URL}/artists`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(artist),
  });

  if (!response.ok) {
    throw new Error("Could not create artist");
  }

  return response.json();
}

//opdaterer en artist (name, country, bio)
async function updateArtist(id, artist) {
  const response = await fetch(`${API_URL}/artists/${id}`, {
    method: "PUT",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(artist),
  });

  if (!response.ok) {
    throw new Error("Could not update artist");
  }

  return response.json();
}

async function deleteArtist(id) {
  const response = await fetch(`${API_URL}/artists/${id}`, { method: "DELETE" });

  if (!response.ok) {
    throw new Error("Could not delete artist");
  }
}

async function addGenreToArtist(artistId, genreId) {
  const response = await fetch(`${API_URL}/artists/${artistId}/genres/${genreId}`, { method: "PUT" });

  if (!response.ok) {
    throw new Error("Could not add genre");
  }
}

async function removeGenreFromArtist(artistId, genreId) {
  const response = await fetch(`${API_URL}/artists/${artistId}/genres/${genreId}`, { method: "DELETE" });

  if (!response.ok) {
    throw new Error("Could not remove genre");
  }
}

async function getGenres() {
  const response = await fetch(`${API_URL}/genres`);

  if (!response.ok) {
    throw new Error("Problem fetching genres");
  }

  return response.json();
}

async function getStages() {
  const response = await fetch(`${API_URL}/stages`);

  if (!response.ok) {
    throw new Error("Problem fetching stages");
  }

  return response.json();
}

async function getConcert(id) {
  const response = await fetch(`${API_URL}/concerts/${id}`);

  if (!response.ok) {
    throw new Error("Problem fetching concert");
  }

  return response.json();
}

//opretter en koncert (artist_id, stage_id, starts_at, ends_at)
async function createConcert(concert) {
  const response = await fetch(`${API_URL}/concerts`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(concert),
  });

  if (!response.ok) {
    throw new Error("Could not create concert");
  }

  return response.json();
}

//opdaterer en koncert (artist_id, stage_id, starts_at, ends_at)
async function updateConcert(id, concert) {
  const response = await fetch(`${API_URL}/concerts/${id}`, {
    method: "PUT",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(concert),
  });

  if (!response.ok) {
    throw new Error("Could not update concert");
  }

  return response.json();
}

async function deleteConcert(id) {
  const response = await fetch(`${API_URL}/concerts/${id}`, { method: "DELETE" });

  if (!response.ok) {
    throw new Error("Could not delete concert");
  }
}

//henter koncerter med artist, scene og genrer. search filtrerer på artistens navn, date (YYYY-MM-DD) på dagen
async function getConcerts(search = "", date = null, limit = 6, offset = 0) {
  const params = new URLSearchParams({ search, limit, offset });

  if (date) {
    params.set("date", date);
  }

  const response = await fetch(`${API_URL}/concerts?${params}`);

  if (!response.ok) {
    throw new Error("Problem fetching concerts");
  }

  return response.json();
}

//henter gæstens program (de koncerter gæsten har tilføjet)
async function getProgram(guestId) {
  const response = await fetch(`${API_URL}/guests/${guestId}/program`);

  if (!response.ok) {
    throw new Error("Problem fetching program");
  }

  return response.json();
}

//tilføjer en koncert til programmet. Backenden afviser fx overlap, så dens besked sendes videre
async function addToProgram(guestId, concertId) {
  const response = await fetch(`${API_URL}/guests/${guestId}/program/${concertId}`, { method: "PUT" });

  if (!response.ok) {
    const data = await response.json();
    throw new Error(typeof data.message === "string" ? data.message : "Could not add concert");
  }
}

async function removeFromProgram(guestId, concertId) {
  const response = await fetch(`${API_URL}/guests/${guestId}/program/${concertId}`, { method: "DELETE" });

  if (!response.ok) {
    throw new Error("Could not remove concert");
  }
}

export {
  login,
  createUser,
  getArtists,
  getArtist,
  createArtist,
  updateArtist,
  deleteArtist,
  addGenreToArtist,
  removeGenreFromArtist,
  getGenres,
  getStages,
  getConcert,
  createConcert,
  updateConcert,
  deleteConcert,
  getConcerts,
  getProgram,
  addToProgram,
  removeFromProgram,
};
