const express = require("express");
const router = express.Router();

const auth = require("../middlewares/auth");
const admin = require("../middlewares/admin");

const {
  createMeal,
  getAllMeals,
  getMealsByBMI,
  deleteMeal,
} = require("../controllers/mealController");

router.post("/", auth, admin, createMeal);
router.get("/all", auth, admin, getAllMeals);
router.get("/", getMealsByBMI);
router.delete("/:id", auth, admin, deleteMeal);

module.exports = router;