const mongoose = require("mongoose");

const waterRecordSchema = new mongoose.Schema(
  {
    user: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },
    date: {
      type: String,
      required: true,
    },
    cups: {
      type: [Boolean],
      default: [false, false, false, false, false, false, false, false],
    },
  },
  { timestamps: true }
);

module.exports = mongoose.model("WaterRecord", waterRecordSchema);