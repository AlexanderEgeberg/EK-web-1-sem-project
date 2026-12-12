import { Button, Result } from "antd";
import { Link } from "react-router";

function NotFoundPage() {
  return (
    <Result
      status="404"
      title="404"
      subTitle="Sorry, the page you are looking for does not exist."
      extra={
        <Link to="/concerts">
          <Button type="primary">Back to concerts</Button>
        </Link>
      }
    />
  );
}

export default NotFoundPage;
