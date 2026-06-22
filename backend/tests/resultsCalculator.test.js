const test = require('node:test');
const assert = require('node:assert/strict');
const { calculateResults } = require('../utils/resultsCalculator');

test('calculates weighted academic results on a 20-point scale', () => {
  const results = calculateResults([
    {
      subjectName: 'Mathematics',
      score: 18,
      maxScore: 20,
      coefficient: 3,
      semester: '1',
      year: '2026',
      category: 'Lycee'
    },
    {
      subjectName: 'Physics',
      score: 14,
      maxScore: 20,
      coefficient: 2,
      semester: '1',
      year: '2026',
      category: 'Lycee'
    }
  ]);

  assert.equal(results.totalGrades, 2);
  assert.equal(results.totalCoefficient, 5);
  assert.equal(results.averageScore, 16.4);
  assert.equal(results.gpa, 3.28);
  assert.equal(results.progressPercentage, 82);
  assert.equal(results.resultStatus, 'passed');
  assert.equal(results.bySemester[0].averageScore, 16.4);
});

test('normalizes grades with custom max score before averaging', () => {
  const results = calculateResults([
    {
      subjectName: 'Project',
      score: 45,
      maxScore: 50,
      coefficient: 1
    },
    {
      subjectName: 'Exam',
      score: 12,
      maxScore: 20,
      coefficient: 1
    }
  ]);

  assert.equal(results.grades[0].scoreOutOf20, 18);
  assert.equal(results.grades[0].percentage, 90);
  assert.equal(results.averageScore, 15);
  assert.equal(results.averagePercentage, 75);
});

test('returns an empty summary when no grades are available', () => {
  const results = calculateResults([]);

  assert.equal(results.totalGrades, 0);
  assert.equal(results.averageScore, 0);
  assert.equal(results.gpa, 0);
  assert.equal(results.resultStatus, 'empty');
});
