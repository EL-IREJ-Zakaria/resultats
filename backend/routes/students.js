const express = require('express');
const router = express.Router();
const Student = require('../models/Student');
const { protect } = require('../middleware/auth');
const { refreshStudentAcademicStats } = require('../services/statisticsService');

// Get current student profile
router.get('/me', protect, async (req, res) => {
  try {
    const student = await Student.findById(req.user._id);
    res.status(200).json({
      success: true,
      student
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Update student profile
router.put('/me', protect, async (req, res) => {
  try {
    const { fullName, academicLevel, gpa, academicScore, progressPercentage } = req.body;

    const student = await Student.findByIdAndUpdate(
      req.user._id,
      { fullName, academicLevel, gpa, academicScore, progressPercentage },
      { new: true, runValidators: true }
    );

    res.status(200).json({
      success: true,
      student
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Get student statistics
router.get('/me/statistics', protect, async (req, res) => {
  try {
    const results = await refreshStudentAcademicStats(req.user._id);

    res.status(200).json({
      success: true,
      statistics: results
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

module.exports = router;
