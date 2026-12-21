<?php

use App\Http\Controllers\Api\AdminController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\ExamController;
use App\Http\Controllers\Api\InstructorController;
use Illuminate\Support\Facades\Route;

/**
 * ============================================================================
 * ملف: routes/api.php
 * الوظيفة: تعريف جميع مسارات الواجهة البرمجية (RESTful API Endpoints) للنظام،
 *          وتقسيمها إلى مسارات عامة ومسارات محمية برمز المصادقة (Sanctum)
 *          حسب دور المستخدم (محاضر، طالب، مدير نظام).
 * ============================================================================
 */

// 1. مسارات عامة لا تتطلب تسجيل دخول مسبق (تسجيل الدخول وإنشاء حساب طالب)
Route::post('/login', [AuthController::class, 'login']);
Route::post('/register', [AuthController::class, 'register']);

// 2. مسارات محمية تتطلب رمز مصادقة صالح (Bearer Token عبر Laravel Sanctum)
Route::middleware('auth:sanctum')->group(function () {

    // مسارات الجلسة والملف الشخصي المشتركة لجميع الأدوار
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::put('/profile', [AuthController::class, 'updateProfile']);

    // إدارة المساقات الدراسية
    Route::get('/courses', [InstructorController::class, 'getCourses']);
    Route::post('/courses', [InstructorController::class, 'storeCourse']);

    // ------------------------------------------------------------------------
    // 3. مسارات المحاضر (Instructor API Routes)
    // ------------------------------------------------------------------------
    Route::prefix('instructor')->group(function () {
        // إنشاء وتعديل وحذف ونشر الاختبارات
        Route::get('/quizzes', [InstructorController::class, 'getQuizzes']);
        Route::post('/quizzes', [InstructorController::class, 'storeQuiz']);
        Route::put('/quizzes/{id}', [InstructorController::class, 'updateQuiz']);
        Route::delete('/quizzes/{id}', [InstructorController::class, 'deleteQuiz']);
        Route::post('/quizzes/{id}/questions', [InstructorController::class, 'syncQuizQuestions']);
        Route::post('/quizzes/{id}/release-results', [InstructorController::class, 'releaseQuizResults']);
        Route::post('/quizzes/{id}/toggle-answers', [InstructorController::class, 'toggleQuizAnswers']);

        // إدارة بنك الأسئلة (إضافة، عرض، تعديل، وحذف)
        Route::get('/questions', [InstructorController::class, 'getQuestions']);
        Route::post('/questions', [InstructorController::class, 'storeQuestion']);
        Route::put('/questions/{id}', [InstructorController::class, 'updateQuestion']);
        Route::delete('/questions/{id}', [InstructorController::class, 'deleteQuestion']);

        // مراجعة نتائج الطلاب وتصحيح الأسئلة المقالية يدوياً
        Route::get('/results', [InstructorController::class, 'getResults']);
        Route::get('/attempts/{attemptId}/review', [InstructorController::class, 'reviewAttempt']);
        Route::post('/attempts/{attemptId}/grade', [InstructorController::class, 'gradeEssayAnswers']);
    });

    // ------------------------------------------------------------------------
    // 4. مسارات الطالب (Student API Routes)
    // ------------------------------------------------------------------------
    Route::prefix('student')->group(function () {
        // عرض الاختبارات المتاحة وبدء جلسة الامتحان
        Route::get('/quizzes', [ExamController::class, 'availableQuizzes']);
        Route::post('/quizzes/{id}/start', [ExamController::class, 'startExam']);

        // المراقبة الذكية، نبض الاتصال (Heartbeat)، وتسليم الإجابات
        Route::post('/attempts/{attemptId}/behavior', [ExamController::class, 'logBehavior']);
        Route::post('/attempts/{attemptId}/heartbeat', [ExamController::class, 'heartbeat']);
        Route::post('/attempts/{attemptId}/submit', [ExamController::class, 'submitExam']);

        // عرض سجل الدرجات ومراجعة الإجابات عند السماح بها
        Route::get('/results', [ExamController::class, 'myResults']);
        Route::get('/attempts/{attemptId}/review', [ExamController::class, 'reviewAttempt']);
    });

    // ------------------------------------------------------------------------
    // 5. مسارات مدير النظام (Admin API Routes)
    // ------------------------------------------------------------------------
    Route::prefix('admin')->group(function () {
        // الإحصائيات العامة وإدارة حسابات المستخدمين
        Route::get('/stats', [AdminController::class, 'dashboardStats']);
        Route::get('/users', [AdminController::class, 'getUsers']);
        Route::post('/users', [AdminController::class, 'storeUser']);
        Route::put('/users/{id}', [AdminController::class, 'updateUser']);
        Route::delete('/users/{id}', [AdminController::class, 'deleteUser']);

        // الرقابة على الاختبارات والنتائج وتوليد النسخ الاحتياطية لقاعدة البيانات
        Route::get('/quizzes', [AdminController::class, 'getAllQuizzes']);
        Route::delete('/quizzes/{id}', [AdminController::class, 'deleteQuiz']);
        Route::get('/results', [AdminController::class, 'getAllResults']);
        Route::get('/attempts/{attemptId}/review', [InstructorController::class, 'reviewAttempt']);
        Route::post('/backups', [AdminController::class, 'createBackup']);
    });
});
