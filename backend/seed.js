const mongoose = require('mongoose');
const dotenv = require('dotenv');
const Student = require('./models/Student');
const Grade = require('./models/Grade');
const Notification = require('./models/Notification');
const { calculateResults, buildStudentAcademicUpdate } = require('./utils/resultsCalculator');

dotenv.config();

const sampleData = async () => {
  try {
    await mongoose.connect(process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/scholar_path');
    console.log('MongoDB Connected');

    await Student.deleteMany();
    await Grade.deleteMany();
    await Notification.deleteMany();
    console.log('Cleared existing data');

    const student = await Student.create({
      fullName: 'Demo Student',
      email: 'demo@scholarpath.com',
      password: 'password123',
      academicLevel: 'Lycée'
    });
    console.log('Sample student created');

    const grades = [
      {
        student: student._id,
        subjectName: 'Mathematics',
        score: 18.5,
        maxScore: 20,
        coefficient: 3,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Physics',
        score: 17.0,
        maxScore: 20,
        coefficient: 2,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Chemistry',
        score: 16.5,
        maxScore: 20,
        coefficient: 2,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Biology',
        score: 15.0,
        maxScore: 20,
        coefficient: 2,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'English',
        score: 14.5,
        maxScore: 20,
        coefficient: 1,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Computer Science',
        score: 19.0,
        maxScore: 20,
        coefficient: 3,
        semester: '2',
        year: '2024',
        category: 'Université'
      }
    ];

    const createdGrades = await Grade.create(grades);
    const results = calculateResults(createdGrades);
    await Student.findByIdAndUpdate(student._id, buildStudentAcademicUpdate(results));
    console.log('Sample grades created');

    const notifications = [
      {
        student: student._id,
        title: 'New Grade Posted',
        message: 'Your Mathematics grade has been posted: 18.5/20',
        type: 'grade',
        icon: 'grade',
        isRead: false
      },
      {
        student: student._id,
        title: 'Exam Reminder',
        message: 'Physics exam tomorrow at 9:00 AM in Room 204',
        type: 'exam',
        icon: 'exam',
        isRead: false
      },
      {
        student: student._id,
        title: 'Assignment Due',
        message: 'Chemistry lab report due in 2 days',
        type: 'assignment',
        icon: 'assignment',
        isRead: true
      },
      {
        student: student._id,
        title: 'Academic Update',
        message: `Your average is now ${results.averageScore}/20`,
        type: 'announcement',
        icon: 'announcement',
        isRead: false
      }
    ];

    await Notification.insertMany(notifications);
    console.log('Sample notifications created');

    console.log('\nDatabase seeded successfully!');
    console.log('\nLogin credentials:');
    console.log('Email: demo@scholarpath.com');
    console.log('Password: password123\n');

    process.exit(0);
  } catch (error) {
    console.error('Error seeding database:', error);
    process.exit(1);
  }
};

sampleData();
