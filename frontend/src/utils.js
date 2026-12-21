//"2026-07-03T18:00:00" -> "fredag 3/7"
export function getDay(date) {
  const day = new Date(date);
  const weekday = day.toLocaleDateString("da-DK", { weekday: "long" });
  return `${weekday} ${day.getDate()}/${day.getMonth() + 1}`;
}

//"2026-07-03T18:00:00" -> "18:00"
export function getTime(date) {
  return new Date(date).toLocaleTimeString("da-DK", {
    hour: "2-digit",
    minute: "2-digit",
  });
}
