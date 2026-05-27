const Book = require("../models/Book");

exports.createBook = async (req, res) => {
  try {
    const { title, author, description, content, bmiMin, bmiMax } = req.body;

    const book = await Book.create({
      title,
      author,
      description,
      content,
      bmiMin,
      bmiMax,
      createdBy: req.userId,
    });

    res.status(201).json(book);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getAllBooks = async (req, res) => {
  try {
    const books = await Book.find().sort({ createdAt: -1 });
    res.json(books);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getBooksByBMI = async (req, res) => {
  try {
    const { bmi } = req.query;

    const books = await Book.find({
      bmiMin: { $lte: Number(bmi) },
      bmiMax: { $gte: Number(bmi) },
    });

    res.json(books);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.deleteBook = async (req, res) => {
  try {
    await Book.findByIdAndDelete(req.params.id);
    res.json({ message: "Đã xóa sách" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};