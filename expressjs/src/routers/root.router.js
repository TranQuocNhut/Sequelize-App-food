import express from "express";
import articleRouter from "./article.router.js";
import orderRouter from "./order.router.js";
import likeRouter from "./like.router.js";

const rootRouter = express.Router();

rootRouter.use("/article", articleRouter);
rootRouter.use("/order", orderRouter);
rootRouter.use("/like", likeRouter);

export default rootRouter;
