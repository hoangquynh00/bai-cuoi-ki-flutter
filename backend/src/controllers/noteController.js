const Note = require("../models/Note");

// Lấy tất cả ghi chú của user
exports.getMyNotes = async (req, res) => {
  try {
    const notes = await Note.find({ user: req.userId })
      .sort({ createdAt: -1 });

    res.json(notes);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

// Thêm ghi chú
exports.createNote = async (req, res) => {
  try {
    const { text } = req.body;

    const note = await Note.create({
      user: req.userId,
      text,
    });

    res.status(201).json(note);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

// Sửa ghi chú
exports.updateNote = async (req, res) => {
  try {
    const { text } = req.body;

    const note = await Note.findOneAndUpdate(
      { _id: req.params.id, user: req.userId },
      { text },
      { new: true }
    );

    res.json(note);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

// Xóa ghi chú
exports.deleteNote = async (req, res) => {
  try {
    await Note.findOneAndDelete({
      _id: req.params.id,
      user: req.userId,
    });

    res.json({ message: "Đã xóa ghi chú" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};