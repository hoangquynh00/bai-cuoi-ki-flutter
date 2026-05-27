const express = require("express");
const router = express.Router();

const auth = require("../middlewares/auth");

const {
  getTodayWater,
  updateTodayWater,
} = require("../controllers/waterController");

router.get("/today", auth, getTodayWater);
router.put("/today", auth, updateTodayWater);

module.exports = router;