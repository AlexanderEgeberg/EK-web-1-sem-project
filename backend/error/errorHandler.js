/**
 * Handles error formats:
 * throw new HTTPError(statusCode, code, message)
 * if error is a Zod validation send 400 code and ZodError as a tree structure
 * default to a 500 (internal server error) if none of the above
 */

export default function (err, req, res, next) {
  console.error(err.stack);

  let statusCode = err.statusCode || 500;
  let message = err.message || "Something went wrong";
  let error = err.error || "Internal server error";

  if (err.name === "ZodError") {
    statusCode = 400;
    message = err.issues;
  }

  if (statusCode === 404) {
    error = "Not found";
  } else if (statusCode === 400) {
    error = "Bad request";
  } else if (statusCode === 409) {
    error = "Conflict";
  }

  res.status(statusCode).json({
    statusCode: statusCode,
    error: error,
    message: message,
  });
}
