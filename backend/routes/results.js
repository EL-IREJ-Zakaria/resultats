const express = require('express');
const router = express.Router();
const { body, validationResult } = require('express-validator');
const { protect } = require('../middleware/auth');
const { calculateResults } = require('../utils/resultsCalculator');
const { getStudentResults, refreshStudentAcademicStats } = require('../services/statisticsService');

const calculateValidators = [
  body('grades').isArray({ min: 1 }).withMessage('Grades must be a non-empty array'),
  body('grades.*.score').isFloat({ min: 0 }).withMessage('Each score must be a positive number'),
  body('grades.*.maxScore').optional().isFloat({ min: 1 }).withMessage('Max score must be greater than 0'),
  body('grades.*.coefficient').optional().isFloat({ min: 0.1 }).withMessage('Coefficient must be greater than 0'),
  body('passingScore').optional().isFloat({ min: 0, max: 20 }).withMessage('Passing score must be between 0 and 20')
];

const rejectScoresAboveMax = (grades) => {
  const invalidGrade = grades.find((grade) => {
    const score = Number(grade.score);
    const maxScore = Number(grade.maxScore || 20);
    return Number.isFinite(score) && Number.isFinite(maxScore) && score > maxScore;
  });

  if (!invalidGrade) return null;
  return `${invalidGrade.subjectName || 'A grade'} has a score greater than its max score`;
};

router.post('/calculate', calculateValidators, (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ success: false, errors: errors.array() });
  }

  const scoreError = rejectScoresAboveMax(req.body.grades);
  if (scoreError) {
    return res.status(400).json({ success: false, message: scoreError });
  }

  const results = calculateResults(req.body.grades, {
    passingScore: req.body.passingScore
  });

  res.status(200).json({
    success: true,
    results
  });
});

router.get('/me', protect, async (req, res) => {
  try {
    const results = await getStudentResults(req.user._id, req.query);

    res.status(200).json({
      success: true,
      results
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

router.put('/me/recalculate', protect, async (req, res) => {
  try {
    const results = await refreshStudentAcademicStats(req.user._id);

    res.status(200).json({
      success: true,
      results
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
});

module.exports = router;
