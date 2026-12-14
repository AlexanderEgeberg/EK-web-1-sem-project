const API_URL = "http://localhost:3000";

async function login(email) {
  const response = await fetch(`${API_URL}/guests?email=${email}`);

  if (!response.ok) {
    throw new Error("No existing user with this eamail");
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
  localStorage.setItem("userId", data.id);
  if (!response.ok) {
    throw new Error(typeof data.message === "string" ? data.message : "Could not create user");
  }
  return data;
}

export { login, createUser };
