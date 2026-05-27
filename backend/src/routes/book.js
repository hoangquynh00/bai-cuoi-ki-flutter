const express = require("express");
const router = express.Router();

const auth = require("../middlewares/auth");
const admin = require("../middlewares/admin");

const {
  createBook,
  getAllBooks,
  getBooksByBMI,
  deleteBook,
} = require("../controllers/bookController");

router.post("/", auth, admin, createBook);
router.get("/all", auth, admin, getAllBooks);
router.get("/", getBooksByBMI);
router.delete("/:id", auth, admin, deleteBook);

module.exports = router;