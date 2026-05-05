//  express backend 만들기
const express = require("express");

const app = express();

app.get("/", (req, res) => {
  res.send("Hello World in Docker!🐳");
});

app.listen(8080, () => console.log("Server is running on port 8080🐳"));
