const express = require('express');
const router = express.Router();
const Grade = require('../models/Grade');
const { protect } = require('../middleware/auth');
const { body, validationResult } = require('express-validator');

// Get all grades for current student
router.get('/', protect, async (req, res) => {
  try {
    const { category, semester, year } = req.query;
    
    let query = { student: req.user._id };
    if (category) query.category = category;
    if (semester) query.semester = semester;
    if (year) query.year = year;

    const grades = await Grade.find(query).sort({ createdAt: -1 });

    res.status(200).json({
      success: true,
      count: grades.length,
      grades
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Get single grade
router.get('/:id', protect, async (req, res) => {
  try {
    const grade = await Grade.findOne({
      _id: req.params.id,
      student: req.user._id
    });

    if (!grade) {
      return res.status(404).json({
        success: false,
        message: 'Grade not found'
      });
    }

    res.status(200).json({
      success: true,
      grade
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Create new grade
router.post('/', protect, [
  body('subjectName').notEmpty().withMessage('Subject name is required'),
  body('score').isFloat({ min: 0, max: 20 }).withMessage('Score must be between 0 and 20'),
  body('semester').isIn(['1', '2']).withMessage('Semester must be 1 or 2'),
  body('year').notEmpty().withMessage('Year is required'),
  body('category').isIn(['Lycée', 'Université']).withMessage('Category must be Lycée or Université')
], async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }

    const gradeData = {
      ...req.body,
      student: req.user._id
    };

    const grade = await Grade.create(gradeData);

    // Update student statistics
    const allGrades = await Grade.find({ student: req.user._id });
    const totalScore = allGrades.reduce((sum, g) => sum + g.score, 0);
    const averageScore = totalScore / allGrades.length;
    const gpaValue = (averageScore / 20) * 4;

    const Student = require('../models/Student');
    await Student.findByIdAndUpdate(req.user._id, {
      gpa: gpaValue,
      academicScore: averageScore
    });

    // Create notification
    const Notification = require('../models/Notification');
    await Notification.create({
      student: req.user._id,
      title: 'New Grade Posted',
      message: `Your grade for ${grade.subjectName} has been posted: ${grade.score}/20`,
      type: 'grade',
      icon: 'grade'
    });

    res.status(201).json({
      success: true,
      grade
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Update grade
router.put('/:id', protect, async (req, res) => {
  try {
    let grade = await Grade.findOne({
      _id: req.params.id,
      student: req.user._id
    });

    if (!grade) {
      return res.status(404).json({
        success: false,
        message: 'Grade not found'
      });
    }

    grade = await Grade.findByIdAndUpdate(
      req.params.id,
      req.body,
      { new: true, runValidators: true }
    );

    res.status(200).json({
      success: true,
      grade
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Delete grade
router.delete('/:id', protect, async (req, res) => {
  try {
    const grade = await Grade.findOne({
      _id: req.params.id,
      student: req.user._id
    });

    if (!grade) {
      return res.status(404).json({
        success: false,
        message: 'Grade not found'
      });
    }

    await grade.deleteOne();

    res.status(200).json({
      success: true,
      message: 'Grade deleted successfully'
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

// Get grades by category
router.get('/category/:category', protect, async (req, res) => {
  try {
    const grades = await Grade.find({
      student: req.user._id,
      category: req.params.category
    }).sort({ createdAt: -1 });

    res.status(200).json({
      success: true,
      count: grades.length,
      grades
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

module.exports = router;
