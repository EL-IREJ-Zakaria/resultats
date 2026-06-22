const round = (value, decimals = 2) => {
  const numericValue = Number(value);
  if (!Number.isFinite(numericValue)) return 0;
  return Number(numericValue.toFixed(decimals));
};

const toPositiveNumber = (value, fallback) => {
  const numericValue = Number(value);
  if (!Number.isFinite(numericValue) || numericValue <= 0) return fallback;
  return numericValue;
};

const toNonNegativeNumber = (value, fallback = 0) => {
  const numericValue = Number(value);
  if (!Number.isFinite(numericValue) || numericValue < 0) return fallback;
  return numericValue;
};

const normalizeDate = (value) => {
  const date = value ? new Date(value) : new Date();
  if (Number.isNaN(date.getTime())) return new Date();
  return date;
};

const getMention = (averageScore) => {
  if (averageScore >= 16) return 'excellent';
  if (averageScore >= 14) return 'good';
  if (averageScore >= 10) return 'passed';
  return 'needs_improvement';
};

const toPlainObject = (grade) => {
  if (!grade) return {};
  if (typeof grade.toObject === 'function') {
    return grade.toObject({ virtuals: true });
  }
  return { ...grade };
};

const serializeGrade = (grade) => {
  const raw = toPlainObject(grade);
  const maxScore = toPositiveNumber(raw.maxScore, 20);
  const score = toNonNegativeNumber(raw.score);
  const coefficient = toPositiveNumber(raw.coefficient, 1);
  const date = normalizeDate(raw.date || raw.createdAt || raw.updatedAt);
  const percentage = maxScore > 0 ? (score / maxScore) * 100 : 0;
  const scoreOutOf20 = maxScore > 0 ? (score / maxScore) * 20 : 0;
  const id = raw.id || (raw._id && raw._id.toString ? raw._id.toString() : raw._id);

  return {
    ...raw,
    id,
    subjectId: raw.subjectId || raw.subjectName || id,
    subjectName: raw.subjectName || 'Untitled subject',
    score,
    maxScore,
    coefficient,
    percentage: round(percentage, 2),
    scoreOutOf20: round(scoreOutOf20, 2),
    weightedScore: round(scoreOutOf20 * coefficient, 2),
    semester: raw.semester || null,
    year: raw.year || null,
    category: raw.category || null,
    date: date.toISOString()
  };
};

const summarizeFlat = (grades, passingScore = 10) => {
  if (!grades.length) {
    return {
      totalGrades: 0,
      totalCoefficient: 0,
      averageScore: 0,
      averagePercentage: 0,
      gpa: 0,
      progressPercentage: 0,
      passingScore,
      resultStatus: 'empty',
      mention: 'needs_improvement',
      passingGrades: 0,
      failingGrades: 0,
      highestGrade: null,
      lowestGrade: null
    };
  }

  const totalCoefficient = grades.reduce((sum, grade) => sum + grade.coefficient, 0);
  const weightedScore = grades.reduce((sum, grade) => {
    return sum + grade.scoreOutOf20 * grade.coefficient;
  }, 0);
  const averageScore = totalCoefficient > 0 ? weightedScore / totalCoefficient : 0;
  const averagePercentage = (averageScore / 20) * 100;
  const passingGrades = grades.filter((grade) => grade.scoreOutOf20 >= passingScore).length;
  const sortedByScore = [...grades].sort((a, b) => b.scoreOutOf20 - a.scoreOutOf20);

  return {
    totalGrades: grades.length,
    totalCoefficient: round(totalCoefficient, 2),
    averageScore: round(averageScore, 2),
    averagePercentage: round(averagePercentage, 2),
    gpa: round((averageScore / 20) * 4, 2),
    progressPercentage: round(averagePercentage, 1),
    passingScore,
    resultStatus: averageScore >= passingScore ? 'passed' : 'failed',
    mention: getMention(averageScore),
    passingGrades,
    failingGrades: grades.length - passingGrades,
    highestGrade: sortedByScore[0] || null,
    lowestGrade: sortedByScore[sortedByScore.length - 1] || null
  };
};

const groupBy = (grades, keyGetter) => {
  return grades.reduce((groups, grade) => {
    const key = keyGetter(grade) || 'Unspecified';
    if (!groups[key]) groups[key] = [];
    groups[key].push(grade);
    return groups;
  }, {});
};

const summarizeGroups = (grades, keyGetter, passingScore) => {
  return Object.entries(groupBy(grades, keyGetter))
    .map(([key, groupGrades]) => ({
      key,
      ...summarizeFlat(groupGrades, passingScore)
    }))
    .sort((a, b) => String(a.key).localeCompare(String(b.key)));
};

const buildEvolution = (grades, passingScore) => {
  return summarizeGroups(
    grades,
    (grade) => {
      const year = grade.year || 'Unknown year';
      const semester = grade.semester ? `S${grade.semester}` : 'All';
      return `${year}-${semester}`;
    },
    passingScore
  );
};

const calculateResults = (grades = [], options = {}) => {
  const passingScore = toNonNegativeNumber(options.passingScore, 10);
  const normalizedGrades = grades
    .map(serializeGrade)
    .filter((grade) => grade.maxScore > 0);

  const summary = summarizeFlat(normalizedGrades, passingScore);

  return {
    ...summary,
    grades: normalizedGrades,
    bySemester: summarizeGroups(normalizedGrades, (grade) => grade.semester, passingScore),
    byCategory: summarizeGroups(normalizedGrades, (grade) => grade.category, passingScore),
    byYear: summarizeGroups(normalizedGrades, (grade) => grade.year, passingScore),
    subjectPerformance: summarizeGroups(normalizedGrades, (grade) => grade.subjectName, passingScore),
    evolution: buildEvolution(normalizedGrades, passingScore)
  };
};

const buildStudentAcademicUpdate = (results) => ({
  gpa: results.gpa,
  academicScore: results.averageScore,
  progressPercentage: results.progressPercentage
});

module.exports = {
  calculateResults,
  serializeGrade,
  buildStudentAcademicUpdate,
  round
};
