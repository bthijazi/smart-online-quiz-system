
/**
 * ============================================================================
 * ملف: public/api.js
 * الوظيفة: طبقة الاتصال المركزية بين الواجهة الأمامية (Frontend) والخادم
 *          (Laravel Backend API)، وتشمل:
 *          1. دالة apiRequest لإرسال الطلبات وإرفاق رمز المصادقة (Bearer Token).
 *          2. دالة logoutUser لإنهاء الجلسة ومسح بيانات التخزين المؤقت.
 *          3. دالة exportRowsToCSV لتصدير الجداول والتقارير إلى ملفات Excel (CSV).
 * ============================================================================
 */

const API_BASE_URL = "/api";

// 1. دالة موحدة لإرسال جميع طلبات HTTP (GET, POST, PUT, DELETE) إلى الخادم مع التوكن
async function apiRequest(endpoint, method = "GET", body = null) {
    const token = sessionStorage.getItem("authToken");

    const headers = {
        "Content-Type": "application/json",
        "Accept": "application/json"
    };

    // إرفاق رمز الدخول (Sanctum Token) تلقائياً في ترويسة الطلب إذا كان المستخدم مسجلاً
    if (token) {
        headers["Authorization"] = `Bearer ${token}`;
    }

    const config = { method, headers };
    if (body) {
        config.body = JSON.stringify(body);
    }

    const response = await fetch(`${API_BASE_URL}${endpoint}`, config);

    // إعادة التوجيه إلى صفحة تسجيل الدخول تلقائياً في حال انتهاء صلاحية الجلسة (401)
    if (response.status === 401 && !endpoint.includes("/login")) {
        sessionStorage.clear();
        window.location.replace("index.html");
        throw new Error("Session expired");
    }

    const data = await response.json().catch(() => ({}));

    if (!response.ok) {
        throw new Error(data.message || "Request failed");
    }

    return data;
}

// 2. دالة تسجيل الخروج، إبطال التوكن في السيرفر، ومسح بيانات الجلسة
function logoutUser() {
    apiRequest("/logout", "POST").finally(() => {
        sessionStorage.clear();
        window.location.replace("index.html");
    });
}

// 3. دالة تصدير أي جدول بيانات إلى ملف CSV يفتح في Excel مع دعم كامل للغة العربية
function exportRowsToCSV(filename, headers, rows) {
    const escapeCell = (val) => `"${String(val ?? "").replace(/"/g, '""')}"`;
    const csvLines = [
        headers.map(escapeCell).join(","),
        ...rows.map(row => row.map(escapeCell).join(","))
    ];
    // إضافة \uFEFF (UTF-8 BOM) لضمان قراءة الحروف العربية بشكل سليم في برنامج Excel
    const blob = new Blob(["\uFEFF" + csvLines.join("\n")], { type: "text/csv;charset=utf-8;" });
    const link = document.createElement("a");
    link.href = URL.createObjectURL(blob);
    link.download = filename;
    document.body.appendChild(link);
    link.click();
    link.remove();
}
