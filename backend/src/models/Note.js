const mongoose = require("mongoose");

const noteSchema = new mongoose.Schema(
  {
    // user tạo ghi chú
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    // nội dung ghi chú
    text: {
      type: String,
      required: true,
    },
  },
  {
    timestamps: true, // tự có createdAt, updatedAt
  }
);

module.exports = mongoose.model("Note", noteSchema);