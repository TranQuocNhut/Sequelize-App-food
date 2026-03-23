import express from "express";
import rootRouter from "./src/routers/root.router.js";

const app = express();

app.use(express.json());

app.get("", (req, response, next) => {
  response.json("Hello world");
});

app.use("/api", rootRouter);

const PORT = 3069;
app.listen(PORT, () => {
  console.log(`Server online at port: ${PORT}`);
});

// js Version cu: common-js
// const express = required("express")

// ES6: Phien ban nang cap rat rat nhieu cua js

// js Version moi: es-module
// import express from "express"

// npx prisma db pull: keo database vao code va tao ra model
// npx prisma generate: tao ra object CLIENT de su dung trong code (de dev)
