const express = require('express');
const router = express.Router();
const Student = require('../models/Student');
const { protect } = require('../middleware/auth');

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
    const { fullName, academicLevel, gpa, academicScore } = req.body;

    const student = await Student.findByIdAndUpdate(
      req.user._id,
      { fullName, academicLevel, gpa, academicScore },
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
    const Grade = require('../models/Grade');
    
    const grades = await Grade.find({ student: req.user._id });
    
    const totalScore = grades.reduce((sum, grade) => sum + grade.score, 0);
    const averageScore = grades.length > 0 ? totalScore / grades.length : 0;
    
    const gpaValue = (averageScore / 20) * 4;

    await Student.findByIdAndUpdate(req.user._id, {
      gpa: gpaValue,
      academicScore: averageScore
    });

    res.status(200).json({
      success: true,
      statistics: {
        totalGrades: grades.length,
        averageScore,
        gpa: gpaValue,
        grades
      }
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

module.exports = router;
