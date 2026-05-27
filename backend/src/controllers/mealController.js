const Meal = require("../models/Meal");

exports.createMeal = async (req, res) => {
  try {
    const { name, description, bmiMin, bmiMax } = req.body;

    const meal = await Meal.create({
      name,
      description,
      bmiMin,
      bmiMax,
      createdBy: req.userId,
    });

    res.status(201).json(meal);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getAllMeals = async (req, res) => {
  try {
    const meals = await Meal.find().sort({ createdAt: -1 });
    res.json(meals);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.getMealsByBMI = async (req, res) => {
  try {
    const { bmi } = req.query;

    const meals = await Meal.find({
      bmiMin: { $lte: Number(bmi) },
      bmiMax: { $gte: Number(bmi) },
    });

    res.json(meals);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.deleteMeal = async (req, res) => {
  try {
    await Meal.findByIdAndDelete(req.params.id);
    res.json({ message: "Đã xóa món" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};