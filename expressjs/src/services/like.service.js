export const likeService = {
  handleLike: async (userId, resId) => {
    // 1. Tìm xem user này đã like nhà hàng này chưa
    /* nếu dùng Sequelize
    const existingLike = await LikeResModel.findOne({
      where: { userId, resId }
    });
    */

    // Giả lập check DB
    const existingLike = null;

    if (existingLike) {
      // 2. Nếu đã like rồi -> Xóa (Unlike)
      /* CODE THỰC TẾ:
      await existingLike.destroy();
      */
      return { message: "Đã Bỏ thích (Unlike) nhà hàng thành công!" };
    } else {
      // 3. Nếu chưa like -> Thêm mới (Like)
      /* CODE THỰC TẾ:
      await LikeResModel.create({ userId, resId });
      */
      return { message: "Đã Thích (Like) nhà hàng thành công!" };
    }
  },
  getLikesByResId: async (resId) => {
    /* nếu dùng Sequelize
    const likes = await LikeResModel.findAll({
      where: { resId: resId }
    });
    return likes;
    */

    // Mock data để test luồng trước khi kéo DB:
    console.log(`Đang tìm các user thích nhà hàng có ID: ${resId}`);
    return [
      { userId: 1, resId: resId, dateLike: new Date() },
      { userId: 2, resId: resId, dateLike: new Date() },
    ];
  },

  getLikesByUserId: async (userId) => {
    /* nếu dùng Sequelize
    const likes = await LikeResModel.findAll({
      where: { userId: userId }
    });
    return likes;
    */

    // Mock data để test luồng:
    console.log(`Đang tìm các nhà hàng được user ID: ${userId} thích`);
    return [
      { userId: userId, resId: 3, dateLike: new Date() },
      { userId: userId, resId: 5, dateLike: new Date() },
    ];
  },
};
