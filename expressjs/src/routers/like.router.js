import express from "express";
import {
  toggleLike,
  getLikesByRestaurant,
  getLikesByUser,
} from "../controllers/like.controller.js";

const likeRouter = express.Router();

// Route: POST /api/like
likeRouter.post("/", toggleLike);
likeRouter.get("/restaurant/:resId", getLikesByRestaurant);
likeRouter.get("/user/:userId", getLikesByUser);

export default likeRouter;
