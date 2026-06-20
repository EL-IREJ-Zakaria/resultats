const mongoose = require('mongoose');

const gradeSchema = new mongoose.Schema({
  student: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Student',
    required: true
  },
  subjectName: {
    type: String,
    required: [true, 'Subject name is required'],
    trim: true
  },
  score: {
    type: Number,
    required: [true, 'Score is required'],
    min: 0,
    max: 20
  },
  percentage: {
    type: Number,
    min: 0,
    max: 100
  },
  semester: {
    type: String,
    enum: ['1', '2'],
    required: true
  },
  year: {
    type: String,
    required: true
  },
  category: {
    type: String,
    enum: ['Lycée', 'Université'],
    required: true
  },
  createdAt: {
    type: Date,
    default: Date.now
  }
}, {
  timestamps: true
});

// Calculate percentage before saving
gradeSchema.pre('save', function(next) {
  this.percentage = (this.score / 20) * 100;
  next();
});

module.exports = mongoose.model('Grade', gradeSchema);
