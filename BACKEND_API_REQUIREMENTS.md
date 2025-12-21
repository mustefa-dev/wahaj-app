# Backend API Requirements Documentation

**Project:** Wahaj Educational Platform - منصة وهج التعليمية
**Target:** Iraqi School Students (طلاب المدارس في العراق)
**Base URL:** `https://p.wepback.com/api/`
**Last Updated:** December 2024

---

## Iraqi Education System Structure

### المراحل الدراسية (Stages/Grades)

#### المرحلة الابتدائية (Primary School)
| Stage ID | Arabic | English |
|----------|--------|---------|
| 1 | الصف الأول الابتدائي | Grade 1 |
| 2 | الصف الثاني الابتدائي | Grade 2 |
| 3 | الصف الثالث الابتدائي | Grade 3 |
| 4 | الصف الرابع الابتدائي | Grade 4 |
| 5 | الصف الخامس الابتدائي | Grade 5 |
| 6 | الصف السادس الابتدائي | Grade 6 |

#### المرحلة المتوسطة (Middle School)
| Stage ID | Arabic | English |
|----------|--------|---------|
| 7 | الصف الأول المتوسط | Grade 7 |
| 8 | الصف الثاني المتوسط | Grade 8 |
| 9 | الصف الثالث المتوسط | Grade 9 |

#### المرحلة الإعدادية (High School)
| Stage ID | Arabic | English |
|----------|--------|---------|
| 10 | الصف الرابع الإعدادي (العلمي/الأدبي) | Grade 10 |
| 11 | الصف الخامس الإعدادي (العلمي/الأدبي) | Grade 11 |
| 12 | الصف السادس الإعدادي (العلمي/الأدبي) | Grade 12 |

### المحافظات العراقية (Iraqi Governorates)
```
بغداد، البصرة، نينوى، أربيل، النجف، كربلاء،
ذي قار، الأنبار، ديالى، كركوك، صلاح الدين،
بابل، واسط، المثنى، القادسية، ميسان، دهوك، السليمانية
```

### طرق الدفع المدعومة (Payment Methods - Iraq)
- **كود التفعيل** - Activation Code
- **زين كاش** - Zain Cash
- **آسيا حوالة** - Asia Hawala
- **فاست باي** - FastPay
- **ماستر كارد عراقي** - Iraqi Mastercard

---

## New Data Architecture (Udemy-like Structure)

```
Bundle (Package/Course Collection)
├── Subject (Math, Science, etc.)
├── Stage (Grade level) ← Student must select during registration
├── Price (for purchase)
├── Multiple Teachers
│   ├── Teacher 1
│   │   ├── Videos (Teacher's own content)
│   │   ├── Files (Teacher's own materials)
│   │   └── Exams (Teacher's own exams)
│   ├── Teacher 2
│   │   ├── Videos
│   │   ├── Files
│   │   └── Exams
│   └── Teacher N...
└── Subscription/Purchase Info
```

**Key Concept:** A Bundle is like a Udemy course that contains multiple instructors, each with their own content.

---

## App Flow Summary

### Flow 1: Registration
```
Phone → OTP → Profile → Location → Stage → Done ✓
```

### Flow 2: Browse & Purchase
```
Home → Bundles (by Stage) → Bundle Details → Teachers List → Purchase → Payment → Access ✓
```

### Flow 3: Learning
```
My Bundles → Select Bundle → Select Teacher → Chapters → Videos/Files/Exams
```

---

## Detailed Flow

### 1️⃣ REGISTRATION FLOW - تسجيل الحساب
```
┌──────────────────────────────────────────────────────────────┐
│  [رقم الهاتف] → [رمز التحقق] → [معلومات الطالب] → [تم ✓]     │
│                                                              │
│  معلومات الطالب:                                             │
│  • الاسم الكامل                                              │
│  • البريد الإلكتروني                                         │
│  • كلمة المرور                                               │
│  • المحافظة ← المدينة ← المدرسة                              │
│  • ⭐ المرحلة الدراسية (مثال: السادس الإعدادي العلمي)        │
└──────────────────────────────────────────────────────────────┘
```

### 2️⃣ BROWSE BUNDLES FLOW - تصفح الحزم التعليمية
```
┌──────────────────────────────────────────────────────────────┐
│  [الصفحة الرئيسية]                                           │
│       ↓                                                      │
│  [قائمة الحزم] ← تُعرض حسب المرحلة الدراسية للطالب           │
│       ↓                                                      │
│  [بطاقة الحزمة]                                              │
│  ┌────────────────────────────┐                              │
│  │ 📚 حزمة الرياضيات - السادس │                              │
│  │ 👨‍🏫 3 أساتذة                │                              │
│  │ 🎬 45 فيديو                │                              │
│  │ 💰 50,000 د.ع              │                              │
│  └────────────────────────────┘                              │
│       ↓                                                      │
│  [تفاصيل الحزمة]                                             │
│  • وصف الحزمة                                                │
│  • قائمة الأساتذة مع عدد المحتوى لكل أستاذ                   │
│  • معاينة الفيديوهات المجانية                                │
│  • السعر + زر الاشتراك                                       │
└──────────────────────────────────────────────────────────────┘
```

### 3️⃣ PURCHASE FLOW - الشراء والاشتراك
```
┌──────────────────────────────────────────────────────────────┐
│  [الضغط على "اشتراك"]                                        │
│       ↓                                                      │
│  [اختيار مدة الاشتراك]                                       │
│  ○ شهر واحد  - 25,000 د.ع                                    │
│  ○ 3 أشهر    - 60,000 د.ع (وفر 20%)                          │
│  ● سنة كاملة - 200,000 د.ع (وفر 35%)                         │
│       ↓                                                      │
│  [اختيار طريقة الدفع]                                        │
│  ○ كود التفعيل                                               │
│  ○ زين كاش                                                   │
│  ○ آسيا حوالة                                                │
│  ○ فاست باي                                                  │
│       ↓                                                      │
│  [شاشة الدفع]                                                │
│  • كود: إدخال الكود ← تحقق ← نجاح                            │
│  • زين/آسيا: توجيه للدفع ← العودة ← تحقق                     │
│       ↓                                                      │
│  [نجاح] ← تم تفعيل الاشتراك ✓                                │
└──────────────────────────────────────────────────────────────┘
```

### 4️⃣ LEARNING FLOW - التعلم ومشاهدة المحتوى
```
┌──────────────────────────────────────────────────────────────┐
│  [اشتراكاتي]                                                 │
│       ↓                                                      │
│  [اختيار الحزمة]                                             │
│       ↓                                                      │
│  [قائمة الأساتذة]                                            │
│  ┌─────────────────┐  ┌─────────────────┐                    │
│  │ 👨‍🏫 أ. أحمد محمد  │  │ 👩‍🏫 أ. سارة علي  │                    │
│  │ 15 فيديو        │  │ 20 فيديو        │                    │
│  │ 5 ملفات         │  │ 8 ملفات         │                    │
│  │ 3 اختبارات      │  │ 2 اختبارات      │                    │
│  └─────────────────┘  └─────────────────┘                    │
│       ↓                                                      │
│  [اختيار الأستاذ] → [قائمة الفصول]                           │
│       ↓                                                      │
│  [محتوى الفصل]                                               │
│  📹 فيديو 1 - المقدمة                                        │
│  📹 فيديو 2 - الدرس الأول                                    │
│  📄 PDF - ملخص الفصل                                         │
│  📝 اختبار - الفصل الأول                                     │
└──────────────────────────────────────────────────────────────┘
```

---

## API Flow Summary

