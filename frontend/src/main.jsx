import { ConfigProvider } from "antd";
import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import "./index.css";
import App from "./App.jsx";

const theme = {
  components: {
    Layout: {
      bodyBg: "#ffff", // baggrund bag sidens indhold
      footerBg: "#f5f0ff", // baggrund i footeren
      headerBg: "#ffffff", // baggrund i headeren
    },
  },
};

createRoot(document.getElementById("root")).render(
  <StrictMode>
    <ConfigProvider theme={theme}>
      <App />
    </ConfigProvider>
  </StrictMode>,
);
