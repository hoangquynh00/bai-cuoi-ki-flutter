const WaterRecord = require("../models/WaterRecord");

const getToday = () => {
  return new Date().toISOString().slice(0, 10);
};

exports.getTodayWater = async (req, res) => {
  try {
    const today = getToday();

    let record = await WaterRecord.findOne({
      user: req.userId,
      date: today,
    });

    if (!record) {
      record = await WaterRecord.create({
        user: req.userId,
        date: today,
        cups: [false, false, false, false, false, false, false, false],
      });
    }

    res.json(record);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};

exports.updateTodayWater = async (req, res) => {
  try {
    const today = getToday();
    const { cups } = req.body;

    const record = await WaterRecord.findOneAndUpdate(
      {
        user: req.userId,
        date: today,
      },
      {
        cups,
      },
      {
        new: true,
        upsert: true,
      }
    );

    res.json(record);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
};