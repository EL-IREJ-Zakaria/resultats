const express = require('express');
const router = express.Router();
const Grade = require('../models/Grade');
const Notification = require('../models/Notification');
const { protect } = require('../middleware/auth');
const { body, validationResult } = require('express-validator');
const { serializeGrade } = require('../utils/resultsCalculator');
const {
  buildGradeQuery,
  getStudentResults,
  refreshStudentAcademicStats
} = require('../services/statisticsService');

const gradeValidators = [
  body('subjectName').notEmpty().withMessage('Subject name is required'),
  body('score').isFloat({ min: 0 }).withMessage('Score must be a positive number'),
  body('maxScore').optional().isFloat({ min: 1 }).withMessage('Max score must be greater than 0'),
  body('coefficient').optional().isFloat({ min: 0.1 }).withMessage('Coefficient must be greater than 0'),
  body('semester').isIn(['1', '2']).withMessage('Semester must be 1 or 2'),
  body('year').notEmpty().withMessage('Year is required'),
  body('category').isIn(['Lycée', 'Université']).withMessage('Category must be Lycée or Université')
];

const updateGradeValidators = [
  body('subjectName').optional().notEmpty().withMessage('Subject name cannot be empty'),
  body('score').optional().isFloat({ min: 0 }).withMessage('Score must be a positive number'),
  body('maxScore').optional().isFloat({ min: 1 }).withMessage('Max score must be greater than 0'),
  body('coefficient').optional().isFloat({ min: 0.1 }).withMessage('Coefficient must be greater than 0'),
  body('semester').optional().isIn(['1', '2']).withMessage('Semester must be 1 or 2'),
  body('year').optional().notEmpty().withMessage('Year cannot be empty'),
  body('category').optional().isIn(['Lycée', 'Université']).withMessage('Category must be Lycée or Université')
];

const hasScoreAboveMax = (payload, existingGrade = {}) => {
  const score = Number(payload.score ?? existingGrade.score);
  const maxScore = Number(payload.maxScore ?? existingGrade.maxScore ?? 20);
  return Number.isFinite(score) && Number.isFinite(maxScore) && score > maxScore;
};

const pickFilters = (query) => ({
  category: query.category,
  semester: query.semester,
  year: query.year,
  passingScore: query.passingScore
});

router.get('/', protect, async (req, res) => {
  try {
    const filters = pickFilters(req.query);
    const grades = await Grade.find(buildGradeQuery(req.user._id, filters)).sort({
      date: -1,
      createdAt: -1
    });
    const summary = await getStudentResults(req.user._id, filters);

    res.status(200).json({
      success: true,
      count: grades.length,
      grades: grades.map(serializeGrade),
      summary
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

router.get('/category/:category', protect, async (req, res) => {
  try {
    const filters = {
      category: req.params.category,
      passingScore: req.query.passingScore
    };
    const grades = await Grade.find(buildGradeQuery(req.user._id, filters)).sort({
      date: -1,
      createdAt: -1
    });
    const summary = await getStudentResults(req.user._id, filters);

    res.status(200).json({
      success: true,
      count: grades.length,
      grades: grades.map(serializeGrade),
      summary
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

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
      grade: serializeGrade(grade)
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

router.post('/', protect, gradeValidators, async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }

    if (hasScoreAboveMax(req.body)) {
      return res.status(400).json({
        success: false,
        message: 'Score cannot be greater than max score'
      });
    }

    const grade = await Grade.create({
      ...req.body,
      student: req.user._id
    });
    const summary = await refreshStudentAcademicStats(req.user._id);

    await Notification.create({
      student: req.user._id,
      title: 'New Grade Posted',
      message: `Your grade for ${grade.subjectName} has been posted: ${grade.score}/${grade.maxScore}`,
      type: 'grade',
      icon: 'grade'
    });

    res.status(201).json({
      success: true,
      grade: serializeGrade(grade),
      summary
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

router.put('/:id', protect, updateGradeValidators, async (req, res) => {
  try {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }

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

    if (hasScoreAboveMax(req.body, grade)) {
      return res.status(400).json({
        success: false,
        message: 'Score cannot be greater than max score'
      });
    }

    Object.assign(grade, req.body);
    await grade.save();
    const summary = await refreshStudentAcademicStats(req.user._id);

    res.status(200).json({
      success: true,
      grade: serializeGrade(grade),
      summary
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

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
    const summary = await refreshStudentAcademicStats(req.user._id);

    res.status(200).json({
      success: true,
      message: 'Grade deleted successfully',
      summary
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

module.exports = router;