| Step | User Action | API Call |
|------|-------------|----------|
| 1 | Enter phone | `POST /send-whatsapp-otp-register` |
| 2 | Enter OTP | `POST /pre-register` |
| 3 | Fill profile + stage | `POST /students` |
| 4 | Browse bundles | `GET /bundles?stage_id={id}` |
| 5 | View bundle | `GET /bundles/{id}` |
| 6 | View teachers | `GET /bundles/{id}/teachers` |
| 7 | Get price options | `GET /bundles/{id}/purchase-options` |
| 8a | Use code | `POST /bundles/{id}/redeem-code` |
| 8b | Pay online | `POST /bundles/{id}/purchase` → `POST /orders/{id}/verify-payment` |
| 9 | View my bundles | `GET /students/my-bundles` |
| 10 | View teacher content | `GET /bundles/{id}/teachers/{tid}/chapters` |
| 11 | Watch video | `GET /videos/{id}/with-details` |
| 12 | Take exam | `GET /student-exam/start-exam` → `POST /student-exam/check-exam` |

---

## Table of Contents

1. [Authentication & Security](#1-authentication--security)
2. [Mobile App API Endpoints](#2-mobile-app-api-endpoints)
3. [Data Models & Response Structures](#3-data-models--response-structures)
4. [Error Handling](#4-error-handling)
5. [File Upload Requirements](#5-file-upload-requirements)
6. [Dashboard/Admin Panel Requirements](#6-dashboardadmin-panel-requirements)

---

## 1. Authentication & Security

### Authentication Type
- **Method:** Bearer Token Authentication
- **Header:** `Authorization: Bearer {token}`
- **Content-Type:** `application/json`

### Token Flow
1. User logs in via `/login/student`
2. Server returns `auth_token` in response
3. Client includes token in all subsequent requests
4. On 401/403 response, client redirects to login

### Security Requirements
- All endpoints (except auth) require valid Bearer token
- Token should be validated on every request
- Return 401 for invalid/expired tokens
- Return 403 for unauthorized access

---

## 2. Mobile App API Endpoints

### 2.1 Authentication Endpoints

#### POST `/pre-register`
Pre-register a new user with phone and OTP verification.

**Request Body (FormData):**
```json
{
  "phone_number": "string",
  "otp": "string"
}
```

**Response:**
```json
{
  "success": true,
  "message": "string"
}
```

---

#### POST `/login/student`
Student login endpoint.

**Request Body (FormData):**
```json
{
  "phone_number": "string",
  "password": "string"
}
```

**Response:**
```json
{
  "id": "string",
  "name": "string",
  "phone_number": "string",
  "email": "string",
  "is_email_verified": boolean,
  "status": "string",
  "image": "string (URL)",
  "city_id": integer,
  "governorate_id": integer,
  "auth_token": "string"
}
```

---

#### POST `/logout`
Logout current user and invalidate token.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
{
  "success": true,
  "message": "Logged out successfully"
}
```

---

#### POST `/send-whatsapp-otp-register`
Send OTP via WhatsApp for registration.

**Request Body (FormData):**
```json
{
  "phone_number": "string"
}
```

---

#### POST `/send-sms-otp`
Send OTP via SMS.

**Request Body (FormData):**
```json
{
  "phone_number": "string"
}
```

---

#### POST `/password-reset/send-otp-sms`
Send password reset OTP via SMS.

---

#### POST `/password-reset/send-otp-whatsapp`
Send password reset OTP via WhatsApp.

---

#### POST `/password-reset/pre`
Verify OTP for password reset.

**Request Body (FormData):**
```json
{
  "phone_number": "string",
  "otp": "string"
}
```

---

#### POST `/password-reset/update`
Update password after OTP verification.

**Headers:** `Authorization: Bearer {token}`

**Request Body (FormData):**
```json
{
  "password": "string"
}
```

---

#### DELETE `/my-profile/delete`
Delete user account.

**Headers:** `Authorization: Bearer {token}`

**Request Body (FormData):**
```json
{
  "reason": "string"
}
```

---

### 2.2 Student Endpoints

#### POST `/students`
Register a new student.

**Request Body (Multipart FormData):**
```json
{
  "name": "string",
  "email": "string",
  "password": "string",
  "image": "file (image)",
  "governorate_id": "integer",
  "city_id": "integer",
  "school_id": "integer",
  "stage_id": "integer"
}
```

**Response:**
```json
{
  "id": "string",
  "user_id": integer,
  "name": "string",
  "email": "string",
  "phone_number": "string",
  "image": "string (URL)",
  "auth_token": "string"
}
```

---

#### GET `/students/full-details`
Get authenticated student's full details.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
{
  "id": "string",
  "user_id": integer,
  "name": "string",
  "phone_number": "string",
  "email": "string",
  "is_email_verified": boolean,
  "image": "string (URL)",
  "points": integer,
  "ib_points": integer,
  "school": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "address": "string",
    "city_id": integer
  },
  "stage": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "sequence": integer
  },
  "governorate": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string"
  },
  "city": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "governorate_id": integer
  },
  "subscriptions": [
    {
      "id": integer,
      "start_date": "string (date)",
      "end_date": "string (date)",
      "status": "string",
      "bundle": {
        "id": integer,
        "title": "string"
      }
    }
  ]
}
```

---

#### GET `/students/top-three-by-ib-points`
Get top 3 students by IB points.

**Response:**
```json
[
  {
    "id": "string",
    "name": "string",
    "image": "string (URL)",
    "ib_points": integer,
    "rank": integer
  }
]
```

---

#### GET `/students/student-ranking`
Get current student's ranking.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
{
  "rank": integer,
  "total_students": integer,
  "ib_points": integer
}
```

---

#### GET `/students/my-bundles`
Get student's enrolled bundles.

**Headers:** `Authorization: Bearer {token}`

**Query Parameters:**
- `subject_id` (optional): Filter by subject

**Response:**
```json
[
  {
    "id": integer,
    "title": "string",
    "description": "string",
    "thumbnail": "string (URL)",
    "subject": {
      "id": integer,
      "name_ar": "string",
      "name_en": "string"
    },
    "stage": {
      "id": integer,
      "name_ar": "string",
      "name_en": "string"
    },
    "teachers_count": integer,
    "total_videos": integer,
    "total_duration": "string",
    "favorite_count": integer,
    "is_favored": boolean,
    "progress_percentage": float,
    "last_update_date": "string (date)"
  }
]
```

---

### 2.3 Profile Endpoints

#### POST `/my-profile`
Update user profile.

**Headers:** `Authorization: Bearer {token}`

**Request Body (FormData):**
```json
{
  "name": "string"
}
```

---

### 2.4 User Management Endpoints

#### POST `/users/change-password`
Change user password.

**Request Body (FormData):**
```json
{
  "previous_password": "string",
  "password": "string"
}
```

---

#### POST `/users/change-email`
Change user email.

**Request Body (FormData):**
```json
{
  "email": "string"
}
```

---

#### POST `/change-phone-number/send-whatsapp-otp`
Send OTP to new phone number.

---

#### POST `/change-phone-number/verify-and-change-phone-number`
Verify OTP and update phone number.

**Request Body (FormData):**
```json
{
  "phone_number": "string",
  "otp": "string"
}
```

---

### 2.5 Bundle Endpoints (Previously Course)

#### GET `/bundles/with-filters`
Get bundles with filters.

**Query Parameters:**
- `filters`: Filter type (e.g., "top", "recent", "popular")
- `subject_id`: Filter by subject
- `stage_id`: Filter by stage

**Response:**
```json
[
  {
    "id": integer,
    "title": "string",
    "description": "string",
    "thumbnail": "string (URL)",
    "subject": {
      "id": integer,
      "name_ar": "string",
      "name_en": "string"
    },
    "stage": {
      "id": integer,
      "name_ar": "string",
      "name_en": "string"
    },
    "teachers_count": integer,
    "teachers_preview": [
      {
        "id": integer,
        "name": "string",
        "image": "string (URL)"
      }
    ],
    "total_videos": integer,
    "total_duration": "string",
    "favorite_count": integer,
    "students_count": integer,
    "rating": float,
    "price": float,
    "is_free": boolean,
    "last_update_date": "string (date)"
  }
]
```

---

#### GET `/bundles/{id}`
Get bundle overview (without teacher content details).

**Response:**
```json
{
  "id": integer,
  "title": "string",
  "description": "string",
  "thumbnail": "string (URL)",
  "promo_video_url": "string (URL, optional)",
  "subject": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string"
  },
  "stage": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string"
  },
  "teachers": [
    {
      "id": integer,
      "name": "string",
      "image": "string (URL)",
      "bio": "string",
      "specialization": "string",
      "videos_count": integer,
      "files_count": integer,
      "exams_count": integer,
      "total_duration": "string",
      "rating": float
    }
  ],
  "total_videos": integer,
  "total_files": integer,
  "total_exams": integer,
  "total_duration": "string",
  "favorite_count": integer,
  "students_count": integer,
  "rating": float,
  "reviews_count": integer,
  "price": float,
  "is_free": boolean,
  "is_favored": boolean,
  "is_subscribed": boolean,
  "last_update_date": "string (date)",
  "created_at": "string (date)"
}
```

---

#### GET `/bundles/{id}/teachers`
Get all teachers in a bundle with their content summary.

**Response:**
```json
[
  {
    "id": integer,
    "name": "string",
    "image": "string (URL)",
    "bio": "string",
    "specialization": "string",
    "experience_years": integer,
    "rating": float,
    "reviews_count": integer,
    "content_summary": {
      "videos_count": integer,
      "files_count": integer,
      "exams_count": integer,
      "total_duration": "string"
    }
  }
]
```

---

#### GET `/bundles/{id}/teachers/{teacher_id}`
Get specific teacher's full details within a bundle.

**Response:**
```json
{
  "id": integer,
  "name": "string",
  "image": "string (URL)",
  "bio": "string",
  "specialization": "string",
  "experience_years": integer,
  "rating": float,
  "reviews_count": integer,
  "social_links": {
    "youtube": "string (URL)",
    "facebook": "string (URL)",
    "twitter": "string (URL)",
    "website": "string (URL)"
  }
}
```

---

#### GET `/bundles/{id}/teachers/{teacher_id}/videos`
Get all videos from a specific teacher in a bundle.

**Headers:** `Authorization: Bearer {token}`

**Query Parameters:**
- `page`: Page number
- `per_page`: Items per page

**Response:**
```json
{
  "data": [
    {
      "id": integer,
      "title": "string",
      "description": "string",
      "thumbnail": "string (URL)",
      "duration": "string",
      "is_free": boolean,
      "order": integer,
      "view_count": integer,
      "like_count": integer,
      "is_watched": boolean,
      "watch_progress": float,
      "chapter": {
        "id": integer,
        "name_ar": "string",
        "name_en": "string"
      }
    }
  ],
  "pagination": {}
}
```

---

#### GET `/bundles/{id}/teachers/{teacher_id}/files`
Get all files/materials from a specific teacher in a bundle.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
[
  {
    "id": integer,
    "name": "string",
    "description": "string",
    "url": "string (URL)",
    "type": "string (pdf, doc, ppt, etc.)",
    "size": integer,
    "is_free": boolean,
    "download_count": integer,
    "chapter": {
      "id": integer,
      "name_ar": "string",
      "name_en": "string"
    }
  }
]
```

---

#### GET `/bundles/{id}/teachers/{teacher_id}/exams`
Get all exams from a specific teacher in a bundle.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
[
  {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "description": "string",
    "exam_type": {
      "id": integer,
      "name": "string"
    },
    "question_count": integer,
    "duration_minutes": integer,
    "passing_score": float,
    "attempts_allowed": integer,
    "student_attempts": integer,
    "best_score": float,
    "chapter": {
      "id": integer,
      "name_ar": "string",
      "name_en": "string"
    }
  }
]
```

---

#### GET `/bundles/{id}/teachers/{teacher_id}/chapters`
Get teacher's content organized by chapters.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
[
  {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "order": integer,
    "videos": [
      {
        "id": integer,
        "title": "string",
        "duration": "string",
        "is_free": boolean,
        "is_watched": boolean
      }
    ],
    "files": [
      {
        "id": integer,
        "name": "string",
        "type": "string",
        "is_free": boolean
      }
    ],
    "exams": [
      {
        "id": integer,
        "name_ar": "string",
        "question_count": integer
      }
    ]
  }
]
```

---

#### POST `/bundles/{id}/toggle-favorite`
Toggle bundle favorite status.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
{
  "is_favored": boolean
}
```

---

### 2.6 Subject Endpoints

#### GET `/subjects`
Get all subjects.

**Response:**
```json
[
  {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "icon": "string (URL)",
    "bundles_count": integer
  }
]
```

---

#### GET `/subjects/with-bundles`
Get subjects with their bundles.

**Response:**
```json
[
  {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "icon": "string (URL)",
    "bundles": [
      {
        "id": integer,
        "title": "string",
        "thumbnail": "string (URL)",
        "teachers_count": integer
      }
    ]
  }
]
```

---

#### GET `/subjects/{id}/favored-videos`
Get favorited videos for a subject.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
[
  {
    "id": integer,
    "title": "string",
    "thumbnail": "string (URL)",
    "teacher": {
      "id": integer,
      "name": "string"
    },
    "bundle": {
      "id": integer,
      "title": "string"
    }
  }
]
```

---

#### GET `/subjects/{id}/favored-files`
Get favorited files for a subject.

---

#### GET `/subjects/{id}/favored-bundles`
Get favorited bundles for a subject.

---

### 2.7 Video Endpoints

#### GET `/videos/{id}/with-details`
Get video with full details.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
{
  "id": integer,
  "title": "string",
  "description": "string",
  "duration": "string",
  "url": "string (URL)",
  "thumbnail": "string (URL)",
  "is_free": boolean,
  "like_count": integer,
  "view_count": integer,
  "watch_progress": float,
  "is_liked": boolean,
  "is_favored": boolean,
  "teacher": {
    "id": integer,
    "name": "string",
    "image": "string (URL)"
  },
  "bundle": {
    "id": integer,
    "title": "string"
  },
  "chapter": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string"
  },
  "next_video": {
    "id": integer,
    "title": "string"
  },
  "previous_video": {
    "id": integer,
    "title": "string"
  }
}
```

---

#### GET `/videos/{id}/comments`
Get comments for a video.

**Response:**
```json
[
  {
    "id": integer,
    "user_id": integer,
    "user_name": "string",
    "user_image": "string (URL)",
    "video_id": integer,
    "text": "string",
    "updated_at": "string (datetime)",
    "replies_count": integer
  }
]
```

---

#### GET `/videos/auth/favored`
Get all favorited videos for authenticated user.

---

#### POST `/videos/{id}/toggle-favorite`
Toggle video favorite status.

---

#### POST `/videos/{id}/toggle-like`
Toggle video like status.

---

#### POST `/videos/{id}/update-progress`
Update video watch progress.

**Headers:** `Authorization: Bearer {token}`

**Request Body:**
```json
{
  "progress_seconds": integer,
  "completed": boolean
}
```

---

### 2.8 File Endpoints

#### GET `/files/auth/favored`
Get all favorited files for authenticated user.

---

#### POST `/files/{id}/toggle-favorite`
Toggle file favorite status.

---

### 2.9 Teacher Endpoints (New)

#### GET `/teachers`
Get all teachers.

**Query Parameters:**
- `subject_id`: Filter by subject
- `search`: Search by name

**Response:**
```json
[
  {
    "id": integer,
    "name": "string",
    "image": "string (URL)",
    "bio": "string",
    "specialization": "string",
    "rating": float,
    "bundles_count": integer,
    "total_students": integer
  }
]
```

---

#### GET `/teachers/{id}`
Get teacher profile.

**Response:**
```json
{
  "id": integer,
  "name": "string",
  "image": "string (URL)",
  "bio": "string",
  "specialization": "string",
  "experience_years": integer,
  "rating": float,
  "reviews_count": integer,
  "total_students": integer,
  "total_videos": integer,
  "social_links": {},
  "bundles": [
    {
      "id": integer,
      "title": "string",
      "thumbnail": "string (URL)",
      "subject": {}
    }
  ]
}
```

---

#### GET `/teachers/{id}/reviews`
Get teacher reviews.

**Response:**
```json
[
  {
    "id": integer,
    "student": {
      "id": integer,
      "name": "string",
      "image": "string (URL)"
    },
    "rating": integer,
    "comment": "string",
    "created_at": "string (datetime)"
  }
]
```

---

#### POST `/teachers/{id}/review`
Submit a review for a teacher.

**Headers:** `Authorization: Bearer {token}`

**Request Body:**
```json
{
  "rating": integer (1-5),
  "comment": "string"
}
```

---

### 2.10 Comment Endpoints

#### GET `/comments`
Get all comments.

---

#### POST `/comments`
Create a new comment.

**Headers:** `Authorization: Bearer {token}`

**Request Body (FormData):**
```json
{
  "text": "string",
  "video_id": integer
}
```

---

#### GET `/comment-replays/{id}/comments`
Get replies for a comment.

---

#### POST `/comment-replays`
Create a reply to a comment.

**Request Body (FormData):**
```json
{
  "text": "string",
  "user_comment_id": integer
}
```

---

### 2.11 Review Endpoints

#### GET `/bundles/{id}/reviews`
Get reviews for a bundle.

**Response:**
```json
[
  {
    "id": integer,
    "student": {
      "id": integer,
      "name": "string",
      "image": "string (URL)"
    },
    "rating": integer,
    "comment": "string",
    "created_at": "string (datetime)"
  }
]
```

---

#### POST `/bundles/{id}/review`
Submit a review for a bundle.

**Headers:** `Authorization: Bearer {token}`

**Request Body:**
```json
{
  "rating": integer (1-5),
  "comment": "string"
}
```

---

### 2.12 Exam Endpoints

#### GET `/student-exam/last`
Get last exam taken by student.

---

#### GET `/subjects/{id}/exams/group-by-type`
Get exams for a subject grouped by type.

---

#### GET `/student-exam/start-exam`
Start a new exam.

**Headers:** `Authorization: Bearer {token}`

**Query Parameters:**
- `exam_id`: Exam ID
- `teacher_id`: Teacher ID
- `bundle_id`: Bundle ID

**Response:**
```json
{
  "student_exam_id": integer,
  "exam": {
    "id": integer,
    "name_ar": "string",
    "name_en": "string",
    "duration_minutes": integer
  },
  "questions": [
    {
      "id": integer,
      "score": float,
      "question": "string",
      "question_image": "string (URL, optional)",
      "choices": [
        {
          "id": integer,
          "answer": "string",
          "answer_image": "string (URL, optional)"
        }
      ]
    }
  ]
}
```

---

#### POST `/student-exam/check-exam`
Submit exam answers for checking.

**Headers:** `Authorization: Bearer {token}`

**Request Body (JSON):**
```json
{
  "student_exam_id": integer,
  "exam_questions": [
    {
      "question_id": integer,
      "selected_choice_id": integer
    }
  ]
}
```

**Response:**
```json
{
  "student_exam_id": integer,
  "student_score": float,
  "exam_score": float,
  "passed": boolean,
  "results": [
    {
      "question_id": integer,
      "is_correct": boolean,
      "correct_answer_id": integer
    }
  ]
}
```

---

### 2.13 Video Exam Endpoints

#### POST `/student-video-exam/start-exam`
Start a video exam.

---

#### POST `/student-video-exam/check-exam`
Check video exam answer.

---

### 2.14 IB Category Endpoints

#### GET `/ib-categories/by-type/question`
Get IB categories for information questions.

---

#### GET `/ib-categories/scientific-experiments-by-academic-status`
Get scientific experiment categories.

---

#### GET `/ib-categories/by-story-language`
Get story categories by language.

---

#### GET `/ib-scientific-experiments/by-category/{id}`
Get scientific experiments by category.

---

#### GET `/ib-scientific-experiments/by-subject/{id}`
Get scientific experiments by subject.

---

### 2.15 IB Question Endpoints

#### GET `/ib-questions/by-category-and-level`
Get IB questions by category and level.

---

#### GET `/ib-questions/{id}`
Get specific IB question.

---

### 2.16 IB Story Endpoints

#### GET `/ib-stories/categories/{id}/start-exam`
Start a random story exam.

---

### 2.17 Ministerial Question Endpoints

#### GET `/ministerial-question`
Get all ministerial questions.

---

#### GET `/ministerial-question/{id}`
Get specific ministerial question.

---

### 2.18 Payment & Purchase Endpoints

#### GET `/bundles/{id}/purchase-options`
Get purchase options for a bundle.

**Response:**
```json
{
  "bundle": {
    "id": integer,
    "title": "string",
    "price": float,
    "original_price": float,
    "discount_percentage": float,
    "currency": "string (IQD)"
  },
  "payment_methods": [
    {
      "id": "activation_code",
      "name_ar": "كود التفعيل",
      "name_en": "Activation Code",
      "is_available": true
    },
    {
      "id": "zain_cash",
      "name_ar": "زين كاش",
      "name_en": "Zain Cash",
      "is_available": true
    },
    {
      "id": "asia_hawala",
      "name_ar": "آسيا حوالة",
      "name_en": "Asia Hawala",
      "is_available": true
    },
    {
      "id": "credit_card",
      "name_ar": "بطاقة ائتمان",
      "name_en": "Credit Card",
      "is_available": false
    }
  ],
  "subscription_options": [
    {
      "id": integer,
      "duration_days": 30,
      "duration_label_ar": "شهر واحد",
      "duration_label_en": "1 Month",
      "price": float,
      "original_price": float
    },
    {
      "id": integer,
      "duration_days": 90,
      "duration_label_ar": "3 أشهر",
      "duration_label_en": "3 Months",
      "price": float,
      "original_price": float
    },
    {
      "id": integer,
      "duration_days": 365,
      "duration_label_ar": "سنة كاملة",
      "duration_label_en": "1 Year",
      "price": float,
      "original_price": float
    }
  ]
}
```

---

#### POST `/bundles/{id}/purchase`
Initiate purchase for a bundle.

**Headers:** `Authorization: Bearer {token}`

**Request Body:**
```json
{
  "subscription_option_id": integer,
  "payment_method": "string (activation_code, zain_cash, asia_hawala, credit_card)"
}
```

**Response:**
```json
{
  "order_id": "string",
  "status": "pending",
  "payment_url": "string (URL for external payment)",
  "payment_instructions": {
    "ar": "string",
    "en": "string"
  },
  "expires_at": "string (datetime)"
}
```

---

#### POST `/orders/{order_id}/verify-payment`
Verify payment completion.

**Headers:** `Authorization: Bearer {token}`

**Request Body:**
```json
{
  "transaction_id": "string (optional)",
  "payment_reference": "string (optional)"
}
```

**Response:**
```json
{
  "status": "string (success, failed, pending)",
  "subscription": {
    "id": integer,
    "bundle_id": integer,
    "start_date": "string",
    "end_date": "string"
  },
  "message": "string"
}
```

---

#### POST `/bundles/{id}/redeem-code`
Redeem activation code for a bundle.

**Headers:** `Authorization: Bearer {token}`

**Request Body:**
```json
{
  "code": "string"
}
```

**Response:**
```json
{
  "success": true,
  "subscription": {
    "id": integer,
    "bundle_id": integer,
    "start_date": "string",
    "end_date": "string",
    "bundle": {
      "id": integer,
      "title": "string"
    }
  },
  "message": "تم تفعيل الاشتراك بنجاح"
}
```

**Error Response (Invalid Code):**
```json
{
  "success": false,
  "message": "كود التفعيل غير صالح أو مستخدم مسبقاً",
  "error_code": "INVALID_CODE"
}
```

---

#### GET `/orders`
Get user's order history.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
[
  {
    "id": "string",
    "bundle": {
      "id": integer,
      "title": "string",
      "thumbnail": "string (URL)"
    },
    "amount": float,
    "payment_method": "string",
    "status": "string (completed, pending, failed, refunded)",
    "created_at": "string (datetime)"
  }
]
```

---

#### GET `/orders/{id}`
Get order details.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
{
  "id": "string",
  "bundle": {},
  "subscription_option": {},
  "amount": float,
  "currency": "string",
  "payment_method": "string",
  "payment_reference": "string",
  "status": "string",
  "subscription": {},
  "created_at": "string",
  "paid_at": "string"
}
```

---

### 2.19 Subscription Endpoints

#### GET `/subscriptions`
Get user's active subscriptions.

**Headers:** `Authorization: Bearer {token}`

**Response:**
```json
[
  {
    "id": integer,
    "start_date": "string (date)",
    "end_date": "string (date)",
    "days_remaining": integer,
    "status": "string (active, expired, cancelled)",
    "bundle": {
      "id": integer,
      "title": "string",
      "thumbnail": "string (URL)",
      "teachers_count": integer
    },
    "auto_renew": boolean
  }
]
```

---

#### GET `/subscription-packages`
Get available subscription packages.

**Query Parameters:**
- `status`: Status filter (1 for active)
- `page`: Page number

**Response:**
```json
{
  "data": [
    {
      "id": integer,
      "name": "string",
      "description": "string",
      "price": float,
      "duration_days": integer,
      "bundles": [
        {
          "id": integer,
          "title": "string"
        }
      ],
      "features": ["string"]
    }
  ],
  "pagination": {}
}
```

---

#### POST `/subscriptions`
Activate subscription with code (legacy endpoint).

**Headers:** `Authorization: Bearer {token}`

**Request Body (FormData):**
```json
{
  "code": "string"
}
```

---

### 2.19 User Session Endpoints

#### GET `/user-sessions/for-auth-user`
Get user's active sessions.

---

#### POST `/user-sessions/update-or-create`
Create or update user session.

---

#### DELETE `/user-sessions/{id}`
Delete a user session.

---

### 2.20 Location Endpoints

#### GET `/governorates`
Get all governorates with cities.

---

#### GET `/schools/by-city/{id}`
Get schools by city.

---

#### GET `/stages`
Get all academic stages.

---

### 2.21 Notification Endpoints

#### GET `/notifications/for-auth-user`
Get user's notifications.

---

### 2.22 OAPS Endpoints

#### GET `/oaps/active-oaps`
Get active OAPS (promotional content).

---

### 2.23 Study Schedule Endpoints

#### GET `/study-schedules`
Get study schedules.

---

#### GET `/time-managements`
Get time management resources.

---

### 2.24 Settings Endpoints

#### GET `/settings/find-by-key/{key}`
Get setting value by key.

---

## 3. Data Models & Response Structures

### 3.1 New Core Data Models

#### Bundle Model
```json
{
  "id": integer,
  "title": "string",
  "description": "string",
  "thumbnail": "string (URL)",
  "promo_video_url": "string (URL, optional)",
  "subject_id": integer,
  "stage_id": integer,
  "price": float,
  "is_free": boolean,
  "status": "string (draft, published, archived)",
  "rating": float,
  "students_count": integer,
  "favorite_count": integer,
  "created_at": "string (datetime)",
  "updated_at": "string (datetime)"
}
```

#### Teacher Model
```json
{
  "id": integer,
  "user_id": integer,
  "name": "string",
  "email": "string",
  "phone_number": "string",
  "image": "string (URL)",
  "bio": "string",
  "specialization": "string",
  "experience_years": integer,
  "rating": float,
  "social_links": {
    "youtube": "string",
    "facebook": "string",
    "twitter": "string",
    "website": "string"
  },
  "status": "string",
  "created_at": "string (datetime)"
}
```

#### Bundle_Teacher (Pivot/Junction) Model
```json
{
  "id": integer,
  "bundle_id": integer,
  "teacher_id": integer,
  "order": integer,
  "is_primary": boolean,
  "created_at": "string (datetime)"
}
```

#### Teacher Content Model (Videos, Files, Exams now linked to Teacher within Bundle)
```json
{
  "video": {
    "id": integer,
    "bundle_id": integer,
    "teacher_id": integer,
    "chapter_id": integer,
    "title": "string",
    "description": "string",
    "url": "string (URL)",
    "thumbnail": "string (URL)",
    "duration": "string",
    "is_free": boolean,
    "order": integer
  },
  "file": {
    "id": integer,
    "bundle_id": integer,
    "teacher_id": integer,
    "chapter_id": integer,
    "name": "string",
    "description": "string",
    "url": "string (URL)",
    "type": "string",
    "size": integer,
    "is_free": boolean
  },
  "exam": {
    "id": integer,
    "bundle_id": integer,
    "teacher_id": integer,
    "chapter_id": integer,
    "name_ar": "string",
    "name_en": "string",
    "exam_type_id": integer,
    "question_count": integer,
    "duration_minutes": integer,
    "passing_score": float
  }
}
```

#### Chapter Model (Organizes content within a teacher's bundle)
```json
{
  "id": integer,
  "bundle_id": integer,
  "teacher_id": integer,
  "name_ar": "string",
  "name_en": "string",
  "description": "string",
  "order": integer
}
```

### 3.2 Common Response Patterns

**Success Response:**
```json
{
  "success": true,
  "data": {},
  "message": "string"
}
```

**Error Response:**
```json
{
  "success": false,
  "message": "Error description",
  "errors": {
    "field_name": ["Error message"]
  }
}
```

**Paginated Response:**
```json
{
  "data": [],
  "pagination": {
    "total": integer,
    "count": integer,
    "per_page": integer,
    "current_page": integer,
    "total_pages": integer
  }
}
```

### 3.3 Field Naming Convention

- Use **snake_case** for all JSON fields
- Provide both Arabic and English versions for text:
  - `name_ar`, `name_en`
  - `title_ar`, `title_en`
  - `description_ar`, `description_en`

### 3.4 Date/Time Format

- Use ISO 8601 format: `YYYY-MM-DDTHH:mm:ssZ`

---

## 4. Error Handling

### HTTP Status Codes

| Code | Description | Action |
|------|-------------|--------|
| 200 | Success | Return data |
| 201 | Created | Return created resource |
| 400 | Bad Request | Return validation errors |
| 401 | Unauthorized | Token invalid/expired |
| 403 | Forbidden | Access denied |
| 404 | Not Found | Resource not found |
| 422 | Unprocessable Entity | Validation failed |
| 500 | Server Error | Internal error |

---

## 5. File Upload Requirements

### Supported Operations

1. **Student Registration** - Profile image upload
2. **Video Upload** - Video file + thumbnail
3. **File Upload** - PDF, DOC, PPT, etc.
4. **Teacher Image** - Profile image

### File Upload Specifications

- **Content-Type:** `multipart/form-data`
- **Supported Image Types:** JPEG, PNG, GIF
- **Supported Video Types:** MP4, WebM, MOV
- **Supported Document Types:** PDF, DOC, DOCX, PPT, PPTX, XLS, XLSX
- **Max File Size:**
  - Images: 5MB
  - Videos: 500MB
  - Documents: 50MB

---

## 6. Dashboard/Admin Panel Requirements

### 6.1 Dashboard Authentication

#### POST `/admin/login`
Admin login endpoint.

#### POST `/admin/logout`
Admin logout.

#### GET `/admin/me`
Get current admin profile.

#### POST `/admin/change-password`
Change admin password.

---

### 6.2 Dashboard Statistics

#### GET `/admin/dashboard/statistics`
Get dashboard overview statistics.

**Response:**
```json
{
  "total_students": integer,
  "active_students": integer,
  "total_bundles": integer,
  "total_teachers": integer,
  "total_videos": integer,
  "total_exams": integer,
  "total_subscriptions": integer,
  "active_subscriptions": integer,
  "total_revenue": float,
  "new_students_today": integer,
  "new_students_this_week": integer,
  "new_students_this_month": integer
}
```

---

### 6.3 Student Management (CRUD)

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/students` | GET | List all students with pagination and filters |
| `/admin/students/{id}` | GET | Get student details |
| `/admin/students` | POST | Create a new student |
| `/admin/students/{id}` | PUT | Update student information |
| `/admin/students/{id}` | DELETE | Delete a student |
| `/admin/students/{id}/ban` | POST | Ban a student |
| `/admin/students/{id}/unban` | POST | Unban a student |
| `/admin/students/{id}/reset-password` | POST | Reset student password |
| `/admin/students/bulk-delete` | POST | Bulk delete students |
| `/admin/students/export` | GET | Export students to CSV/Excel |

---

### 6.4 Teacher Management (CRUD)

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/teachers` | GET | List all teachers |
| `/admin/teachers/{id}` | GET | Get teacher details with bundles |
| `/admin/teachers` | POST | Create a new teacher |
| `/admin/teachers/{id}` | PUT | Update teacher |
| `/admin/teachers/{id}` | DELETE | Delete teacher |
| `/admin/teachers/{id}/bundles` | GET | Get teacher's bundles |

#### POST `/admin/teachers`
Create a new teacher.

**Request Body (Multipart FormData):**
```json
{
  "name": "string",
  "email": "string",
  "phone_number": "string",
  "password": "string",
  "image": "file",
  "bio": "string",
  "specialization": "string",
  "experience_years": integer,
  "social_links": {
    "youtube": "string",
    "facebook": "string",
    "twitter": "string",
    "website": "string"
  },
  "status": "string"
}
```

---

### 6.5 Subject Management (CRUD)

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/subjects` | GET | List all subjects |
| `/admin/subjects/{id}` | GET | Get subject details with bundles |
| `/admin/subjects` | POST | Create a new subject |
| `/admin/subjects/{id}` | PUT | Update subject |
| `/admin/subjects/{id}` | DELETE | Delete subject |
| `/admin/subjects/reorder` | POST | Reorder subjects |

---

### 6.6 Bundle Management (CRUD) - Previously Course

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/bundles` | GET | List all bundles |
| `/admin/bundles/{id}` | GET | Get bundle details with teachers |
| `/admin/bundles` | POST | Create a new bundle |
| `/admin/bundles/{id}` | PUT | Update bundle |
| `/admin/bundles/{id}` | DELETE | Delete bundle |
| `/admin/bundles/{id}/publish` | POST | Publish a draft bundle |
| `/admin/bundles/{id}/archive` | POST | Archive a bundle |
| `/admin/bundles/{id}/duplicate` | POST | Duplicate a bundle |

#### POST `/admin/bundles`
Create a new bundle.

**Request Body (Multipart FormData):**
```json
{
  "title": "string",
  "description": "string",
  "thumbnail": "file",
  "promo_video_url": "string (optional)",
  "subject_id": integer,
  "stage_id": integer,
  "price": float,
  "is_free": boolean,
  "status": "string (draft, published, archived)"
}
```

---

### 6.7 Bundle-Teacher Assignment

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/bundles/{id}/teachers` | GET | Get teachers assigned to bundle |
| `/admin/bundles/{id}/teachers` | POST | Assign teacher(s) to bundle |
| `/admin/bundles/{id}/teachers/{teacher_id}` | DELETE | Remove teacher from bundle |
| `/admin/bundles/{id}/teachers/reorder` | POST | Reorder teachers in bundle |

#### POST `/admin/bundles/{id}/teachers`
Assign teachers to a bundle.

**Request Body:**
```json
{
  "teacher_ids": [integer],
  "primary_teacher_id": integer (optional)
}
```

---

### 6.8 Teacher Content Management (Within Bundle)

#### Videos

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos` | GET | List teacher's videos in bundle |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos` | POST | Add video to teacher's content |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos/{id}` | PUT | Update video |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos/{id}` | DELETE | Delete video |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos/reorder` | POST | Reorder videos |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos/bulk-upload` | POST | Bulk upload videos |

#### POST `/admin/bundles/{bundle_id}/teachers/{teacher_id}/videos`
Add video to teacher's content.

**Request Body (Multipart FormData):**
```json
{
  "title": "string",
  "description": "string",
  "video": "file (video)",
  "thumbnail": "file (image, optional)",
  "chapter_id": integer (optional),
  "is_free": boolean,
  "order": integer,
  "status": "string"
}
```

#### Files

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/files` | GET | List teacher's files in bundle |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/files` | POST | Add file to teacher's content |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/files/{id}` | PUT | Update file |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/files/{id}` | DELETE | Delete file |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/files/bulk-upload` | POST | Bulk upload files |

#### Exams

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/exams` | GET | List teacher's exams in bundle |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/exams` | POST | Create exam for teacher |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/exams/{id}` | PUT | Update exam |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/exams/{id}` | DELETE | Delete exam |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/exams/{id}/duplicate` | POST | Duplicate exam |

---

### 6.9 Chapter Management (Within Teacher's Bundle Content)

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/chapters` | GET | List chapters |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/chapters` | POST | Create chapter |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/chapters/{id}` | PUT | Update chapter |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/chapters/{id}` | DELETE | Delete chapter |
| `/admin/bundles/{bundle_id}/teachers/{teacher_id}/chapters/reorder` | POST | Reorder chapters |

#### POST `/admin/bundles/{bundle_id}/teachers/{teacher_id}/chapters`
Create a chapter.

**Request Body:**
```json
{
  "name_ar": "string",
  "name_en": "string",
  "description": "string",
  "order": integer
}
```

---

### 6.10 Exam Question Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/exams/{exam_id}/questions` | GET | List questions |
| `/admin/exams/{exam_id}/questions` | POST | Add question |
| `/admin/questions/{id}` | PUT | Update question |
| `/admin/questions/{id}` | DELETE | Delete question |
| `/admin/exams/{exam_id}/questions/reorder` | POST | Reorder questions |
| `/admin/exams/{exam_id}/questions/bulk-import` | POST | Bulk import from CSV/Excel |

---

### 6.11 Exam Types Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/exam-types` | GET | List exam types |
| `/admin/exam-types` | POST | Create exam type |
| `/admin/exam-types/{id}` | PUT | Update exam type |
| `/admin/exam-types/{id}` | DELETE | Delete exam type |

---

### 6.12 IB Category Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/ib-categories` | GET | List all IB categories |
| `/admin/ib-categories/{id}` | GET | Get IB category details |
| `/admin/ib-categories` | POST | Create IB category |
| `/admin/ib-categories/{id}` | PUT | Update IB category |
| `/admin/ib-categories/{id}` | DELETE | Delete IB category |

---

### 6.13 IB Question Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/ib-questions` | GET | List all IB questions |
| `/admin/ib-questions` | POST | Create IB question |
| `/admin/ib-questions/{id}` | PUT | Update IB question |
| `/admin/ib-questions/{id}` | DELETE | Delete IB question |
| `/admin/ib-questions/bulk-import` | POST | Bulk import IB questions |

---

### 6.14 IB Story Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/ib-stories` | GET | List all IB stories |
| `/admin/ib-stories/{id}` | GET | Get story with questions |
| `/admin/ib-stories` | POST | Create IB story |
| `/admin/ib-stories/{id}` | PUT | Update story |
| `/admin/ib-stories/{id}` | DELETE | Delete story |

---

### 6.15 IB Scientific Experiment Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/ib-scientific-experiments` | GET | List all experiments |
| `/admin/ib-scientific-experiments` | POST | Create experiment |
| `/admin/ib-scientific-experiments/{id}` | PUT | Update experiment |
| `/admin/ib-scientific-experiments/{id}` | DELETE | Delete experiment |

---

### 6.16 Ministerial Question Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/ministerial-questions` | GET | List all ministerial questions |
| `/admin/ministerial-questions` | POST | Create ministerial question |
| `/admin/ministerial-questions/{id}` | PUT | Update ministerial question |
| `/admin/ministerial-questions/{id}` | DELETE | Delete ministerial question |

---

### 6.17 Subscription Package Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/subscription-packages` | GET | List all subscription packages |
| `/admin/subscription-packages` | POST | Create subscription package |
| `/admin/subscription-packages/{id}` | PUT | Update package |
| `/admin/subscription-packages/{id}` | DELETE | Delete package |

#### POST `/admin/subscription-packages`
Create subscription package.

**Request Body:**
```json
{
  "name": "string",
  "description": "string",
  "price": float,
  "duration_days": integer,
  "bundle_ids": [integer],
  "features": ["string"],
  "status": "string"
}
```

---

### 6.18 Payment & Order Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/orders` | GET | List all orders with filters |
| `/admin/orders/{id}` | GET | Get order details |
| `/admin/orders/{id}/refund` | POST | Refund an order |
| `/admin/orders/{id}/cancel` | POST | Cancel a pending order |
| `/admin/orders/export` | GET | Export orders to CSV/Excel |
| `/admin/payments/statistics` | GET | Payment statistics |

#### GET `/admin/orders`
List all orders.

**Query Parameters:**
- `page`, `per_page`
- `status`: completed, pending, failed, refunded
- `payment_method`: activation_code, zain_cash, etc.
- `from`, `to`: Date range
- `student_id`: Filter by student
- `bundle_id`: Filter by bundle

**Response:**
```json
{
  "data": [
    {
      "id": "string",
      "order_number": "string",
      "student": {
        "id": integer,
        "name": "string",
        "phone": "string"
      },
      "bundle": {
        "id": integer,
        "title": "string"
      },
      "amount": float,
      "currency": "IQD",
      "payment_method": "string",
      "payment_reference": "string",
      "status": "string",
      "created_at": "string",
      "paid_at": "string"
    }
  ],
  "pagination": {},
  "summary": {
    "total_orders": integer,
    "total_revenue": float,
    "completed_orders": integer,
    "pending_orders": integer
  }
}
```

---

#### GET `/admin/payments/statistics`
Get payment statistics.

**Query Parameters:**
- `from`, `to`: Date range
- `group_by`: day, week, month

**Response:**
```json
{
  "total_revenue": float,
  "total_orders": integer,
  "completed_orders": integer,
  "pending_orders": integer,
  "failed_orders": integer,
  "refunded_orders": integer,
  "refunded_amount": float,
  "revenue_by_payment_method": {
    "activation_code": float,
    "zain_cash": float,
    "asia_hawala": float
  },
  "revenue_by_bundle": [
    {
      "bundle_id": integer,
      "bundle_title": "string",
      "revenue": float,
      "orders_count": integer
    }
  ],
  "chart_data": {
    "labels": ["string"],
    "revenue": [float],
    "orders": [integer]
  }
}
```

---

### 6.19 Activation Code Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/activation-codes` | GET | List all activation codes |
| `/admin/activation-codes` | POST | Generate activation codes |
| `/admin/activation-codes/{id}` | GET | Get code details |
| `/admin/activation-codes/{id}` | DELETE | Delete unused code |
| `/admin/activation-codes/bulk-delete` | POST | Bulk delete unused codes |
| `/admin/activation-codes/export` | GET | Export codes to CSV |

#### POST `/admin/activation-codes`
Generate activation codes.

**Request Body:**
```json
{
  "bundle_id": integer,
  "duration_days": integer,
  "quantity": integer,
  "prefix": "string (optional)",
  "expires_at": "string (datetime, optional)"
}
```

**Response:**
```json
{
  "success": true,
  "codes": [
    {
      "id": integer,
      "code": "string",
      "bundle_id": integer,
      "duration_days": integer,
      "expires_at": "string"
    }
  ],
  "count": integer
}
```

---

#### GET `/admin/activation-codes`
List activation codes.

**Query Parameters:**
- `page`, `per_page`
- `bundle_id`: Filter by bundle
- `status`: unused, used, expired

**Response:**
```json
{
  "data": [
    {
      "id": integer,
      "code": "string",
      "bundle": {
        "id": integer,
        "title": "string"
      },
      "duration_days": integer,
      "status": "string",
      "used_by": {
        "id": integer,
        "name": "string",
        "phone": "string"
      },
      "used_at": "string (datetime)",
      "expires_at": "string (datetime)",
      "created_at": "string"
    }
  ],
  "pagination": {},
  "summary": {
    "total": integer,
    "unused": integer,
    "used": integer,
    "expired": integer
  }
}
```

---

### 6.19 Student Subscription Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/subscriptions` | GET | List all student subscriptions |
| `/admin/subscriptions` | POST | Manually assign subscription |
| `/admin/subscriptions/{id}` | PUT | Update subscription |
| `/admin/subscriptions/{id}` | DELETE | Cancel subscription |

---

### 6.20 Location Management

#### Governorates
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/governorates` | GET | List all governorates |
| `/admin/governorates` | POST | Create governorate |
| `/admin/governorates/{id}` | PUT | Update governorate |
| `/admin/governorates/{id}` | DELETE | Delete governorate |

#### Cities
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/cities` | GET | List all cities |
| `/admin/cities` | POST | Create city |
| `/admin/cities/{id}` | PUT | Update city |
| `/admin/cities/{id}` | DELETE | Delete city |

#### Schools
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/schools` | GET | List all schools |
| `/admin/schools` | POST | Create school |
| `/admin/schools/{id}` | PUT | Update school |
| `/admin/schools/{id}` | DELETE | Delete school |
| `/admin/schools/bulk-import` | POST | Bulk import schools |

#### Stages
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/stages` | GET | List all academic stages |
| `/admin/stages` | POST | Create stage |
| `/admin/stages/{id}` | PUT | Update stage |
| `/admin/stages/{id}` | DELETE | Delete stage |

---

### 6.21 Notification Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/notifications` | GET | List all notifications |
| `/admin/notifications` | POST | Create and send notification |
| `/admin/notifications/{id}` | GET | Get notification details |
| `/admin/notifications/{id}` | DELETE | Delete notification |
| `/admin/notifications/{id}/resend` | POST | Resend notification |

---

### 6.22 OAPS (Promotional Banner) Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/oaps` | GET | List all OAPS |
| `/admin/oaps` | POST | Create OAPS |
| `/admin/oaps/{id}` | PUT | Update OAPS |
| `/admin/oaps/{id}` | DELETE | Delete OAPS |
| `/admin/oaps/reorder` | POST | Reorder OAPS |

---

### 6.23 Study Schedule & Time Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/study-schedules` | GET | List study schedules |
| `/admin/study-schedules` | POST | Create study schedule |
| `/admin/study-schedules/{id}` | PUT | Update study schedule |
| `/admin/study-schedules/{id}` | DELETE | Delete study schedule |
| `/admin/time-managements` | GET | List time management resources |
| `/admin/time-managements` | POST | Create resource |
| `/admin/time-managements/{id}` | PUT | Update resource |
| `/admin/time-managements/{id}` | DELETE | Delete resource |

---

### 6.24 Comment Moderation

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/comments` | GET | List all comments for moderation |
| `/admin/comments/{id}/approve` | PUT | Approve comment |
| `/admin/comments/{id}/reject` | PUT | Reject comment |
| `/admin/comments/{id}` | DELETE | Delete comment |
| `/admin/comments/bulk-approve` | POST | Bulk approve comments |
| `/admin/comments/bulk-delete` | POST | Bulk delete comments |

---

### 6.25 Review Moderation

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/reviews` | GET | List all reviews |
| `/admin/reviews/{id}/approve` | PUT | Approve review |
| `/admin/reviews/{id}/reject` | PUT | Reject review |
| `/admin/reviews/{id}` | DELETE | Delete review |

---

### 6.26 Settings Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/settings` | GET | Get all settings |
| `/admin/settings` | PUT | Update settings (batch) |
| `/admin/settings/{key}` | PUT | Update single setting |

---

### 6.27 Admin User Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/admins` | GET | List admin users |
| `/admin/admins` | POST | Create admin user |
| `/admin/admins/{id}` | PUT | Update admin |
| `/admin/admins/{id}` | DELETE | Delete admin |

---

### 6.28 Role & Permission Management

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/roles` | GET | List roles |
| `/admin/roles` | POST | Create role |
| `/admin/roles/{id}` | PUT | Update role |
| `/admin/roles/{id}` | DELETE | Delete role |
| `/admin/permissions` | GET | List all available permissions |

---

### 6.29 Reports & Analytics

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/reports/students` | GET | Student analytics report |
| `/admin/reports/subscriptions` | GET | Subscription analytics |
| `/admin/reports/bundles` | GET | Bundle performance analytics |
| `/admin/reports/teachers` | GET | Teacher performance analytics |
| `/admin/reports/exams` | GET | Exam performance analytics |
| `/admin/reports/revenue` | GET | Revenue report |
| `/admin/reports/engagement` | GET | User engagement metrics |
| `/admin/reports/export` | GET | Export reports |

---

### 6.30 Activity Logs

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/activity-logs` | GET | View admin activity logs |

---

### 6.31 System Health & Maintenance

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/admin/system/health` | GET | System health check |
| `/admin/system/maintenance/enable` | POST | Enable maintenance mode |
| `/admin/system/maintenance/disable` | POST | Disable maintenance mode |
| `/admin/system/cache/clear` | POST | Clear system cache |

---

## Database Schema

### Core Tables Required:

```
-- Users & Auth
users
students
teachers
admins
roles
permissions
admin_permissions
user_sessions

-- Content Structure (New Bundle-Teacher Model)
subjects
stages
bundles
bundle_teachers (pivot: bundle_id, teacher_id, order, is_primary)
chapters (bundle_id, teacher_id, name, order)
videos (bundle_id, teacher_id, chapter_id, ...)
files (bundle_id, teacher_id, chapter_id, ...)
video_views
video_likes
video_progress

-- Exams
exams (bundle_id, teacher_id, chapter_id, exam_type_id, ...)
exam_types
exam_questions
exam_choices
student_exams
student_exam_answers

-- IB System
ib_categories
ib_questions
ib_question_choices
ib_stories
ib_story_questions
ib_scientific_experiments

-- Ministerial
ministerial_questions

-- Subscriptions & Payments
subscription_options (bundle_id, duration_days, price, original_price)
activation_codes (bundle_id, code, duration_days, status, used_by, used_at, expires_at)
orders (student_id, bundle_id, subscription_option_id, amount, payment_method, status, paid_at)
student_subscriptions (student_id, bundle_id, order_id, start_date, end_date, status)
payment_methods (id, name_ar, name_en, is_available, config)

-- Location
governorates
cities
schools

-- Communication
notifications
user_notifications
comments
comment_replies
reviews (bundle reviews)
teacher_reviews

-- Misc
oaps
study_schedules
time_managements
settings
activity_logs
favorites (polymorphic: bundle, video, file)
```

---

## Summary

### Total Endpoints: 240+

### New Architecture Highlights:

1. **Bundle** replaces Course - acts as a container for multiple teachers
2. **Teachers** are assigned to bundles and manage their own content
3. **Content hierarchy**: Bundle → Teacher → Chapters → Videos/Files/Exams
4. **Flexible content**: Each teacher in a bundle has independent content
5. **Reviews**: Separate reviews for bundles and teachers
6. **Stage-based browsing**: Students select stage during registration, see bundles for their stage
7. **Complete payment flow**: Support for activation codes + online payment methods
8. **Order management**: Full order tracking and payment statistics

### Entity Management Summary:

| Entity | List | Create | Read | Update | Delete | Extra |
|--------|------|--------|------|--------|--------|-------|
| Students | ✅ | ✅ | ✅ | ✅ | ✅ | Ban, Export, Bulk |
| Teachers | ✅ | ✅ | ✅ | ✅ | ✅ | Assign to Bundles |
| Subjects | ✅ | ✅ | ✅ | ✅ | ✅ | Reorder |
| Bundles | ✅ | ✅ | ✅ | ✅ | ✅ | Publish, Archive, Duplicate |
| Bundle-Teachers | ✅ | ✅ | - | - | ✅ | Reorder, Set Primary |
| Chapters | ✅ | ✅ | ✅ | ✅ | ✅ | Reorder |
| Videos | ✅ | ✅ | ✅ | ✅ | ✅ | Reorder, Bulk Upload |
| Files | ✅ | ✅ | ✅ | ✅ | ✅ | Bulk Upload |
| Exams | ✅ | ✅ | ✅ | ✅ | ✅ | Duplicate |
| Orders | ✅ | - | ✅ | - | - | Refund, Cancel, Export |
| Activation Codes | ✅ | ✅ | ✅ | - | ✅ | Generate, Export, Bulk |
| Subscriptions | ✅ | ✅ | ✅ | ✅ | ✅ | Extend, Cancel |
| All other entities... | Full CRUD as before |

---

**Document Version:** 2.0
**Generated:** December 2024
**Total API Endpoints:** 220+
