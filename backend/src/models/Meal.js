const mongoose = require("mongoose");

const mealSchema = new mongoose.Schema(
  {
    name: String,
    description: String,

    bmiMin: Number,
    bmiMax: Number,

    createdBy: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
    },
  },
  { timestamps: true }
);

module.exports = mongoose.model("Meal", mealSchema);