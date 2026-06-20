const mongoose = require('mongoose');
const dotenv = require('dotenv');
const Student = require('./models/Student');
const Grade = require('./models/Grade');
const Notification = require('./models/Notification');

dotenv.config();

const sampleData = async () => {
  try {
    await mongoose.connect(process.env.MONGODB_URI);
    console.log('MongoDB Connected');

    // Clear existing data
    await Student.deleteMany();
    await Grade.deleteMany();
    await Notification.deleteMany();
    console.log('Cleared existing data');

    // Create sample student
    const student = await Student.create({
      fullName: 'Demo Student',
      email: 'demo@scholarpath.com',
      password: 'password123',
      academicLevel: 'Lycée',
      gpa: 3.8,
      academicScore: 16.4
    });
    console.log('Sample student created');

    // Create sample grades
    const grades = [
      {
        student: student._id,
        subjectName: 'Mathematics',
        score: 18.5,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Physics',
        score: 17.0,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Chemistry',
        score: 16.5,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Biology',
        score: 15.0,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'English',
        score: 14.5,
        semester: '1',
        year: '2024',
        category: 'Lycée'
      },
      {
        student: student._id,
        subjectName: 'Computer Science',
        score: 19.0,
        semester: '2',
        year: '2024',
        category: 'Université'
      }
    ];

    await Grade.insertMany(grades);
    console.log('Sample grades created');

    // Create sample notifications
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
        message: 'Your GPA has improved to 3.8',
        type: 'announcement',
        icon: 'announcement',
        isRead: false
      }
    ];

    await Notification.insertMany(notifications);
    console.log('Sample notifications created');

    console.log('\n✅ Database seeded successfully!');
    console.log('\n📝 Login credentials:');
    console.log('Email: demo@scholarpath.com');
    console.log('Password: password123\n');

    process.exit(0);
  } catch (error) {
    console.error('Error seeding database:', error);
    process.exit(1);
  }
};

sampleData();
