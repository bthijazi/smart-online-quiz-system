<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

/**
 * ============================================================================
 * ملف: database/seeders/DatabaseSeeder.php
 * الوظيفة: تهيئة قاعدة البيانات عند النشر؛ يقوم باستيراد النسخة الكاملة
 *          (soqs_proj_db.sql) أو إنشاء الأدوار والحسابات الافتراضية والمساقات.
 * ============================================================================
 */
class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $sqlPath = database_path('soqs_proj_db.sql');

        // 1. استيراد ملف قاعدة البيانات الكامل إذا كانت القاعدة خالية من الاختبارات
        if (DB::table('quizzes')->count() === 0 && file_exists($sqlPath)) {
            Artisan::call('db:wipe', ['--force' => true]);
            DB::unprepared(file_get_contents($sqlPath));

            return;
        }

        // 2. منع تكرار الإدخال إذا كانت الأدوار موجودة مسبقاً
        if (DB::table('roles')->count() > 0) {
            return;
        }

        // 3. إنشاء الأدوار الأساسية الثلاثة في النظام
        $adminRoleId = DB::table('roles')->insertGetId(['role_name' => 'admin']);
        $instRoleId = DB::table('roles')->insertGetId(['role_name' => 'instructor']);
        $studRoleId = DB::table('roles')->insertGetId(['role_name' => 'student']);

        // 4. إنشاء الحسابات التجريبية (مدير النظام، محاضر، طالب)
        DB::table('users')->insert([
            'role_id' => $adminRoleId,
            'username' => 'Administrator',
            'email' => 'admin@smartquiz.com',
            'password_hash' => Hash::make('Admin123'),
        ]);

        $instructorId = DB::table('users')->insertGetId([
            'role_id' => $instRoleId,
            'username' => 'Instructor',
            'email' => 'instructor@smartquiz.com',
            'password_hash' => Hash::make('Instructor123'),
        ]);

        DB::table('users')->insert([
            'role_id' => $studRoleId,
            'username' => 'Student',
            'email' => 'student@smartquiz.com',
            'password_hash' => Hash::make('Student123'),
        ]);

        // 5. إضافة المساقات الدراسية الافتراضية وربطها بحساب المحاضر
        $courses = [
            'Introduction to Programming',
            'Database Management Systems',
            'Artificial Intelligence',
            'Web Engineering',
        ];

        foreach ($courses as $courseName) {
            DB::table('courses')->insert([
                'course_name' => $courseName,
                'created_by' => $instructorId,
            ]);
        }
    }
}
