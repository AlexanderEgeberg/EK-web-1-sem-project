//"2026-07-03T18:00:00" -> "Friday"
export function getWeekday(date) {
  return new Date(date).toLocaleDateString("en-GB", { weekday: "long" });
}

//"2026-07-03T18:00:00" -> "Friday 3/7"
export function getDay(date) {
  const day = new Date(date);
  return `${getWeekday(date)} ${day.getDate()}/${day.getMonth() + 1}`;
}

//"2026-07-03T18:00:00" -> "18:00"
export function getTime(date) {
  return new Date(date).toLocaleTimeString("en-GB", {
    hour: "2-digit",
    minute: "2-digit",
  });
}
