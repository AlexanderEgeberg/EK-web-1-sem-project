const API_URL = "http://localhost:3000";

async function login(email) {
  const response = await fetch(`${API_URL}/guests?email=${email}`);

  if (!response.ok) {
    throw new Error("Der findes ingen gæst med den email.");
  }

  const guest = await response.json();
  localStorage.setItem("userId", guest.id);
  return guest;
}

export { login };
