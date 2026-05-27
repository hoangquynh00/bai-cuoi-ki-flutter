const express = require("express");
const router = express.Router();

const auth = require("../middlewares/auth");
const noteController = require("../controllers/noteController");

// ===== LẤY DANH SÁCH GHI CHÚ =====
router.get("/", auth, noteController.getMyNotes);

// ===== THÊM GHI CHÚ =====
router.post("/", auth, noteController.createNote);

// ===== SỬA GHI CHÚ =====
router.put("/:id", auth, noteController.updateNote);

// ===== XÓA GHI CHÚ =====
router.delete("/:id", auth, noteController.deleteNote);

module.exports = router;