const Grade = require('../models/Grade');
const Student = require('../models/Student');
const {
  calculateResults,
  buildStudentAcademicUpdate
} = require('../utils/resultsCalculator');

const buildGradeQuery = (studentId, filters = {}) => {
  const query = { student: studentId };
  if (filters.category) query.category = filters.category;
  if (filters.semester) query.semester = filters.semester;
  if (filters.year) query.year = filters.year;
  return query;
};

const getStudentResults = async (studentId, filters = {}) => {
  const grades = await Grade.find(buildGradeQuery(studentId, filters)).sort({
    year: 1,
    semester: 1,
    date: 1,
    createdAt: 1
  });

  return calculateResults(grades, {
    passingScore: filters.passingScore
  });
};

const refreshStudentAcademicStats = async (studentId) => {
  const results = await getStudentResults(studentId);
  await Student.findByIdAndUpdate(
    studentId,
    buildStudentAcademicUpdate(results),
    { new: true, runValidators: true }
  );
  return results;
};

module.exports = {
  buildGradeQuery,
  getStudentResults,
  refreshStudentAcademicStats
};
