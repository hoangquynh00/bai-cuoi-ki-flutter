const User = require("../models/User");

module.exports = async function admin(req, res, next) {
  try {
    const user = await User.findById(req.userId);

    if (!user || user.role !== "admin") {
      return res.status(403).json({ message: "Bạn không có quyền admin." });
    }

    next();
  } catch (err) {
    return res.status(500).json({ message: "Lỗi kiểm tra quyền admin." });
  }
};