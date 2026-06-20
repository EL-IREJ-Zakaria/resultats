# Scholar Path Backend API

Complete REST API backend for the Scholar Path mobile application.

## Features

- 🔐 JWT Authentication (Register, Login, Forgot Password)
- 👨‍🎓 Student Profile Management
- 📊 Grade Management (CRUD operations)
- 🔔 Notifications System
- 📈 Academic Statistics
- 🔒 Protected Routes with Middleware
- ✅ Input Validation
- 🗄️ MongoDB Database

## Tech Stack

- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MongoDB with Mongoose
- **Authentication**: JWT (JSON Web Tokens)
- **Validation**: express-validator
- **Security**: bcryptjs for password hashing
- **CORS**: Enabled for cross-origin requests

## Installation

### Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or MongoDB Atlas)

### Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Configure environment variables in `.env`:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/scholar_path
JWT_SECRET=your_jwt_secret_key_change_this_in_production
JWT_EXPIRE=7d
NODE_ENV=development
```

4. Start MongoDB (if running locally):
```bash
mongod
```

5. Run the server:
```bash
# Development mode with auto-reload
npm run dev

# Production mode
npm start
```

Server will run on `http://localhost:5000`

## API Endpoints

### Authentication

#### Register
```http
POST /api/auth/register
Content-Type: application/json

{
  "fullName": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "academicLevel": "Lycée"
}
```

#### Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}
```

#### Forgot Password
```http
POST /api/auth/forgot-password
Content-Type: application/json

{
  "email": "john@example.com"
}
```

### Students (Protected Routes)

All routes require `Authorization: Bearer <token>` header

#### Get Current Student Profile
```http
GET /api/students/me
Authorization: Bearer <token>
```

#### Update Profile
```http
PUT /api/students/me
Authorization: Bearer <token>
Content-Type: application/json

{
  "fullName": "John Updated",
  "academicLevel": "Université",
  "gpa": 3.8,
  "academicScore": 16.5
}
```

#### Get Student Statistics
```http
GET /api/students/me/statistics
Authorization: Bearer <token>
```

### Grades (Protected Routes)

#### Get All Grades
```http
GET /api/grades
Authorization: Bearer <token>

# With filters
GET /api/grades?category=Lycée&semester=1&year=2024
```

#### Get Single Grade
```http
GET /api/grades/:id
Authorization: Bearer <token>
```

#### Create Grade
```http
POST /api/grades
Authorization: Bearer <token>
Content-Type: application/json

{
  "subjectName": "Mathematics",
  "score": 18.5,
  "semester": "1",
  "year": "2024",
  "category": "Lycée"
}
```

#### Update Grade
```http
PUT /api/grades/:id
Authorization: Bearer <token>
Content-Type: application/json

{
  "score": 19.0
}
```

#### Delete Grade
```http
DELETE /api/grades/:id
Authorization: Bearer <token>
```

#### Get Grades by Category
```http
GET /api/grades/category/Lycée
Authorization: Bearer <token>
```

### Notifications (Protected Routes)

#### Get All Notifications
```http
GET /api/notifications
Authorization: Bearer <token>

# With filters
GET /api/notifications?isRead=false&type=exam
```

#### Get Single Notification
```http
GET /api/notifications/:id
Authorization: Bearer <token>
```

#### Create Notification
```http
POST /api/notifications
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Exam Reminder",
  "message": "Mathematics exam tomorrow at 9 AM",
  "type": "exam",
  "icon": "exam"
}
```

#### Mark Notification as Read
```http
PUT /api/notifications/:id/read
Authorization: Bearer <token>
```

#### Mark All as Read
```http
PUT /api/notifications/read/all
Authorization: Bearer <token>
```

#### Delete Notification
```http
DELETE /api/notifications/:id
Authorization: Bearer <token>
```

#### Get Unread Count
```http
GET /api/notifications/unread/count
Authorization: Bearer <token>
```

### Health Check

```http
GET /api/health
```

## Data Models

### Student
```javascript
{
  fullName: String,
  email: String (unique),
  password: String (hashed),
  academicLevel: String (Lycée, Université, Master, Doctorat),
  gpa: Number (0-4),
  academicScore: Number (0-20),
  avatar: String,
  createdAt: Date
}
```

### Grade
```javascript
{
  student: ObjectId (ref: Student),
  subjectName: String,
  score: Number (0-20),
  percentage: Number (0-100),
  semester: String ('1' or '2'),
  year: String,
  category: String (Lycée, Université),
  createdAt: Date
}
```

### Notification
```javascript
{
  student: ObjectId (ref: Student),
  title: String,
  message: String,
  type: String (exam, grade, assignment, announcement, reminder),
  isRead: Boolean,
  icon: String,
  createdAt: Date
}
```

## Response Format

### Success Response
```json
{
  "success": true,
  "data": { ... }
}
```

### Error Response
```json
{
  "success": false,
  "message": "Error message here"
}
```

## Testing

Test the API using tools like:
- Postman
- Thunder Client (VS Code extension)
- curl
- Insomnia

## Security Features

- Password hashing with bcrypt
- JWT token authentication
- Protected routes middleware
- Input validation
- CORS enabled

## Project Structure

```
backend/
├── models/
│   ├── Student.js
│   ├── Grade.js
│   └── Notification.js
├── routes/
│   ├── auth.js
│   ├── students.js
│   ├── grades.js
│   └── notifications.js
├── middleware/
│   └── auth.js
├── config/
├── .env
├── .gitignore
├── package.json
├── README.md
└── server.js
```

## Future Enhancements

- File upload for avatars
- Email verification
- Password reset functionality
- Push notifications
- Rate limiting
- Admin panel
- Batch grade import
- Export data to PDF
- Real-time updates with Socket.io

## Deployment

### Deploy to Heroku
```bash
heroku create scholar-path-api
heroku config:set MONGODB_URI=your_mongodb_uri
heroku config:set JWT_SECRET=your_secret
git push heroku main
```

### Deploy to Railway
```bash
railway login
railway init
railway add
railway up
```

## Support

For issues or questions, please create an issue in the repository.

## License

MIT License
