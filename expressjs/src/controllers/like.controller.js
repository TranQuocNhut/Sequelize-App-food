import { likeService } from "../services/like.service.js";

export const toggleLike = async (req, res) => {
  try {
    const { userId, resId } = req.body;

    // Kiểm tra dữ liệu đầu vào
    if (!userId || !resId) {
      return res.status(400).json({ message: "Thiếu userId hoặc resId" });
    }

    const result = await likeService.handleLike(userId, resId);

    res.status(200).json({
      message: result.message,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      message: "Đã xảy ra lỗi khi xử lý Like",
      error: error.message,
    });
  }
};

export const getLikesByRestaurant = async (req, res) => {
  try {
    // Lấy resId từ URL parameter
    const { resId } = req.params;

    const likes = await likeService.getLikesByResId(resId);

    res.status(200).json({
      message: `Lấy danh sách lượt thích của nhà hàng ${resId} thành công!`,
      data: likes,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      message: "Lỗi khi lấy danh sách lượt thích theo nhà hàng",
      error: error.message,
    });
  }
};

export const getLikesByUser = async (req, res) => {
  try {
    // Lấy userId từ URL parameter
    const { userId } = req.params;

    const likes = await likeService.getLikesByUserId(userId);

    res.status(200).json({
      message: `Lấy danh sách các nhà hàng mà user ${userId} đã thích thành công!`,
      data: likes,
    });
  } catch (error) {
    console.log(error);
    res.status(500).json({
      message: "Lỗi khi lấy danh sách lượt thích theo user",
      error: error.message,
    });
  }
};
