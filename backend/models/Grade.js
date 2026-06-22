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
  subjectId: {
    type: String,
    trim: true
  },
  score: {
    type: Number,
    required: [true, 'Score is required'],
    min: 0,
    validate: {
      validator: function(value) {
        return value <= this.maxScore;
      },
      message: 'Score cannot be greater than max score'
    }
  },
  maxScore: {
    type: Number,
    default: 20,
    min: 1
  },
  coefficient: {
    type: Number,
    default: 1,
    min: 0.1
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
  date: {
    type: Date,
    default: Date.now
  },
  createdAt: {
    type: Date,
    default: Date.now
  }
}, {
  timestamps: true,
  toJSON: {
    virtuals: true,
    transform: (doc, ret) => {
      ret.id = ret._id.toString();
      ret.subjectId = ret.subjectId || ret.subjectName;
      ret.maxScore = ret.maxScore || 20;
      ret.coefficient = ret.coefficient || 1;
      ret.date = (ret.date || ret.createdAt || new Date()).toISOString();
      delete ret.__v;
      return ret;
    }
  },
  toObject: {
    virtuals: true,
    transform: (doc, ret) => {
      ret.id = ret._id.toString();
      ret.subjectId = ret.subjectId || ret.subjectName;
      ret.maxScore = ret.maxScore || 20;
      ret.coefficient = ret.coefficient || 1;
      ret.date = (ret.date || ret.createdAt || new Date()).toISOString();
      delete ret.__v;
      return ret;
    }
  }
});

gradeSchema.pre('save', function(next) {
  this.percentage = (this.score / this.maxScore) * 100;
  if (!this.subjectId && this.subjectName) {
    this.subjectId = this.subjectName;
  }
  next();
});

module.exports = mongoose.model('Grade', gradeSchema);
