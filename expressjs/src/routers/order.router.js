import express from "express";
import { createOrder } from "../controllers/order.controller.js";

const orderRouter = express.Router();

// Route: POST /api/order/
orderRouter.post("/", createOrder);

export default orderRouter;
