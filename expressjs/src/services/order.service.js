// Nếu bạn dùng Sequelize: import OrderModel từ file model của bạn
// import { OrderModel } from "../models/order.model.js";

export const orderService = {
  createOrderData: async (orderData) => {
    // Logic lưu vào DB bằng Sequelize:
    // const newOrder = await OrderModel.create(orderData);

    // Tạm thời return mốc data để test nếu bạn chưa pull Model:
    console.log("Dữ liệu nhận được để lưu DB:", orderData);
    return orderData;
  },
};
