import { orderService } from "../services/order.service.js";

export const createOrder = async (req, res) => {
  try {
    // Lấy thông tin đặt món từ body do client gửi lên
    const { user_id, food_id, amount, code } = req.body;

    // Gọi service xử lý logic lưu vào DB
    const newOrder = await orderService.createOrderData({
      user_id,
      food_id,
      amount,
      code,
    });

    res.status(201).json({
      message: "Đặt món thành công!",
      data: newOrder,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      message: "Đã xảy ra lỗi khi đặt món",
      error: error.message,
    });
  }
};
