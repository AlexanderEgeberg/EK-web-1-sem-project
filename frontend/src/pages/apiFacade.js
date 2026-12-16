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

export { login, createUser, getArtists };
