<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Thời Gian Biểu Dài Hạn &amp; Phần Thưởng</title>
  <script src="https://cdn.tailwindcss.com/3.4.17"></script>
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
  <script src="https://unpkg.com/lucide@0.460.0/dist/umd/lucide.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.9.3/dist/confetti.browser.min.js"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
  <style>
    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
      background-color: #f1f5f9;
      color: #0f172a;
      background-size: cover;
      background-position: center;
      background-attachment: fixed;
      transition: background 0.3s ease;
    }
    .glass-card {
      background-color: rgba(255, 255, 255, 0.88);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
    }
    .bg-overlay {
      position: fixed;
      inset: 0;
      z-index: -1;
      pointer-events: none;
      transition: background-color 0.25s ease, backdrop-filter 0.25s ease;
    }
    .progress-stripes {
      background-image: linear-gradient(
        45deg,
        rgba(255, 255, 255, 0.18) 25%,
        transparent 25%,
        transparent 50%,
        rgba(255, 255, 255, 0.18) 50%,
        rgba(255, 255, 255, 0.18) 75%,
        transparent 75%,
        transparent
      );
      background-size: 1.25rem 1.25rem;
    }
    @keyframes popIn {
      0% { transform: scale(0.95); opacity: 0; }
      100% { transform: scale(1); opacity: 1; }
    }
    .animate-pop {
      animation: popIn 0.2s ease-out forwards;
    }
  </style>
</head>
<body class="min-h-screen antialiased selection:bg-indigo-100 selection:text-indigo-900">
  <div id="bgOverlay" class="bg-overlay"></div>
  <div class="max-w-7xl mx-auto px-4 sm:px-6 py-5 sm:py-7">
    <!-- Top Header -->
    <header class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-5">
      <div class="flex items-center gap-3">
        <button id="btnAppIcon" type="button" title="Đổi biểu tượng ứng dụng" class="w-11 h-11 rounded-2xl bg-gradient-to-br from-indigo-600 to-violet-600 text-white flex items-center justify-center shadow-sm shrink-0 text-xl hover:scale-105 transition cursor-pointer overflow-hidden">
          <span id="appIconDisplay" class="w-full h-full flex items-center justify-center">📅</span>
        </button>
        <div>
          <h1 class="text-xl sm:text-2xl font-bold tracking-tight text-slate-900">Thời Gian Biểu Tuần &amp; Phần Thưởng</h1>
          <div class="flex flex-wrap items-center gap-2">
              <p id="currentDateLabel" class="text-xs sm:text-sm text-slate-500 font-medium"></p>
              <span id="storageStatusBadge" class="inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[10px] font-semibold bg-emerald-50 text-emerald-700 border border-emerald-200/70">● Đã lưu tự động</span>
            </div>
        </div>
      </div>
      <div class="flex flex-wrap items-center gap-2">
        <button id="btnOpenAccountModal" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-semibold text-indigo-700 bg-indigo-50/90 border border-indigo-200 rounded-xl hover:bg-indigo-100 active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="user-circle-2" class="w-4 h-4"></i>
          <span id="accountBtnLabel" class="max-w-[130px] truncate">Tài khoản</span>
        </button>
        <button id="btnOpenFocusModal" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-semibold text-rose-700 bg-rose-50 border border-rose-200 rounded-xl hover:bg-rose-100 active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="timer" class="w-4 h-4"></i>
          <span>Tập trung</span>
        </button>
        <button id="btnOpenWrappedModal" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-semibold text-amber-800 bg-gradient-to-r from-amber-100 to-orange-100 border border-amber-300 rounded-xl hover:from-amber-200 hover:to-orange-200 active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="sparkles" class="w-4 h-4 text-amber-600"></i>
          <span>Lịch sử Wrapped</span>
        </button>
        <button id="btnOpenSoundModal" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-semibold text-violet-700 bg-violet-50 border border-violet-200 rounded-xl hover:bg-violet-100 active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="headphones" class="w-4 h-4"></i>
          <span>Nhạc &amp; Âm thanh</span>
          <span id="soundActiveDot" class="hidden w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
        </button>
        <button id="btnOpenToolsModal" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-white/90 backdrop-blur-xs border border-slate-200 rounded-xl hover:bg-white active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="download" class="w-4 h-4 text-emerald-600"></i>
          <span>Lịch &amp; Sao lưu</span>
        </button>
        <button id="btnOpenThemeModal" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-white/90 backdrop-blur-xs border border-slate-200 rounded-xl hover:bg-white active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="palette" class="w-4 h-4 text-indigo-600"></i>
          <span>Giao diện</span>
        </button>
        <button id="btnOpenShortcutsModal" type="button" title="Tùy chỉnh phím tắt" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-white/90 backdrop-blur-xs border border-slate-200 rounded-xl hover:bg-white active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="keyboard" class="w-4 h-4 text-slate-600"></i>
          <span class="hidden sm:inline">Phím tắt</span>
        </button>
        <button id="btnResetDay" type="button" class="inline-flex items-center gap-1.5 px-3 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-white border border-slate-200 rounded-xl hover:bg-slate-50 active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="rotate-ccw" class="w-4 h-4 text-slate-500"></i>
          <span>Đặt lại tuần này</span>
        </button>
        <button id="btnOpenTaskModal" type="button" class="inline-flex items-center gap-1.5 px-3.5 py-2 text-xs sm:text-sm font-semibold text-white bg-indigo-600 rounded-xl hover:bg-indigo-700 shadow-sm active:scale-[0.98] transition cursor-pointer">
          <i data-lucide="plus" class="w-4 h-4"></i>
          <span>Thêm công việc</span>
        </button>
      </div>
    </header>

    <!-- Week Selector Strip -->
    <section class="glass-card rounded-2xl border border-white/60 shadow-sm p-4 mb-5">
      <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
        <div class="flex items-center gap-2 overflow-x-auto pb-1 sm:pb-0" id="weekTabsContainer"></div>
        <div class="flex items-center gap-2 shrink-0">
          <button id="btnAddWeek" type="button" class="inline-flex items-center gap-1 px-3 py-1.5 text-xs font-semibold text-indigo-700 bg-indigo-50 hover:bg-indigo-100 rounded-xl border border-indigo-200/70 transition cursor-pointer">
            <i data-lucide="calendar-plus" class="w-3.5 h-3.5"></i>
            <span>Thêm tuần mới</span>
          </button>
          <button id="btnDuplicateWeek" type="button" title="Sao chép lịch tuần này sang tuần kế tiếp" class="inline-flex items-center gap-1 px-2.5 py-1.5 text-xs font-semibold text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl transition cursor-pointer">
            <i data-lucide="copy" class="w-3.5 h-3.5"></i>
            <span class="hidden md:inline">Nhân bản tuần</span>
          </button>
          <button id="btnOpenTemplatesModal" type="button" title="Áp dụng mẫu lịch có sẵn" class="inline-flex items-center gap-1 px-2.5 py-1.5 text-xs font-semibold text-emerald-700 bg-emerald-50 hover:bg-emerald-100 rounded-xl border border-emerald-200/70 transition cursor-pointer">
            <i data-lucide="sparkles" class="w-3.5 h-3.5"></i>
            <span class="hidden md:inline">Mẫu lịch</span>
          </button>
          <div class="inline-flex p-1 bg-slate-100 rounded-xl" role="tablist">
            <button id="viewModeDay" type="button" class="view-mode-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs transition cursor-pointer">Theo ngày</button>
            <button id="viewModeWeek" type="button" class="view-mode-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 hover:text-slate-900 transition cursor-pointer">Lưới cả tuần</button>
          </div>
        </div>
      </div>
    </section>

    <!-- Progress & Visual Analytics Overview -->
    <section class="grid grid-cols-1 lg:grid-cols-12 gap-5 mb-6">
      <!-- Progress Bars & Quick Stats -->
      <div class="lg:col-span-7 glass-card rounded-2xl border border-white/60 shadow-sm p-5 flex flex-col justify-between gap-5">
        <div>
          <div class="flex items-center justify-between mb-2">
            <div class="flex items-center gap-2">
              <span id="progressScopeLabel" class="text-sm font-bold text-slate-800">Tiến độ Tuần 1</span>
              <span id="statusBadge" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-indigo-50 text-indigo-700">Sẵn sàng</span>
            </div>
            <span id="progressPercentText" class="text-xl font-extrabold text-indigo-600">0%</span>
          </div>

          <!-- Week Progress Bar -->
          <div class="relative w-full h-5 bg-slate-100 rounded-full overflow-hidden border border-slate-200/70">
            <div id="progressBarFill" class="h-full bg-gradient-to-r from-indigo-500 via-violet-500 to-emerald-500 progress-stripes rounded-full transition-all duration-500 ease-out" style="width: 0%;"></div>
          </div>

          <!-- Milestone Ticks -->
          <div id="milestoneTicks" class="flex justify-between text-[11px] font-medium text-slate-500 mt-2 px-0.5 flex-wrap gap-1"></div>
        </div>

        <!-- Long-term Overall Progress Bar -->
        <div class="pt-3 border-t border-slate-100">
          <div class="flex items-center justify-between text-xs font-semibold text-slate-600 mb-1.5">
            <span>Tiến độ tổng thể lộ trình (<span id="totalWeeksLabel">4 tuần</span>)</span>
            <span id="overallPercentText" class="text-emerald-600 font-bold">0%</span>
          </div>
          <div class="w-full h-2.5 bg-slate-100 rounded-full overflow-hidden">
            <div id="overallBarFill" class="h-full bg-emerald-500 rounded-full transition-all duration-500" style="width: 0%;"></div>
          </div>
        </div>

        <!-- Quick Stats -->
        <div class="grid grid-cols-2 sm:grid-cols-5 gap-2">
          <div class="bg-slate-50 rounded-xl p-2.5 border border-slate-100 text-center">
            <p class="text-[11px] font-medium text-slate-500 mb-0.5">Việc tuần này</p>
            <p id="statTasksDone" class="text-base font-bold text-slate-900">0/0</p>
          </div>
          <div class="bg-amber-50/70 rounded-xl p-2.5 border border-amber-100 text-center">
            <p class="text-[11px] font-medium text-amber-700 mb-0.5">Điểm khả dụng</p>
            <p id="statPoints" class="text-base font-bold text-amber-600">0đ</p>
          </div>
          <div class="bg-emerald-50/70 rounded-xl p-2.5 border border-emerald-100 text-center">
            <p class="text-[11px] font-medium text-emerald-700 mb-0.5">Thưởng đã mở</p>
            <p id="statRewards" class="text-base font-bold text-emerald-600">0/4</p>
          </div>
          <div class="bg-orange-50/70 rounded-xl p-2.5 border border-orange-100 text-center">
            <p class="text-[11px] font-medium text-orange-700 mb-0.5">Chuỗi đạt ≥80%</p>
            <p id="statStreak" class="text-base font-bold text-orange-600">0 ngày 🔥</p>
          </div>
          <div class="col-span-2 sm:col-span-1 bg-sky-50/80 rounded-xl p-2.5 border border-sky-200/80 text-center" title="Hoàn thành việc hôm nay để nhận Lượt bù cho việc bỏ lỡ ngày trước">
            <p class="text-[11px] font-medium text-sky-700 mb-0.5">Lượt bù</p>
            <p id="statMakeup" class="text-base font-bold text-sky-700">0 🔄</p>
          </div>
        </div>
      </div>

      <!-- Visual Chart Card -->
      <div class="lg:col-span-5 glass-card rounded-2xl border border-white/60 shadow-sm p-5 flex flex-col">
        <div class="flex items-center justify-between mb-3">
          <h2 class="text-sm font-bold text-slate-800 flex items-center gap-1.5">
            <i data-lucide="bar-chart-3" class="w-4 h-4 text-indigo-600"></i>
            <span id="chartTitleText">Biểu đồ hoàn thành 7 ngày</span>
          </h2>
          <div class="inline-flex p-0.5 bg-slate-100 rounded-lg">
            <button id="chartTabDays" type="button" class="chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md bg-white text-slate-900 shadow-xs cursor-pointer">7 ngày</button>
            <button id="chartTabWeeks" type="button" class="chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer">Các tuần</button>
            <button id="chartTabCategories" type="button" class="chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer">Nhóm việc</button>
          </div>
        </div>
        <div class="relative h-52 w-full">
          <canvas id="progressChart"></canvas>
        </div>
      </div>
    </section>

    <!-- Main Content Area -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <!-- Left / Main Timetable Section -->
      <section id="timetableContainer" class="lg:col-span-8 glass-card rounded-2xl border border-white/60 shadow-sm p-5 sm:p-6">
        <!-- Day Selector Strip (shown in Day View) -->
        <div id="daySelectorStrip" class="grid grid-cols-7 gap-1.5 sm:gap-2 mb-5"></div>

        <!-- Search & Easy Filter Bar -->
        <div class="flex flex-col sm:flex-row gap-2 mb-3.5">
          <div class="relative flex-1">
            <i data-lucide="search" class="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none"></i>
            <input id="taskSearchInput" type="text" placeholder="Tìm kiếm công việc theo tên..." class="w-full pl-9 pr-8 py-2 text-xs sm:text-sm bg-slate-50/80 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:bg-white transition" />
            <button id="btnClearSearch" type="button" title="Xóa tìm kiếm" class="hidden absolute right-2.5 top-1/2 -translate-y-1/2 p-0.5 rounded-md text-slate-400 hover:text-slate-700 cursor-pointer">
              <i data-lucide="x" class="w-3.5 h-3.5"></i>
            </button>
          </div>
          <label class="inline-flex items-center gap-2 px-3 py-2 rounded-xl border border-slate-200 bg-slate-50/80 text-xs font-medium text-slate-700 cursor-pointer select-none shrink-0">
            <input id="searchAllWeekToggle" type="checkbox" class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500" />
            <span>Tìm cả tuần</span>
          </label>
        </div>

        <!-- Filters -->
        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 mb-4">
          <div class="flex flex-wrap gap-1.5" id="categoryFilterBar">
            <button data-cat="all" class="cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-indigo-50 text-indigo-700 border border-indigo-200 cursor-pointer">Tất cả nhóm</button>
            <button data-cat="Công việc" class="cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-white text-slate-600 border border-slate-200 hover:bg-slate-50 cursor-pointer">Công việc</button>
            <button data-cat="Học tập" class="cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-white text-slate-600 border border-slate-200 hover:bg-slate-50 cursor-pointer">Học tập</button>
            <button data-cat="Sức khỏe" class="cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-white text-slate-600 border border-slate-200 hover:bg-slate-50 cursor-pointer">Sức khỏe</button>
            <button data-cat="Cá nhân" class="cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-white text-slate-600 border border-slate-200 hover:bg-slate-50 cursor-pointer">Cá nhân</button>
          </div>
          <div class="inline-flex p-1 bg-slate-100 rounded-xl self-start sm:self-auto" role="tablist">
            <button data-filter="all" class="filter-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs transition cursor-pointer">Tất cả</button>
            <button data-filter="pending" class="filter-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 hover:text-slate-900 transition cursor-pointer">Chưa xong</button>
            <button data-filter="done" class="filter-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 hover:text-slate-900 transition cursor-pointer">Đã xong</button>
          </div>
        </div>

        <!-- Day Task List OR Weekly Grid -->
        <div id="taskList" class="space-y-2.5"></div>
        <div id="weeklyGrid" class="hidden grid-cols-1 sm:grid-cols-2 xl:grid-cols-7 gap-3"></div>
      </section>

      <!-- Right Column: Achievements, Rewards & Bonus Content -->
      <aside class="lg:col-span-4 space-y-5">
        <!-- Achievement Badges -->
        <section class="glass-card rounded-2xl border border-white/60 shadow-sm p-4">
          <div class="flex items-center justify-between mb-2.5">
            <h2 class="text-sm font-bold text-slate-900 flex items-center gap-1.5">
              <i data-lucide="award" class="w-4 h-4 text-orange-500"></i>
              <span>Huy hiệu thành tích</span>
            </h2>
            <span id="badgeCountLabel" class="text-[11px] font-semibold text-orange-600">0/4</span>
          </div>
          <div id="badgesGrid" class="grid grid-cols-4 gap-2"></div>
        </section>
        <!-- Milestone Rewards -->
        <section class="glass-card rounded-2xl border border-white/60 shadow-sm p-5">
          <div class="flex items-center justify-between mb-3.5">
            <div>
              <h2 class="text-base font-bold text-slate-900 flex items-center gap-2">
                <i data-lucide="gift" class="w-5 h-5 text-amber-500"></i>
                <span>Thưởng theo mốc tuần</span>
              </h2>
              <p class="text-[11px] text-slate-500 mt-0.5">Bấm biểu tượng bút để sửa mốc &amp; icon</p>
            </div>
            <button id="btnOpenMilestoneModal" type="button" class="inline-flex items-center gap-1 px-2.5 py-1.5 text-xs font-semibold text-amber-700 bg-amber-50 hover:bg-amber-100 rounded-lg transition cursor-pointer">
              <i data-lucide="plus" class="w-3.5 h-3.5"></i>
              <span>Thêm mốc</span>
            </button>
          </div>
          <div id="milestoneList" class="space-y-2.5"></div>
        </section>

        <!-- Point-Redeemable Custom Rewards -->
        <section class="glass-card rounded-2xl border border-white/60 shadow-sm p-5">
          <div class="flex items-center justify-between mb-3.5">
            <div>
              <h2 class="text-base font-bold text-slate-900 flex items-center gap-2">
                <i data-lucide="sparkles" class="w-5 h-5 text-violet-600"></i>
                <span>Đổi điểm lấy thưởng</span>
              </h2>
              <p class="text-[11px] text-slate-500 mt-0.5">Tích điểm qua các tuần để đổi quà lớn</p>
            </div>
            <button id="btnOpenRewardModal" type="button" class="inline-flex items-center gap-1 px-2.5 py-1.5 text-xs font-semibold text-violet-700 bg-violet-50 hover:bg-violet-100 rounded-lg transition cursor-pointer">
              <i data-lucide="plus" class="w-3.5 h-3.5"></i>
              <span>Thêm</span>
            </button>
          </div>
          <div id="customRewardList" class="space-y-2.5"></div>
        </section>
      </aside>
    </div>
  </div>

  <!-- Modal: Add / Edit Task -->
  <div id="taskModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop">
      <div class="flex items-center justify-between mb-4">
        <h3 id="taskModalTitle" class="text-lg font-bold text-slate-900">Thêm công việc mới</h3>
        <button id="btnCloseTaskModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="taskForm" class="space-y-4">
        <input type="hidden" id="taskIdInput" />
        <div>
          <label for="taskTitleInput" class="block text-xs font-semibold text-slate-700 mb-1">Tên công việc</label>
          <input id="taskTitleInput" type="text" required placeholder="Ví dụ: Học tiếng Anh 45 phút" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500" />
        </div>
        <div class="grid grid-cols-2 gap-3">
          <div>
            <label for="taskWeekInput" class="block text-xs font-semibold text-slate-700 mb-1">Tuần</label>
            <select id="taskWeekInput" class="w-full px-3 py-2 text-sm border border-slate-300 rounded-xl bg-white focus:outline-none focus:ring-2 focus:ring-indigo-500"></select>
          </div>
          <div>
            <label for="taskDayInput" class="block text-xs font-semibold text-slate-700 mb-1">Ngày trong tuần</label>
            <select id="taskDayInput" class="w-full px-3 py-2 text-sm border border-slate-300 rounded-xl bg-white focus:outline-none focus:ring-2 focus:ring-indigo-500">
              <option value="0">Thứ 2</option>
              <option value="1">Thứ 3</option>
              <option value="2">Thứ 4</option>
              <option value="3">Thứ 5</option>
              <option value="4">Thứ 6</option>
              <option value="5">Thứ 7</option>
              <option value="6">Chủ Nhật</option>
            </select>
          </div>
        </div>
        <div id="repeatDaysWrapper" class="bg-slate-50 p-3 rounded-xl border border-slate-200/70">
          <label class="flex items-center gap-2 text-xs font-semibold text-slate-700 cursor-pointer">
            <input id="taskRepeatWeekdays" type="checkbox" class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500" />
            <span>Lặp lại cho cả Thứ 2 – Thứ 6 trong tuần này</span>
          </label>
        </div>
        <div class="grid grid-cols-2 gap-3">
          <div>
            <label for="taskStartInput" class="block text-xs font-semibold text-slate-700 mb-1">Bắt đầu</label>
            <input id="taskStartInput" type="time" required value="09:00" class="w-full px-3 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500" />
          </div>
          <div>
            <label for="taskEndInput" class="block text-xs font-semibold text-slate-700 mb-1">Kết thúc</label>
            <input id="taskEndInput" type="time" required value="10:00" class="w-full px-3 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500" />
          </div>
        </div>
        <div class="grid grid-cols-3 gap-2.5">
          <div>
            <label for="taskCategoryInput" class="block text-xs font-semibold text-slate-700 mb-1">Nhóm</label>
            <select id="taskCategoryInput" class="w-full px-2.5 py-2 text-xs sm:text-sm border border-slate-300 rounded-xl bg-white focus:outline-none focus:ring-2 focus:ring-indigo-500">
              <option value="Công việc">Công việc</option>
              <option value="Học tập">Học tập</option>
              <option value="Sức khỏe">Sức khỏe</option>
              <option value="Cá nhân">Cá nhân</option>
            </select>
          </div>
          <div>
            <label for="taskPriorityInput" class="block text-xs font-semibold text-slate-700 mb-1">Ưu tiên</label>
            <select id="taskPriorityInput" class="w-full px-2.5 py-2 text-xs sm:text-sm border border-slate-300 rounded-xl bg-white focus:outline-none focus:ring-2 focus:ring-indigo-500">
              <option value="high">🔥 Cao</option>
              <option value="medium" selected>⚡ Trung bình</option>
              <option value="low">🌿 Nhẹ</option>
            </select>
          </div>
          <div>
            <label for="taskPointsInput" class="block text-xs font-semibold text-slate-700 mb-1">Điểm</label>
            <input id="taskPointsInput" type="number" min="5" max="200" step="5" value="20" required class="w-full px-2.5 py-2 text-xs sm:text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500" />
          </div>
        </div>
        <div class="flex justify-end gap-2 pt-2">
          <button id="btnCancelTaskModal" type="button" class="px-4 py-2 text-sm font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl cursor-pointer">Hủy</button>
          <button type="submit" class="px-4 py-2 text-sm font-semibold text-white bg-indigo-600 hover:bg-indigo-700 rounded-xl shadow-sm cursor-pointer">Lưu công việc</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Modal: Add / Edit Custom Reward -->
  <div id="rewardModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop">
      <div class="flex items-center justify-between mb-4">
        <h3 id="rewardModalTitle" class="text-lg font-bold text-slate-900">Thêm phần thưởng mới</h3>
        <button id="btnCloseRewardModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="rewardForm" class="space-y-4">
        <input type="hidden" id="rewardIdInput" />
        <div>
          <label for="rewardTitleInput" class="block text-xs font-semibold text-slate-700 mb-1">Tên phần thưởng</label>
          <input id="rewardTitleInput" type="text" required placeholder="Ví dụ: Đi ăn tối nhà hàng cuối tuần" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500" />
        </div>
        <div>
          <label for="rewardDescInput" class="block text-xs font-semibold text-slate-700 mb-1">Mô tả ngắn</label>
          <input id="rewardDescInput" type="text" placeholder="Ví dụ: Tự thưởng sau khi hoàn thành tốt cả tuần" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500" />
        </div>
        <div class="grid grid-cols-2 gap-3">
          <div>
            <label for="rewardEmojiInput" class="block text-xs font-semibold text-slate-700 mb-1">Biểu tượng (tự nhập hoặc chọn)</label>
            <input id="rewardEmojiInput" type="text" maxlength="8" value="🎁" placeholder="Emoji" class="w-full px-3 py-2 text-sm text-center font-semibold border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500" />
          </div>
          <div>
            <label for="rewardCostInput" class="block text-xs font-semibold text-slate-700 mb-1">Điểm cần để đổi</label>
            <input id="rewardCostInput" type="number" min="10" max="5000" step="5" value="60" required class="w-full px-3 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500" />
          </div>
        </div>
        <div>
          <div class="flex items-center justify-between mb-1.5">
            <p class="text-[11px] font-medium text-slate-500">Chọn nhanh hoặc tải ảnh/icon từ máy:</p>
            <label for="rewardIconFileInput" class="inline-flex items-center gap-1 px-2 py-1 rounded-lg bg-violet-50 hover:bg-violet-100 text-violet-700 text-[11px] font-semibold cursor-pointer transition">
              <i data-lucide="upload" class="w-3 h-3"></i>
              <span>Tải icon từ máy</span>
            </label>
            <input id="rewardIconFileInput" type="file" accept="image/*" class="hidden" />
          </div>
          <div class="flex items-center gap-2 mb-2" id="rewardIconPreviewRow">
            <span class="text-[11px] text-slate-500">Xem trước:</span>
            <div id="rewardIconPreview" class="w-8 h-8 rounded-lg bg-violet-50 border border-violet-200 flex items-center justify-center text-lg overflow-hidden">🎁</div>
          </div>
          <div id="rewardEmojiPicker" class="flex flex-wrap gap-1.5"></div>
        </div>
        <div class="flex justify-end gap-2 pt-2">
          <button id="btnCancelRewardModal" type="button" class="px-4 py-2 text-sm font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl cursor-pointer">Hủy</button>
          <button type="submit" class="px-4 py-2 text-sm font-semibold text-white bg-violet-600 hover:bg-violet-700 rounded-xl shadow-sm cursor-pointer">Lưu phần thưởng</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Modal: Add / Edit Weekly Milestone -->
  <div id="milestoneModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop">
      <div class="flex items-center justify-between mb-4">
        <h3 id="milestoneModalTitle" class="text-lg font-bold text-slate-900">Chỉnh sửa mốc thưởng</h3>
        <button id="btnCloseMilestoneModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <form id="milestoneForm" class="space-y-4">
        <input type="hidden" id="milestoneIdInput" />
        <div class="grid grid-cols-2 gap-3">
          <div>
            <label for="milestonePercentInput" class="block text-xs font-semibold text-slate-700 mb-1">Mốc hoàn thành (%)</label>
            <input id="milestonePercentInput" type="number" min="5" max="100" step="5" value="25" required class="w-full px-3 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-amber-500" />
          </div>
          <div>
            <label for="milestoneEmojiInput" class="block text-xs font-semibold text-slate-700 mb-1">Biểu tượng (tự nhập)</label>
            <input id="milestoneEmojiInput" type="text" maxlength="8" value="☕" placeholder="Emoji" class="w-full px-3 py-2 text-sm text-center font-semibold border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-amber-500" />
          </div>
        </div>
        <div>
          <div class="flex items-center justify-between mb-1.5">
            <p class="text-[11px] font-medium text-slate-500">Chọn nhanh hoặc tải ảnh/icon từ máy:</p>
            <label for="milestoneIconFileInput" class="inline-flex items-center gap-1 px-2 py-1 rounded-lg bg-amber-50 hover:bg-amber-100 text-amber-800 text-[11px] font-semibold cursor-pointer transition">
              <i data-lucide="upload" class="w-3 h-3"></i>
              <span>Tải icon từ máy</span>
            </label>
            <input id="milestoneIconFileInput" type="file" accept="image/*" class="hidden" />
          </div>
          <div class="flex items-center gap-2 mb-2">
            <span class="text-[11px] text-slate-500">Xem trước:</span>
            <div id="milestoneIconPreview" class="w-8 h-8 rounded-lg bg-amber-50 border border-amber-200 flex items-center justify-center text-lg overflow-hidden">☕</div>
          </div>
          <div id="milestoneEmojiPicker" class="flex flex-wrap gap-1.5"></div>
        </div>
        <div>
          <label for="milestoneTitleInput" class="block text-xs font-semibold text-slate-700 mb-1">Tên phần thưởng mốc</label>
          <input id="milestoneTitleInput" type="text" required placeholder="Ví dụ: Nghỉ giải lao & Cà phê" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-amber-500" />
        </div>
        <div>
          <label for="milestoneDescInput" class="block text-xs font-semibold text-slate-700 mb-1">Nội dung thưởng</label>
          <input id="milestoneDescInput" type="text" placeholder="Ví dụ: Tự thưởng một ly cà phê hoặc trà ấm" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-amber-500" />
        </div>
        <div>
          <label for="milestoneTipInput" class="block text-xs font-semibold text-slate-700 mb-1">Lời nhắn / Mẹo khi mở khóa</label>
          <input id="milestoneTipInput" type="text" placeholder="Ví dụ: Giữ vững phong độ nhé!" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-amber-500" />
        </div>
        <div class="flex items-center justify-between pt-2">
          <button id="btnDeleteMilestone" type="button" class="px-3 py-2 text-xs font-semibold text-rose-600 hover:bg-rose-50 rounded-xl cursor-pointer">Xóa mốc này</button>
          <div class="flex gap-2">
            <button id="btnCancelMilestoneModal" type="button" class="px-4 py-2 text-sm font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl cursor-pointer">Hủy</button>
            <button type="submit" class="px-4 py-2 text-sm font-semibold text-white bg-amber-500 hover:bg-amber-600 rounded-xl shadow-sm cursor-pointer">Lưu mốc</button>
          </div>
        </div>
      </form>
    </div>
  </div>

  <!-- Modal: Theme & Custom Background -->
  <div id="themeModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="palette" class="w-5 h-5 text-indigo-600"></i>
          <span>Tùy chỉnh giao diện &amp; Nền</span>
        </h3>
        <button id="btnCloseThemeModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <div class="space-y-4">
        <div>
          <p class="text-xs font-semibold text-slate-700 mb-2">Chọn màu nền có sẵn</p>
          <div class="grid grid-cols-5 gap-2" id="bgPresetGrid">
            <button type="button" data-preset="clean" title="Sáng tối giản" class="preset-btn h-11 rounded-xl border-2 border-indigo-500 bg-slate-100 cursor-pointer transition hover:scale-105"></button>
            <button type="button" data-preset="aurora" title="Cực quang Tím Xanh" class="preset-btn h-11 rounded-xl border-2 border-slate-200 bg-gradient-to-br from-indigo-100 via-purple-100 to-sky-100 cursor-pointer transition hover:scale-105"></button>
            <button type="button" data-preset="sunset" title="Hoàng hôn ấm" class="preset-btn h-11 rounded-xl border-2 border-slate-200 bg-gradient-to-br from-amber-100 via-orange-100 to-rose-100 cursor-pointer transition hover:scale-105"></button>
            <button type="button" data-preset="forest" title="Xanh dịu mắt" class="preset-btn h-11 rounded-xl border-2 border-slate-200 bg-gradient-to-br from-emerald-100 via-teal-50 to-cyan-100 cursor-pointer transition hover:scale-105"></button>
            <button type="button" data-preset="midnight" title="Nền tối hiện đại" class="preset-btn h-11 rounded-xl border-2 border-slate-200 bg-gradient-to-br from-slate-800 via-indigo-950 to-slate-900 cursor-pointer transition hover:scale-105"></button>
          </div>
        </div>

        <div class="pt-2 border-t border-slate-100">
          <p class="text-xs font-semibold text-slate-700 mb-2">Tải lên hình ảnh nền của bạn</p>
          <label for="customBgFileInput" class="flex items-center justify-center gap-2 w-full px-4 py-3 rounded-xl border-2 border-dashed border-indigo-300 bg-indigo-50/50 hover:bg-indigo-50 text-indigo-700 text-xs font-semibold cursor-pointer transition">
            <i data-lucide="image-plus" class="w-4 h-4"></i>
            <span>Chọn ảnh từ thiết bị (JPG, PNG, WebP)</span>
          </label>
          <input id="customBgFileInput" type="file" accept="image/*" class="hidden" />
        </div>

        <div>
          <div class="flex items-center justify-between text-xs font-semibold text-slate-700 mb-1">
            <span>Độ dịu / Làm mờ nền</span>
            <span id="overlayValueLabel" class="text-indigo-600">20%</span>
          </div>
          <input id="bgOverlayRange" type="range" min="0" max="70" step="5" value="20" class="w-full accent-indigo-600 cursor-pointer" />
        </div>

        <div class="pt-2 border-t border-slate-100">
          <div class="flex items-center justify-between mb-1.5">
            <p class="text-xs font-semibold text-slate-700">Biểu tượng đầu trang (nhập hoặc tải ảnh)</p>
            <label for="appIconFileInput" class="inline-flex items-center gap-1 px-2 py-1 rounded-lg bg-indigo-50 hover:bg-indigo-100 text-indigo-700 text-[11px] font-semibold cursor-pointer transition">
              <i data-lucide="upload" class="w-3 h-3"></i>
              <span>Tải icon từ máy</span>
            </label>
            <input id="appIconFileInput" type="file" accept="image/*" class="hidden" />
          </div>
          <div class="flex items-center gap-2">
            <input id="appIconInput" type="text" maxlength="8" value="📅" class="w-14 px-2 py-1.5 text-center text-base border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500" />
            <div id="appIconPicker" class="flex flex-wrap gap-1"></div>
          </div>
        </div>

        <div class="flex items-center justify-between pt-2">
          <button id="btnResetTheme" type="button" class="px-3 py-2 text-xs font-semibold text-rose-600 hover:bg-rose-50 rounded-xl cursor-pointer">Khôi phục mặc định</button>
          <button id="btnDoneThemeModal" type="button" class="px-4 py-2 text-sm font-semibold text-white bg-indigo-600 hover:bg-indigo-700 rounded-xl shadow-sm cursor-pointer">Xong</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Modal: Pomodoro Focus Timer (Dedicated) -->
  <div id="focusModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-sm p-5 sm:p-6 animate-pop text-center">
      <div class="flex items-center justify-between mb-3">
        <h3 class="text-base font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="timer" class="w-5 h-5 text-rose-600"></i>
          <span>Đồng hồ tập trung</span>
        </h3>
        <button id="btnCloseFocusModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <p id="focusTaskLabel" class="text-xs font-medium text-indigo-700 bg-indigo-50 px-3 py-1.5 rounded-lg mb-4 truncate">Phiên tập trung tự do</p>

      <div class="inline-flex p-1 bg-slate-100 rounded-xl mb-3">
        <button type="button" data-focus-min="25" class="focus-preset-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs cursor-pointer">25 phút</button>
        <button type="button" data-focus-min="15" class="focus-preset-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 cursor-pointer">15 phút</button>
        <button type="button" data-focus-min="5" class="focus-preset-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 cursor-pointer">Nghỉ 5p</button>
      </div>

      <div id="focusTimerDisplay" class="text-5xl font-extrabold tabular-nums tracking-tight text-slate-900 my-3">25:00</div>

      <div class="flex items-center justify-center gap-2 mb-4">
        <button id="btnFocusToggle" type="button" class="px-5 py-2.5 rounded-xl text-sm font-bold text-white bg-rose-600 hover:bg-rose-700 shadow-sm transition cursor-pointer">Bắt đầu</button>
        <button id="btnFocusReset" type="button" class="px-3.5 py-2.5 rounded-xl text-sm font-semibold text-slate-700 bg-slate-100 hover:bg-slate-200 transition cursor-pointer">Đặt lại</button>
      </div>

      <div class="pt-3 border-t border-slate-100 flex flex-wrap items-center justify-between gap-2">
        <button id="btnJumpToSound" type="button" class="inline-flex items-center gap-1 text-xs font-semibold text-violet-700 hover:underline cursor-pointer">
          <i data-lucide="headphones" class="w-3.5 h-3.5"></i>
          <span>Nhạc nền</span>
        </button>
        <label class="inline-flex items-center gap-1.5 text-xs font-medium text-slate-600 cursor-pointer">
          <input id="focusBellToggle" type="checkbox" checked class="rounded border-slate-300 text-rose-600 focus:ring-rose-500" />
          <span>Chuông báo</span>
        </label>
        <button id="btnFocusCompleteNow" type="button" class="text-xs font-bold text-emerald-700 hover:underline cursor-pointer">Xong (+10đ)</button>
      </div>
    </div>
  </div>

  <!-- Modal: Music & Ambient Sound Studio (Dedicated) -->
  <div id="soundModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4 overflow-y-auto">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-lg p-5 sm:p-6 animate-pop my-auto">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-base font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="headphones" class="w-5 h-5 text-violet-600"></i>
          <span>Nhạc &amp; Âm thanh tập trung</span>
        </h3>
        <button id="btnCloseSoundModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>

      <!-- Mode Switcher -->
      <div class="grid grid-cols-2 p-1 bg-slate-100 rounded-xl mb-4">
        <button id="soundTabMixer" type="button" class="py-1.5 text-xs font-bold rounded-lg bg-white text-slate-900 shadow-xs cursor-pointer">Âm thanh nền tùy chỉnh</button>
        <button id="soundTabMusic" type="button" class="py-1.5 text-xs font-bold rounded-lg text-slate-600 hover:text-slate-900 cursor-pointer">Spotify &amp; YouTube Music</button>
      </div>

      <!-- Panel 1: Built-in Sound Mixer -->
      <div id="soundPanelMixer" class="space-y-4 bg-slate-50 p-4 rounded-xl border border-slate-200/80">
        <div class="flex items-center justify-between gap-2">
          <select id="ambientTypeSelect" class="flex-1 px-3 py-2 text-xs sm:text-sm font-semibold bg-white border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500">
            <option value="brown">🌧️ Tiếng mưa êm (Brown noise)</option>
            <option value="pink">🌊 Sóng biển dịu (Pink noise)</option>
            <option value="cafe">☕ Không gian tĩnh (Soft noise)</option>
            <option value="binaural">🧠 Sóng Alpha tập trung (10Hz)</option>
          </select>
          <button id="btnToggleAmbient" type="button" class="px-4 py-2 rounded-xl text-xs sm:text-sm font-bold bg-violet-600 text-white hover:bg-violet-700 transition cursor-pointer shrink-0">
            <span id="ambientBtnText">Bật âm</span>
          </button>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div>
            <div class="flex justify-between text-xs font-medium text-slate-700 mb-1">
              <span>Âm lượng</span>
              <span id="ambientVolLabel" class="font-bold text-violet-700">45%</span>
            </div>
            <input id="ambientVolRange" type="range" min="0" max="100" value="45" class="w-full accent-violet-600 cursor-pointer" />
          </div>
          <div>
            <div class="flex justify-between text-xs font-medium text-slate-700 mb-1">
              <span>Độ trầm / ấm</span>
              <span id="ambientToneLabel" class="font-bold text-violet-700">60%</span>
            </div>
            <input id="ambientToneRange" type="range" min="10" max="100" value="60" class="w-full accent-violet-600 cursor-pointer" />
          </div>
        </div>
      </div>

      <!-- Panel 2: Optimized Spotify & YouTube / YT Music Player -->
      <div id="soundPanelMusic" class="hidden space-y-3">
        <div class="space-y-2 bg-slate-50 p-3.5 rounded-xl border border-slate-200/80">
          <div class="flex gap-1.5">
            <input id="musicLinkInput" type="url" placeholder="Dán link Spotify (intl-vi/playlist/track) hoặc YouTube / YT Music..." class="flex-1 px-3 py-2 text-xs bg-white border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500" />
            <button id="btnLoadMusicLink" type="button" class="px-3.5 py-2 rounded-xl text-xs font-bold bg-violet-600 text-white hover:bg-violet-700 cursor-pointer shrink-0">Phát</button>
          </div>
          <div class="flex gap-1.5">
            <input id="musicNameInput" type="text" placeholder="Đặt tên để lưu vào danh sách (tùy chọn)..." class="flex-1 px-3 py-1.5 text-xs bg-white border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-violet-500" />
            <button id="btnSaveMusicLink" type="button" class="px-3 py-1.5 rounded-xl text-xs font-semibold bg-slate-200 text-slate-800 hover:bg-slate-300 cursor-pointer shrink-0">Lưu link</button>
          </div>
        </div>

        <!-- Saved / Preset Playlists -->
        <div>
          <p class="text-[11px] font-semibold text-slate-500 mb-1.5">Danh sách phát nhanh:</p>
          <div id="savedPlaylistsBar" class="flex flex-wrap gap-1.5"></div>
        </div>

        <!-- Embed Player -->
        <div id="musicEmbedContainer" class="rounded-xl overflow-hidden bg-slate-100 border border-slate-200 min-h-[152px] flex flex-col items-center justify-center text-center p-3">
          <p class="text-xs text-slate-500">Chọn một danh sách phát nhanh hoặc dán link Spotify / YouTube Music ở trên.</p>
        </div>

        <div class="flex items-center justify-between gap-2 pt-1">
          <a id="btnOpenExternalMusic" href="https://open.spotify.com" target="_blank" rel="noopener noreferrer" class="flex-1 inline-flex items-center justify-center gap-1.5 py-2 px-3 rounded-xl text-xs font-bold bg-[#1DB954]/15 text-[#15803d] hover:bg-[#1DB954]/25 transition">
            <span>Mở Spotify</span>
            <i data-lucide="external-link" class="w-3.5 h-3.5"></i>
          </a>
          <a href="https://music.youtube.com" target="_blank" rel="noopener noreferrer" class="flex-1 inline-flex items-center justify-center gap-1.5 py-2 px-3 rounded-xl text-xs font-bold bg-rose-500/15 text-rose-700 hover:bg-rose-500/25 transition">
            <span>Mở YT Music</span>
            <i data-lucide="external-link" class="w-3.5 h-3.5"></i>
          </a>
        </div>
      </div>
    </div>
  </div>

  <!-- Modal: Calendar Export (.ics) & Backup/Restore -->
  <div id="toolsModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="download" class="w-5 h-5 text-emerald-600"></i>
          <span>Xuất lịch &amp; Sao lưu dữ liệu</span>
        </h3>
        <button id="btnCloseToolsModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <div class="space-y-4">
        <div class="p-3.5 rounded-xl border border-emerald-200 bg-emerald-50/50">
          <h4 class="text-sm font-bold text-slate-900 mb-1">Xuất lịch tuần sang Google / Apple Calendar</h4>
          <p class="text-xs text-slate-600 mb-3">Tải file <code>.ics</code> cho Tuần <span id="exportWeekNumLabel">1</span> để nhập trực tiếp vào ứng dụng lịch của bạn.</p>
          <button id="btnExportIcs" type="button" class="w-full py-2 px-4 rounded-xl text-xs font-bold text-white bg-emerald-600 hover:bg-emerald-700 shadow-xs transition cursor-pointer">Tải file lịch (.ics)</button>
        </div>

        <div class="p-3.5 rounded-xl border border-slate-200 bg-slate-50/70">
          <h4 class="text-sm font-bold text-slate-900 mb-1">Sao lưu &amp; Khôi phục toàn bộ dữ liệu</h4>
          <p class="text-xs text-slate-600 mb-3">Lưu toàn bộ lịch trình, mốc thưởng và giao diện thành file JSON để chuyển sang thiết bị khác.</p>
          <div class="grid grid-cols-2 gap-2">
            <button id="btnExportJson" type="button" class="py-2 px-3 rounded-xl text-xs font-bold text-indigo-700 bg-indigo-50 hover:bg-indigo-100 border border-indigo-200 transition cursor-pointer">Xuất file sao lưu</button>
            <label for="importJsonInput" class="py-2 px-3 rounded-xl text-xs font-bold text-slate-700 bg-white hover:bg-slate-100 border border-slate-300 text-center transition cursor-pointer">Nhập từ file</label>
            <input id="importJsonInput" type="file" accept=".json,application/json" class="hidden" />
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Modal: Schedule Templates -->
  <div id="templatesModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="sparkles" class="w-5 h-5 text-emerald-600"></i>
          <span>Mẫu lịch trình nhanh</span>
        </h3>
        <button id="btnCloseTemplatesModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <p class="text-xs text-slate-500 mb-3">Chọn một mẫu để thêm nhanh vào <strong>Tuần <span id="templateWeekLabel">1</span></strong>:</p>
      <div class="space-y-2.5">
        <button type="button" data-template="deepwork" class="template-pick-btn w-full text-left p-3.5 rounded-xl border border-slate-200 hover:border-indigo-400 hover:bg-indigo-50/40 transition cursor-pointer">
          <p class="text-sm font-bold text-slate-900">💼 Tuần làm việc sâu (Deep Work)</p>
          <p class="text-xs text-slate-500 mt-0.5">Tập trung sáng 2h mỗi ngày T2–T6, xử lý email chiều và tổng kết thứ 6.</p>
        </button>
        <button type="button" data-template="study" class="template-pick-btn w-full text-left p-3.5 rounded-xl border border-slate-200 hover:border-violet-400 hover:bg-violet-50/40 transition cursor-pointer">
          <p class="text-sm font-bold text-slate-900">📚 Tuần ôn thi &amp; Học tập</p>
          <p class="text-xs text-slate-500 mt-0.5">Luyện đề buổi sáng, ôn thẻ ghi nhớ buổi tối và nghỉ ngơi hợp lý.</p>
        </button>
        <button type="button" data-template="wellness" class="template-pick-btn w-full text-left p-3.5 rounded-xl border border-slate-200 hover:border-emerald-400 hover:bg-emerald-50/40 transition cursor-pointer">
          <p class="text-sm font-bold text-slate-900">🌿 Xây dựng thói quen lành mạnh</p>
          <p class="text-xs text-slate-500 mt-0.5">Vận động sáng, uống đủ nước, đọc sách 30p và ngủ đúng giờ cả tuần.</p>
        </button>
      </div>
    </div>
  </div>

  <!-- Mini Floating Control Bar (Bottom-Left) -->
  <div id="miniFloatingBar" class="fixed bottom-4 left-4 z-40 hidden items-center gap-2.5 bg-slate-900/95 text-white backdrop-blur-md px-3.5 py-2.5 rounded-2xl shadow-xl border border-white/15 animate-pop">
    <button id="miniOpenFocusBtn" type="button" title="Mở đồng hồ tập trung" class="flex items-center gap-2 cursor-pointer hover:text-rose-300 transition">
      <i data-lucide="timer" class="w-4 h-4 text-rose-400"></i>
      <span id="miniTimerText" class="text-sm font-extrabold tabular-nums">25:00</span>
    </button>
    <button id="miniFocusToggleBtn" type="button" title="Tạm dừng / Tiếp tục" class="px-2 py-1 rounded-lg bg-white/15 hover:bg-white/25 text-[11px] font-bold cursor-pointer">▶</button>
    <div class="w-px h-4 bg-white/20"></div>
    <button id="miniSoundToggleBtn" type="button" title="Bật / Tắt âm thanh nền" class="inline-flex items-center gap-1 px-2 py-1 rounded-lg bg-white/15 hover:bg-white/25 text-[11px] font-semibold cursor-pointer">
      <i data-lucide="headphones" class="w-3.5 h-3.5 text-violet-300"></i>
      <span id="miniSoundStatus">Tắt</span>
    </button>
    <button id="miniOpenSoundBtn" type="button" title="Mở Nhạc & Âm thanh" class="text-[11px] text-slate-300 hover:text-white cursor-pointer">⚙️</button>
  </div>

  <!-- Modal: Confirm Reset Week -->
  <div id="confirmResetModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-sm p-5 sm:p-6 animate-pop">
      <div class="flex items-center gap-2.5 mb-2">
        <div class="w-9 h-9 rounded-xl bg-rose-50 text-rose-600 flex items-center justify-center shrink-0">
          <i data-lucide="alert-triangle" class="w-5 h-5"></i>
        </div>
        <h3 class="text-base font-bold text-slate-900">Đặt lại Tuần <span id="confirmResetWeekNum">1</span>?</h3>
      </div>
      <p class="text-xs sm:text-sm text-slate-600 mb-5 leading-relaxed">Toàn bộ dấu tick hoàn thành và mốc thưởng của tuần này sẽ quay về 0%. Danh sách công việc vẫn được giữ nguyên.</p>
      <div class="flex justify-end gap-2">
        <button id="btnCancelResetModal" type="button" class="px-4 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl cursor-pointer">Hủy</button>
        <button id="btnConfirmResetModal" type="button" class="px-4 py-2 text-xs sm:text-sm font-semibold text-white bg-rose-600 hover:bg-rose-700 rounded-xl shadow-xs cursor-pointer">Xác nhận đặt lại</button>
      </div>
    </div>
  </div>

  <!-- Modal: Confirm Image Optimization -->
  <div id="confirmOptimizeImgModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-sm p-5 sm:p-6 animate-pop">
      <div class="flex items-center gap-2.5 mb-2">
        <div class="w-9 h-9 rounded-xl bg-indigo-50 text-indigo-600 flex items-center justify-center shrink-0">
          <i data-lucide="image" class="w-5 h-5"></i>
        </div>
        <h3 class="text-base font-bold text-slate-900">Tối ưu dung lượng ảnh nền?</h3>
      </div>
      <p id="optimizeImgMessage" class="text-xs sm:text-sm text-slate-600 mb-5 leading-relaxed"></p>
      <div class="flex flex-wrap justify-end gap-2">
        <button id="btnKeepOriginalImg" type="button" class="px-3.5 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl cursor-pointer">Giữ nguyên ảnh gốc</button>
        <button id="btnOptimizeAndSaveImg" type="button" class="px-3.5 py-2 text-xs sm:text-sm font-semibold text-white bg-indigo-600 hover:bg-indigo-700 rounded-xl shadow-xs cursor-pointer">Tối ưu &amp; Lưu</button>
      </div>
    </div>
  </div>

  <!-- Modal: Customizable Keyboard Shortcuts -->
  <div id="shortcutsModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4 overflow-y-auto">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop my-auto">
      <div class="flex items-center justify-between mb-3">
        <h3 class="text-lg font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="keyboard" class="w-5 h-5 text-indigo-600"></i>
          <span>Tùy chỉnh phím tắt</span>
        </h3>
        <button id="btnCloseShortcutsModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <div class="flex items-center justify-between bg-slate-50 px-3.5 py-2.5 rounded-xl border border-slate-200/80 mb-3">
        <span class="text-xs font-semibold text-slate-700">Kích hoạt phím tắt nhanh</span>
        <label class="inline-flex items-center cursor-pointer">
          <input id="shortcutsEnabledToggle" type="checkbox" checked class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500 w-4 h-4" />
        </label>
      </div>
      <p class="text-[11px] text-slate-500 mb-3">Bấm nút <strong>Đổi phím</strong> rồi nhấn phím bất kỳ trên bàn phím để gán lại chức năng. Nhấn <kbd class="px-1.5 py-0.5 bg-slate-100 border border-slate-300 rounded text-[10px] font-bold">Esc</kbd> để đóng nhanh các cửa sổ.</p>
      <div id="shortcutsList" class="space-y-2 max-h-72 overflow-y-auto pr-1"></div>
      <div class="flex items-center justify-between pt-4 mt-3 border-t border-slate-100">
        <button id="btnResetShortcuts" type="button" class="px-3 py-2 text-xs font-semibold text-rose-600 hover:bg-rose-50 rounded-xl cursor-pointer">Khôi phục mặc định</button>
        <button id="btnDoneShortcutsModal" type="button" class="px-4 py-2 text-sm font-semibold text-white bg-indigo-600 hover:bg-indigo-700 rounded-xl shadow-sm cursor-pointer">Xong</button>
      </div>
    </div>
  </div>

  <!-- Modal: Email Account Profiles -->
  <div id="accountModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4 overflow-y-auto">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-md p-5 sm:p-6 animate-pop my-auto">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-bold text-slate-900 flex items-center gap-2">
          <i data-lucide="user-circle-2" class="w-5 h-5 text-indigo-600"></i>
          <span>Tài khoản theo Email</span>
        </h3>
        <button id="btnCloseAccountModal" type="button" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-600 hover:bg-slate-100 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>

      <div class="p-3.5 rounded-xl bg-indigo-50/70 border border-indigo-200/80 mb-4 flex items-center justify-between gap-2">
        <div class="min-w-0">
          <p class="text-[11px] font-semibold text-indigo-600 uppercase tracking-wider">Đang sử dụng</p>
          <p id="currentAccountEmail" class="text-sm font-bold text-slate-900 truncate">Chế độ Khách (Mặc định)</p>
        </div>
        <button id="btnLogoutAccount" type="button" class="hidden px-2.5 py-1.5 text-xs font-semibold text-rose-700 bg-white border border-rose-200 hover:bg-rose-50 rounded-lg shrink-0 cursor-pointer">Đăng xuất</button>
      </div>

      <form id="accountLoginForm" class="space-y-3 mb-4">
        <div>
          <label for="accountEmailInput" class="block text-xs font-semibold text-slate-700 mb-1">Đăng nhập hoặc tạo hồ sơ bằng Email</label>
          <input id="accountEmailInput" type="email" required placeholder="ví dụ: minh.nguyen@gmail.com" class="w-full px-3.5 py-2 text-sm border border-slate-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-500" />
        </div>
        <label id="carryOverWrapper" class="flex items-center gap-2 text-xs font-medium text-slate-600 cursor-pointer">
          <input id="accountCarryOverCheck" type="checkbox" class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500" />
          <span>Mang theo lịch trình hiện tại vào tài khoản mới (nếu email chưa có dữ liệu)</span>
        </label>
        <button type="submit" class="w-full py-2.5 px-4 rounded-xl text-sm font-bold text-white bg-indigo-600 hover:bg-indigo-700 shadow-sm transition cursor-pointer">Đăng nhập / Chuyển tài khoản</button>
      </form>

      <div class="border-t border-slate-100 pt-3">
        <p class="text-xs font-semibold text-slate-600 mb-2">Các tài khoản đã lưu trên máy:</p>
        <div id="savedAccountsList" class="space-y-1.5 max-h-40 overflow-y-auto"></div>
      </div>
    </div>
  </div>

  <!-- Modal: Confirm Make-up Missed Task -->
  <div id="confirmMakeupModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-sm p-5 sm:p-6 animate-pop">
      <div class="flex items-center gap-2.5 mb-2">
        <div class="w-9 h-9 rounded-xl bg-sky-50 text-sky-600 flex items-center justify-center shrink-0 text-lg">🔄</div>
        <h3 class="text-base font-bold text-slate-900">Hoàn thành bù công việc?</h3>
      </div>
      <p id="makeupModalMessage" class="text-xs sm:text-sm text-slate-600 mb-5 leading-relaxed"></p>
      <div class="flex justify-end gap-2">
        <button id="btnCancelMakeupModal" type="button" class="px-4 py-2 text-xs sm:text-sm font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-xl cursor-pointer">Hủy</button>
        <button id="btnConfirmMakeupModal" type="button" class="px-4 py-2 text-xs sm:text-sm font-semibold text-white bg-sky-600 hover:bg-sky-700 rounded-xl shadow-xs cursor-pointer">Dùng 1 Lượt bù</button>
      </div>
    </div>
  </div>

  <!-- Modal: Wrapped Story Slideshow & History Archive -->
  <div id="wrappedModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-950/75 backdrop-blur-md p-4 overflow-y-auto">
    <div class="bg-gradient-to-br from-indigo-950 via-violet-900 to-slate-900 text-white rounded-3xl shadow-2xl border border-white/15 w-full max-w-lg p-5 sm:p-6 animate-pop my-auto relative overflow-hidden">
      <div class="grid grid-cols-4 gap-1.5 mb-4" id="wrappedStoryBars">
        <div class="h-1 rounded-full bg-white/25 overflow-hidden"><div class="h-full bg-white transition-all duration-300" style="width:100%"></div></div>
        <div class="h-1 rounded-full bg-white/25 overflow-hidden"><div class="h-full bg-white transition-all duration-300" style="width:0%"></div></div>
        <div class="h-1 rounded-full bg-white/25 overflow-hidden"><div class="h-full bg-white transition-all duration-300" style="width:0%"></div></div>
        <div class="h-1 rounded-full bg-white/25 overflow-hidden"><div class="h-full bg-white transition-all duration-300" style="width:0%"></div></div>
      </div>

      <div class="flex items-center justify-between mb-3">
        <div class="flex items-center gap-2">
          <span class="text-xl">✨</span>
          <div>
            <h3 class="text-base font-extrabold tracking-tight flex items-center gap-2">
              <span>Hành Trình Wrapped</span>
              <span id="wrappedDemoBadge" class="hidden text-[10px] font-bold uppercase px-2 py-0.5 rounded-full bg-amber-400 text-slate-950">Demo</span>
            </h3>
            <p id="wrappedSubtitle" class="text-[11px] text-indigo-200">Tự động chiếu mỗi đầu tháng mới</p>
          </div>
        </div>
        <div class="flex items-center gap-1.5">
          <button id="btnPlayWrappedDemo" type="button" class="px-2.5 py-1 rounded-lg text-[11px] font-bold bg-amber-400/20 text-amber-200 border border-amber-300/30 hover:bg-amber-400/30 transition cursor-pointer">▶ Xem Demo</button>
          <button id="btnCloseWrappedModal" type="button" class="p-1.5 rounded-lg text-indigo-200 hover:text-white hover:bg-white/10 cursor-pointer">
            <i data-lucide="x" class="w-5 h-5"></i>
          </button>
        </div>
      </div>

      <div class="flex flex-col sm:flex-row gap-2 mb-4">
        <div class="grid grid-cols-2 p-1 bg-white/10 rounded-xl flex-1">
          <button id="wrappedTabMonth" type="button" class="py-1 text-xs font-bold rounded-lg bg-white text-indigo-950 shadow-xs cursor-pointer">Lịch sử Tháng</button>
          <button id="wrappedTabHalfYear" type="button" class="py-1 text-xs font-bold rounded-lg text-indigo-100 hover:text-white cursor-pointer">Lịch sử 6 Tháng</button>
        </div>
        <select id="wrappedPeriodSelect" class="px-3 py-1 text-xs font-bold rounded-xl bg-white/15 border border-white/20 text-white focus:outline-none cursor-pointer"></select>
      </div>

      <div id="wrappedSlideStage" class="min-h-[250px] flex flex-col justify-center rounded-2xl bg-white/10 border border-white/15 p-5 mb-4 text-center transition-all"></div>

      <div class="flex items-center justify-between gap-2">
        <button id="btnWrappedPrev" type="button" class="px-3.5 py-2 rounded-xl text-xs font-bold bg-white/10 hover:bg-white/20 transition cursor-pointer">← Trước</button>
        <div class="flex items-center gap-2">
          <button id="btnWrappedAutoToggle" type="button" class="px-3 py-2 rounded-xl text-xs font-semibold bg-white/10 hover:bg-white/20 transition cursor-pointer">⏸ Tự chiếu</button>
          <button id="btnCopyWrapped" type="button" class="inline-flex items-center gap-1.5 py-2 px-3.5 rounded-xl text-xs font-bold bg-white text-indigo-950 hover:bg-indigo-50 transition cursor-pointer">
            <i data-lucide="share-2" class="w-3.5 h-3.5"></i>
            <span>Chia sẻ</span>
          </button>
        </div>
        <button id="btnWrappedNext" type="button" class="px-3.5 py-2 rounded-xl text-xs font-bold bg-amber-400 text-slate-950 hover:bg-amber-300 transition cursor-pointer">Tiếp →</button>
      </div>
    </div>
  </div>

  <!-- Toast Container -->
  <div id="toastContainer" class="fixed bottom-4 right-4 z-50 flex flex-col gap-2 max-w-sm w-full pointer-events-none px-4 sm:px-0"></div>

  <script>
    const STORAGE_KEY = 'longterm_schedule_rewards_v2';
    const ACTIVE_EMAIL_KEY = 'tgb_active_email_v1';
    const ACCOUNTS_LIST_KEY = 'tgb_accounts_list_v1';
    let activeEmail = '';
    let savedAccounts = [];
    let memoryProfiles = {}; // In-memory + window.name fallback per email

    function getProfileStorageKey(email) {
      return email ? `${STORAGE_KEY}__${email.toLowerCase()}` : STORAGE_KEY;
    }

    function updateAccountUI() {
      const btnLbl = document.getElementById('accountBtnLabel');
      const curEl = document.getElementById('currentAccountEmail');
      const logoutBtn = document.getElementById('btnLogoutAccount');
      if (btnLbl) btnLbl.textContent = activeEmail || 'Tài khoản';
      if (curEl) curEl.textContent = activeEmail || 'Chế độ Khách (Mặc định)';
      if (logoutBtn) logoutBtn.classList.toggle('hidden', !activeEmail);
    }
    const DAY_LABELS = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    const DAY_FULL_NAMES = ['Thứ 2', 'Thứ 3', 'Thứ 4', 'Thứ 5', 'Thứ 6', 'Thứ 7', 'Chủ Nhật'];

    const DEFAULT_MILESTONES = [
      {
        id: 'm25',
        percent: 25,
        emoji: '☕',
        title: 'Nghỉ giải lao & Cà phê',
        desc: 'Hoàn thành 25% khối lượng tuần. Tự thưởng một ly cà phê hoặc trà ấm.',
        bonusTip: 'Nhịp khởi đầu rất tốt! Giữ vững phong độ nhé.'
      },
      {
        id: 'm50',
        percent: 50,
        emoji: '🎬',
        title: 'Nửa chặng đường tuần',
        desc: 'Đạt mốc 50% tuần! Thưởng 1 tập phim hoặc 30 phút giải trí yêu thích.',
        bonusTip: 'Bạn đã đi được nửa tuần xuất sắc rồi!'
      },
      {
        id: 'm75',
        percent: 75,
        emoji: '🧋',
        title: 'Món ngon tiếp sức',
        desc: 'Chạm mốc 75%! Tự chiêu đãi một món ăn vặt hoặc trà sữa ngon.',
        bonusTip: 'Chỉ còn 25% nữa là cán đích tuần này!'
      },
      {
        id: 'm100',
        percent: 100,
        emoji: '🏆',
        title: 'Chinh phục 100% tuần',
        desc: 'Hoàn tất toàn bộ kế hoạch tuần! Tận hưởng ngày nghỉ trọn vẹn.',
        bonusTip: 'Huy hiệu Vàng Tuần: Kỷ luật tạo nên bứt phá!'
      }
    ];

    const DEFAULT_CUSTOM_REWARDS = [
      { id: 'r1', emoji: '🍰', title: 'Bánh ngọt / Trà sữa', desc: 'Phần thưởng nhanh khi hoàn thành ngày bận rộn', cost: 50, redeemedCount: 0 },
      { id: 'r2', emoji: '🎮', title: '1 giờ giải trí tự do', desc: 'Chơi game hoặc xem phim không vướng bận', cost: 80, redeemedCount: 0 },
      { id: 'r3', emoji: '🍽️', title: 'Bữa tối đặc biệt cuối tuần', desc: 'Tự thưởng sau một tuần làm việc chăm chỉ', cost: 200, redeemedCount: 0 },
      { id: 'r4', emoji: '🎁', title: 'Món quà mục tiêu tháng', desc: 'Mua món đồ yêu thích khi tích đủ điểm qua nhiều tuần', cost: 450, redeemedCount: 0 }
    ];

    function buildDefaultTasks() {
      const tasks = [];
      const templates = [
        // Week 1
        { week: 1, day: 0, start: '08:00', end: '09:30', title: 'Lập mục tiêu tuần & xử lý việc ưu tiên 1', category: 'Công việc', points: 30, done: true },
        { week: 1, day: 0, start: '19:30', end: '20:15', title: 'Đọc sách chuyên môn 45 phút', category: 'Học tập', points: 20, done: true },
        { week: 1, day: 1, start: '08:30', end: '10:00', title: 'Hoàn thiện báo cáo & gửi phản hồi', category: 'Công việc', points: 30, done: false },
        { week: 1, day: 1, start: '17:30', end: '18:15', title: 'Chạy bộ / Tập thể dục 45 phút', category: 'Sức khỏe', points: 20, done: false },
        { week: 1, day: 2, start: '09:00', end: '11:00', title: 'Triển khai đầu việc trọng tâm giữa tuần', category: 'Công việc', points: 35, done: false },
        { week: 1, day: 3, start: '14:00', end: '15:30', title: 'Thực hành kỹ năng mới / Khóa học online', category: 'Học tập', points: 25, done: false },
        { week: 1, day: 4, start: '15:00', end: '16:30', title: 'Tổng kết tiến độ & dọn dẹp hộp thư', category: 'Công việc', points: 25, done: false },
        { week: 1, day: 5, start: '09:30', end: '11:00', title: 'Sắp xếp không gian làm việc & cá nhân', category: 'Cá nhân', points: 20, done: false },
        { week: 1, day: 6, start: '20:00', end: '20:45', title: 'Rà soát mục tiêu & lên lịch Tuần 2', category: 'Cá nhân', points: 20, done: false },
        // Week 2
        { week: 2, day: 0, start: '08:00', end: '09:30', title: 'Khởi động Tuần 2: Xác định 3 đầu việc cốt lõi', category: 'Công việc', points: 30, done: false },
        { week: 2, day: 2, start: '19:00', end: '20:00', title: 'Ôn tập kiến thức & ghi chú tổng hợp', category: 'Học tập', points: 25, done: false },
        { week: 2, day: 4, start: '17:30', end: '18:15', title: 'Vận động cuối tuần & giãn cơ', category: 'Sức khỏe', points: 20, done: false },
        // Week 3
        { week: 3, day: 0, start: '08:30', end: '10:30', title: 'Đánh giá giữa chặng lộ trình dài hạn', category: 'Công việc', points: 35, done: false },
        { week: 3, day: 3, start: '20:00', end: '21:00', title: 'Hoàn thành bài tập / Dự án thực hành', category: 'Học tập', points: 30, done: false },
        // Week 4
        { week: 4, day: 0, start: '08:30', end: '10:00', title: 'Chạy nước rút hoàn tất mục tiêu tháng', category: 'Công việc', points: 40, done: false },
        { week: 4, day: 6, start: '19:30', end: '20:30', title: 'Tổng kết 4 tuần & tự thưởng thành quả', category: 'Cá nhân', points: 30, done: false }
      ];
      templates.forEach((t, idx) => {
        tasks.push({ id: `init_${idx + 1}`, ...t });
      });
      return tasks;
    }

    function getMondayOfDate(d) {
      const dt = new Date(d.getFullYear(), d.getMonth(), d.getDate());
      const day = dt.getDay();
      const diff = day === 0 ? -6 : 1 - day;
      dt.setDate(dt.getDate() + diff);
      return dt;
    }

    function toISODate(d) {
      const y = d.getFullYear();
      const m = String(d.getMonth() + 1).padStart(2, '0');
      const day = String(d.getDate()).padStart(2, '0');
      return `${y}-${m}-${day}`;
    }

    function parseISODate(iso) {
      const [y, m, d] = iso.split('-').map(Number);
      return new Date(y, m - 1, d);
    }

    function getDateForWeekDay(weekNum, dayIdx) {
      const base = state.baseMondayISO ? parseISODate(state.baseMondayISO) : getMondayOfDate(new Date());
      const dt = new Date(base.getFullYear(), base.getMonth(), base.getDate() + (weekNum - 1) * 7 + dayIdx);
      return dt;
    }

    function formatShortDate(d) {
      return `${String(d.getDate()).padStart(2, '0')}/${String(d.getMonth() + 1).padStart(2, '0')}`;
    }

    function isTodayWeekDay(weekNum, dayIdx) {
      const target = getDateForWeekDay(weekNum, dayIdx);
      return toISODate(target) === toISODate(new Date());
    }

    function isPastWeekDay(weekNum, dayIdx) {
      const target = getDateForWeekDay(weekNum, dayIdx);
      return toISODate(target) < toISODate(new Date());
    }

    function isFutureWeekDay(weekNum, dayIdx) {
      const target = getDateForWeekDay(weekNum, dayIdx);
      return toISODate(target) > toISODate(new Date());
    }

    function getAvailableMakeupCredits() {
      // Every task completed on a day without using make-up (earned naturally on-time) grants 1 credit;
      // Specifically, tasks completed on TODAY grant 1 make-up credit each, minus used make-ups!
      const earnedTodayOrNormal = state.tasks.filter(t => t.done && !t.madeUp && isTodayWeekDay(t.week, t.day)).length;
      const usedCount = state.tasks.filter(t => t.done && t.madeUp).length;
      return Math.max(0, earnedTodayOrNormal - usedCount);
    }

    let state = {
      baseMondayISO: toISODate(getMondayOfDate(new Date())),
      totalWeeks: 4,
      selectedWeek: 1,
      selectedDay: 1, // 0=T2, 1=T3...
      viewMode: 'day', // 'day' | 'week'
      chartMode: 'days', // 'days' | 'weeks'
      filterStatus: 'all',
      filterCategory: 'all',
      searchQuery: '',
      searchAllWeek: false,
      focusSessionsDone: 0,
      savedPlaylists: [
        { id: 'pl1', name: '☕ Lofi Beats (Spotify)', url: 'https://open.spotify.com/playlist/37i9dQZF1DWWQRwui0ExPn' },
        { id: 'pl2', name: '🎧 Lofi Girl (YouTube)', url: 'https://www.youtube.com/watch?v=jfKfPfyJRdk' }
      ],
      tasks: [],
      customRewards: [],
      spentPoints: 0,
      unlockedWeekMilestones: {}, // { "1": ["m25"], ... }
      milestones: [],
      theme: { preset: 'aurora', customImage: '', overlay: 20, appIcon: '📅' },
      seenWrappedPeriods: [],
      shortcutsEnabled: true,
      shortcuts: {
        newTask: 'n',
        search: '/',
        focusTimer: 'f',
        soundModal: 'm',
        toggleView: 'v',
        themeModal: 'g',
        pauseTimer: ' '
      }
    };

    const QUICK_EMOJIS = ['🎁', '☕', '🧋', '🎬', '🎮', '🍰', '🏆', '📚', '🎧', '✈️', '🌸', '💎', '🍜', '🔥', '⭐', '🎯'];
    const APP_ICONS = ['📅', '🚀', '✨', '🎯', '🌿', '⚡', '📘', '🏆'];

    let chartInstance = null;

    const WINDOW_NAME_PREFIX = 'TGB_STATE_V2:';

    function updateStorageBadge(mode) {
      const badge = document.getElementById('storageStatusBadge');
      if (!badge) return;
      if (mode === 'local') {
        badge.textContent = '● Đã lưu trên trình duyệt';
        badge.className = 'inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[10px] font-semibold bg-emerald-50 text-emerald-700 border border-emerald-200/70';
      } else {
        badge.textContent = '● Lưu tạm (F5 giữ nguyên, hãy Xuất sao lưu để lưu lâu dài)';
        badge.className = 'inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[10px] font-semibold bg-amber-50 text-amber-800 border border-amber-200/70';
      }
    }

    function applyParsedState(parsed) {
      state.baseMondayISO = typeof parsed.baseMondayISO === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(parsed.baseMondayISO) ? parsed.baseMondayISO : toISODate(getMondayOfDate(new Date()));
      state.totalWeeks = typeof parsed.totalWeeks === 'number' && parsed.totalWeeks >= 1 ? parsed.totalWeeks : 4;
      state.selectedWeek = typeof parsed.selectedWeek === 'number' ? Math.min(parsed.selectedWeek, state.totalWeeks) : 1;
      state.selectedDay = typeof parsed.selectedDay === 'number' ? parsed.selectedDay : 1;
      state.tasks = Array.isArray(parsed.tasks) ? parsed.tasks : buildDefaultTasks();
      state.customRewards = Array.isArray(parsed.customRewards) ? parsed.customRewards : JSON.parse(JSON.stringify(DEFAULT_CUSTOM_REWARDS));
      state.spentPoints = typeof parsed.spentPoints === 'number' ? parsed.spentPoints : 0;
      state.focusSessionsDone = typeof parsed.focusSessionsDone === 'number' ? parsed.focusSessionsDone : 0;
      if (Array.isArray(parsed.savedPlaylists) && parsed.savedPlaylists.length > 0) state.savedPlaylists = parsed.savedPlaylists;
      state.unlockedWeekMilestones = parsed.unlockedWeekMilestones && typeof parsed.unlockedWeekMilestones === 'object' ? parsed.unlockedWeekMilestones : {};
      state.milestones = Array.isArray(parsed.milestones) && parsed.milestones.length > 0 ? parsed.milestones : JSON.parse(JSON.stringify(DEFAULT_MILESTONES));
      state.seenWrappedPeriods = Array.isArray(parsed.seenWrappedPeriods) ? parsed.seenWrappedPeriods : [];
      if (typeof parsed.shortcutsEnabled === 'boolean') state.shortcutsEnabled = parsed.shortcutsEnabled;
      if (parsed.shortcuts && typeof parsed.shortcuts === 'object') state.shortcuts = { ...state.shortcuts, ...parsed.shortcuts };
      if (parsed.theme && typeof parsed.theme === 'object') state.theme = { preset: parsed.theme.preset || 'aurora', customImage: parsed.theme.customImage || '', overlay: typeof parsed.theme.overlay === 'number' ? parsed.theme.overlay : 20, appIcon: parsed.theme.appIcon || '📅' };
    }

    function resetStateToDefaults() {
      state.baseMondayISO = toISODate(getMondayOfDate(new Date()));
      state.totalWeeks = 4;
      state.selectedWeek = 1;
      const jsDay = new Date().getDay();
      state.selectedDay = jsDay === 0 ? 6 : jsDay - 1;
      state.tasks = buildDefaultTasks();
      state.customRewards = JSON.parse(JSON.stringify(DEFAULT_CUSTOM_REWARDS));
      state.spentPoints = 0;
      state.focusSessionsDone = 0;
      state.unlockedWeekMilestones = {};
      state.milestones = JSON.parse(JSON.stringify(DEFAULT_MILESTONES));
      state.theme = { preset: 'aurora', customImage: '', overlay: 20, appIcon: '📅' };
    }

    function serializeCurrentState() {
      return {
        baseMondayISO: state.baseMondayISO,
        totalWeeks: state.totalWeeks,
        selectedWeek: state.selectedWeek,
        selectedDay: state.selectedDay,
        tasks: state.tasks,
        customRewards: state.customRewards,
        spentPoints: state.spentPoints,
        focusSessionsDone: state.focusSessionsDone,
        savedPlaylists: state.savedPlaylists,
        unlockedWeekMilestones: state.unlockedWeekMilestones,
        milestones: state.milestones,
        theme: state.theme,
        seenWrappedPeriods: state.seenWrappedPeriods,
        shortcutsEnabled: state.shortcutsEnabled,
        shortcuts: state.shortcuts
      };
    }

    function loadProfileData(email) {
      let localOk = false;
      const key = getProfileStorageKey(email);
      try {
        localStorage.setItem('__tgb_test__', '1');
        localStorage.removeItem('__tgb_test__');
        localOk = true;
        const raw = localStorage.getItem(key);
        if (raw) {
          applyParsedState(JSON.parse(raw));
          updateStorageBadge('local');
          updateAccountUI();
          return true;
        }
      } catch (e) {
        localOk = false;
      }

      if (memoryProfiles[key]) {
        applyParsedState(memoryProfiles[key]);
        updateStorageBadge(localOk ? 'local' : 'temp');
        updateAccountUI();
        return true;
      }

      resetStateToDefaults();
      updateStorageBadge(localOk ? 'local' : 'temp');
      updateAccountUI();
      return false;
    }

    function loadState() {
      // Restore window.name mirror first (handles F5 when localStorage is blocked)
      try {
        if (typeof window.name === 'string' && window.name.startsWith(WINDOW_NAME_PREFIX)) {
          const bag = JSON.parse(window.name.slice(WINDOW_NAME_PREFIX.length));
          if (bag && typeof bag === 'object') {
            if (typeof bag.activeEmail === 'string') activeEmail = bag.activeEmail;
            if (Array.isArray(bag.savedAccounts)) savedAccounts = bag.savedAccounts;
            if (bag.profiles && typeof bag.profiles === 'object') memoryProfiles = bag.profiles;
          }
        }
      } catch (e) {}

      try {
        const storedEmail = localStorage.getItem(ACTIVE_EMAIL_KEY);
        if (storedEmail !== null) activeEmail = storedEmail;
        const storedList = localStorage.getItem(ACCOUNTS_LIST_KEY);
        if (storedList) savedAccounts = JSON.parse(storedList);
      } catch (e) {}

      loadProfileData(activeEmail);
    }

    function saveState() {
      const payload = serializeCurrentState();
      const key = getProfileStorageKey(activeEmail);
      memoryProfiles[key] = payload;

      try {
        window.name = WINDOW_NAME_PREFIX + JSON.stringify({
          activeEmail,
          savedAccounts,
          profiles: memoryProfiles
        });
      } catch (e) {}

      try {
        localStorage.setItem(ACTIVE_EMAIL_KEY, activeEmail);
        localStorage.setItem(ACCOUNTS_LIST_KEY, JSON.stringify(savedAccounts));
        localStorage.setItem(key, JSON.stringify(payload));
        updateStorageBadge('local');
      } catch (e) {
        updateStorageBadge('temp');
      }
    }

    function getEarnedPoints() {
      const taskPts = state.tasks.reduce((sum, t) => sum + (t.done ? t.points : 0), 0);
      return taskPts + (state.focusSessionsDone || 0) * 10;
    }

    function getStreakDays() {
      let streak = 0;
      for (let w = 1; w <= state.totalWeeks; w++) {
        for (let d = 0; d < 7; d++) {
          const ds = getDayStats(w, d);
          if (ds.total > 0 && ds.pct >= 80) streak++;
        }
      }
      return streak;
    }

    function isTaskHappeningNow(task) {
      if (task.week !== state.selectedWeek) return false;
      const now = new Date();
      const jsDay = now.getDay();
      const todayIdx = jsDay === 0 ? 6 : jsDay - 1;
      if (task.day !== todayIdx) return false;
      const hhmm = String(now.getHours()).padStart(2, '0') + ':' + String(now.getMinutes()).padStart(2, '0');
      return hhmm >= task.start && hhmm <= task.end && !task.done;
    }

    function getAvailablePoints() {
      return Math.max(0, getEarnedPoints() - state.spentPoints);
    }

    function getWeekStats(weekNum) {
      const weekTasks = state.tasks.filter(t => t.week === weekNum);
      const done = weekTasks.filter(t => t.done).length;
      const total = weekTasks.length;
      const pct = total === 0 ? 0 : Math.round((done / total) * 100);
      return { done, total, pct };
    }

    function getDayStats(weekNum, dayIdx) {
      const dayTasks = state.tasks.filter(t => t.week === weekNum && t.day === dayIdx);
      const done = dayTasks.filter(t => t.done).length;
      const total = dayTasks.length;
      const pct = total === 0 ? 0 : Math.round((done / total) * 100);
      return { done, total, pct };
    }

    function getOverallPercent() {
      if (state.tasks.length === 0) return 0;
      const done = state.tasks.filter(t => t.done).length;
      return Math.round((done / state.tasks.length) * 100);
    }

    function formatDateVN() {
      const now = new Date();
      const days = ['Chủ Nhật', 'Thứ Hai', 'Thứ Ba', 'Thứ Tư', 'Thứ Năm', 'Thứ Sáu', 'Thứ Bảy'];
      const dd = String(now.getDate()).padStart(2, '0');
      const mm = String(now.getMonth() + 1).padStart(2, '0');
      const hh = String(now.getHours()).padStart(2, '0');
      const mi = String(now.getMinutes()).padStart(2, '0');
      const ss = String(now.getSeconds()).padStart(2, '0');
      return `${hh}:${mi}:${ss} • ${days[now.getDay()]}, ${dd}/${mm}/${now.getFullYear()}`;
    }

    function renderIconHtml(iconVal, imgClass = 'w-full h-full object-cover') {
      const val = iconVal || '🎁';
      if (typeof val === 'string' && val.startsWith('data:image')) {
        return `<img src="${val}" alt="icon" class="${imgClass}" />`;
      }
      return escapeHtml(val);
    }

    function resizeIconFile(file, callback) {
      const reader = new FileReader();
      reader.onload = () => {
        const img = new Image();
        img.onload = () => {
          const maxDim = 128;
          let w = img.width, h = img.height;
          if (w > maxDim || h > maxDim) {
            const ratio = Math.min(maxDim / w, maxDim / h);
            w = Math.round(w * ratio);
            h = Math.round(h * ratio);
          }
          const canvas = document.createElement('canvas');
          canvas.width = w;
          canvas.height = h;
          const ctx = canvas.getContext('2d');
          ctx.drawImage(img, 0, 0, w, h);
          callback(canvas.toDataURL('image/png'));
        };
        img.onerror = () => callback(reader.result);
        img.src = reader.result;
      };
      reader.readAsDataURL(file);
    }

    function escapeHtml(str) {
      return String(str)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;');
    }

    function getPriorityBadge(priority) {
      if (priority === 'high') return '<span class="text-[10px] font-bold text-rose-700 bg-rose-50 border border-rose-200/70 px-1.5 py-0.5 rounded-md">🔥 Cao</span>';
      if (priority === 'low') return '<span class="text-[10px] font-semibold text-emerald-700 bg-emerald-50 border border-emerald-200/70 px-1.5 py-0.5 rounded-md">🌿 Nhẹ</span>';
      return '<span class="text-[10px] font-semibold text-slate-600 bg-slate-100 border border-slate-200/70 px-1.5 py-0.5 rounded-md">⚡ TB</span>';
    }

    function getCategoryStyle(category) {
      switch (category) {
        case 'Công việc': return 'bg-blue-50 text-blue-700 border-blue-200/70';
        case 'Học tập': return 'bg-violet-50 text-violet-700 border-violet-200/70';
        case 'Sức khỏe': return 'bg-emerald-50 text-emerald-700 border-emerald-200/70';
        default: return 'bg-amber-50 text-amber-700 border-amber-200/70';
      }
    }

    function showToast(title, message, type = 'success') {
      const container = document.getElementById('toastContainer');
      const el = document.createElement('div');
      const colors = type === 'reward'
        ? 'bg-gradient-to-r from-amber-500 to-orange-500 text-white border-amber-400'
        : type === 'error'
        ? 'bg-rose-600 text-white border-rose-500'
        : 'bg-slate-900 text-white border-slate-800';
      el.className = `pointer-events-auto rounded-xl border px-4 py-3 shadow-lg flex items-start gap-3 animate-pop ${colors}`;
      el.innerHTML = `
        <div class="text-lg leading-none mt-0.5">${type === 'reward' ? '🎉' : type === 'error' ? '⚠️' : '✅'}</div>
        <div class="flex-1 min-w-0">
          <p class="text-sm font-bold leading-snug">${escapeHtml(title)}</p>
          <p class="text-xs opacity-90 mt-0.5">${escapeHtml(message)}</p>
        </div>
      `;
      container.appendChild(el);
      setTimeout(() => {
        el.style.opacity = '0';
        el.style.transition = 'opacity 0.25s ease';
        setTimeout(() => el.remove(), 260);
      }, 3400);
    }

    function fireConfetti() {
      if (typeof confetti === 'function') {
        confetti({ particleCount: 65, spread: 70, origin: { y: 0.65 } });
      }
    }

    function getSortedMilestones() {
      return [...state.milestones].sort((a, b) => a.percent - b.percent);
    }

    function checkWeekMilestones(weekNum, pct) {
      const key = String(weekNum);
      if (!Array.isArray(state.unlockedWeekMilestones[key])) {
        state.unlockedWeekMilestones[key] = [];
      }
      const unlocked = state.unlockedWeekMilestones[key];
      let newly = [];
      getSortedMilestones().forEach(m => {
        if (pct >= m.percent && !unlocked.includes(m.id)) {
          unlocked.push(m.id);
          newly.push(m);
        }
      });
      if (newly.length > 0) {
        const latest = newly[newly.length - 1];
        fireConfetti();
        showToast(`Tuần ${weekNum} đạt ${latest.percent}%!`, `${latest.emoji} Mở khóa: ${latest.title}`, 'reward');
      }
    }

    function renderWeekTabs() {
      const container = document.getElementById('weekTabsContainer');
      let html = '';
      for (let w = 1; w <= state.totalWeeks; w++) {
        const ws = getWeekStats(w);
        const active = w === state.selectedWeek;
        const mon = getDateForWeekDay(w, 0);
        const sun = getDateForWeekDay(w, 6);
        const isCurrentWeek = toISODate(mon) === toISODate(getMondayOfDate(new Date()));
        html += `
          <button type="button" data-week="${w}" class="week-tab shrink-0 px-3.5 py-2 rounded-xl border text-left transition cursor-pointer ${
            active
              ? 'bg-indigo-600 text-white border-indigo-600 shadow-xs'
              : 'bg-slate-50 text-slate-700 border-slate-200 hover:bg-slate-100'
          }">
            <div class="flex items-center gap-2">
              <span class="text-xs font-bold">Tuần ${w}${isCurrentWeek ? ' • Hiện tại' : ''}</span>
              <span class="text-[10px] font-bold px-1.5 py-0.5 rounded-full ${
                active ? 'bg-white/20 text-white' : 'bg-slate-200 text-slate-700'
              }">${ws.pct}%</span>
            </div>
            <p class="text-[10px] mt-0.5 ${active ? 'text-indigo-100' : 'text-slate-500'}">${formatShortDate(mon)} – ${formatShortDate(sun)}</p>
          </button>
        `;
      }
      container.innerHTML = html;
    }

    function renderProgress() {
      const ws = getWeekStats(state.selectedWeek);
      const overallPct = getOverallPercent();
      const availablePts = getAvailablePoints();
      const unlockedCount = getSortedMilestones().filter(m => ws.pct >= m.percent).length;

      document.getElementById('progressScopeLabel').textContent = `Tiến độ Tuần ${state.selectedWeek}`;
      document.getElementById('progressPercentText').textContent = `${ws.pct}%`;
      document.getElementById('progressBarFill').style.width = `${ws.pct}%`;

      document.getElementById('totalWeeksLabel').textContent = `${state.totalWeeks} tuần`;
      document.getElementById('overallPercentText').textContent = `${overallPct}%`;
      document.getElementById('overallBarFill').style.width = `${overallPct}%`;

      document.getElementById('statTasksDone').textContent = `${ws.done}/${ws.total}`;
      document.getElementById('statPoints').textContent = `${availablePts}đ`;
      document.getElementById('statRewards').textContent = `${unlockedCount}/${state.milestones.length}`;
      const streakEl = document.getElementById('statStreak');
      if (streakEl) streakEl.textContent = `${getStreakDays()} ngày 🔥`;
      const mkEl = document.getElementById('statMakeup');
      if (mkEl) mkEl.textContent = `${getAvailableMakeupCredits()} 🔄`;
      const expLbl = document.getElementById('exportWeekNumLabel');
      if (expLbl) expLbl.textContent = state.selectedWeek;

      const badge = document.getElementById('statusBadge');
      if (ws.total === 0) {
        badge.textContent = 'Chưa có việc';
        badge.className = 'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-slate-100 text-slate-600';
      } else if (ws.pct === 100) {
        badge.textContent = 'Hoàn thành tuần!';
        badge.className = 'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-emerald-100 text-emerald-700';
      } else if (ws.pct >= 50) {
        badge.textContent = 'Đang tăng tốc';
        badge.className = 'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-amber-100 text-amber-800';
      } else if (ws.pct > 0) {
        badge.textContent = 'Đang tiến triển';
        badge.className = 'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-indigo-50 text-indigo-700';
      } else {
        badge.textContent = 'Sẵn sàng';
        badge.className = 'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-slate-100 text-slate-600';
      }

      const ticksEl = document.getElementById('milestoneTicks');
      if (ticksEl) {
        const sortedMs = getSortedMilestones();
        ticksEl.innerHTML = `<span class="text-slate-600">0%</span>` + sortedMs.map(m => `
          <span class="inline-flex items-center gap-1 ${ws.pct >= m.percent ? 'text-indigo-700 font-bold' : ''}">${m.percent}% <span class="inline-flex w-3.5 h-3.5 items-center justify-center overflow-hidden rounded-xs">${renderIconHtml(m.emoji)}</span></span>
        `).join('');
      }
    }

    function renderChart() {
      const canvas = document.getElementById('progressChart');
      if (!canvas || typeof Chart === 'undefined') return;

      let labels = [];
      let data = [];
      let barColors = [];

      if (chartInstance) {
        chartInstance.destroy();
      }

      if (state.chartMode === 'categories') {
        document.getElementById('chartTitleText').textContent = `Phân bổ nhóm việc (Tuần ${state.selectedWeek})`;
        const cats = ['Công việc', 'Học tập', 'Sức khỏe', 'Cá nhân'];
        const counts = cats.map(c => state.tasks.filter(t => t.week === state.selectedWeek && t.category === c).length);
        chartInstance = new Chart(canvas, {
          type: 'doughnut',
          data: {
            labels: cats,
            datasets: [{
              data: counts.some(x => x > 0) ? counts : [1, 0, 0, 0],
              backgroundColor: ['#3b82f6', '#8b5cf6', '#10b981', '#f59e0b'],
              borderWidth: 2,
              borderColor: '#ffffff'
            }]
          },
          options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
              legend: { position: 'right', labels: { boxWidth: 12, font: { size: 11 } } }
            }
          }
        });
        return;
      }

      if (state.chartMode === 'days') {
        document.getElementById('chartTitleText').textContent = `Biểu đồ Tuần ${state.selectedWeek} (T2 – CN)`;
        labels = DAY_LABELS;
        for (let d = 0; d < 7; d++) {
          const ds = getDayStats(state.selectedWeek, d);
          data.push(ds.pct);
          barColors.push(d === state.selectedDay ? '#4f46e5' : '#a5b4fc');
        }
      } else {
        document.getElementById('chartTitleText').textContent = 'So sánh tiến độ các tuần';
        for (let w = 1; w <= state.totalWeeks; w++) {
          labels.push(`Tuần ${w}`);
          const ws = getWeekStats(w);
          data.push(ws.pct);
          barColors.push(w === state.selectedWeek ? '#10b981' : '#6ee7b7');
        }
      }

      chartInstance = new Chart(canvas, {
        type: 'bar',
        data: {
          labels,
          datasets: [{
            label: 'Hoàn thành (%)',
            data,
            backgroundColor: barColors,
            borderRadius: 8,
            maxBarThickness: 34
          }]
        },
        options: {
          responsive: true,
          maintainAspectRatio: false,
          plugins: {
            legend: { display: false },
            tooltip: {
              callbacks: {
                label: (ctx) => ` ${ctx.parsed.y}% hoàn thành`
              }
            }
          },
          scales: {
            y: {
              beginAtZero: true,
              max: 100,
              ticks: {
                stepSize: 25,
                callback: (v) => `${v}%`,
                font: { size: 11 }
              },
              grid: { color: '#f1f5f9' }
            },
            x: {
              grid: { display: false },
              ticks: { font: { size: 11, weight: '600' } }
            }
          }
        }
      });
    }

    function renderDaySelectorStrip() {
      const strip = document.getElementById('daySelectorStrip');
      if (state.viewMode === 'week') {
        strip.classList.add('hidden');
        return;
      }
      strip.classList.remove('hidden');

      strip.innerHTML = DAY_LABELS.map((lbl, idx) => {
        const ds = getDayStats(state.selectedWeek, idx);
        const active = idx === state.selectedDay;
        const dt = getDateForWeekDay(state.selectedWeek, idx);
        const isToday = isTodayWeekDay(state.selectedWeek, idx);
        return `
          <button type="button" data-day="${idx}" class="day-pill relative flex flex-col items-center p-2 rounded-xl border transition cursor-pointer ${
            active
              ? 'bg-indigo-600 text-white border-indigo-600 shadow-xs'
              : isToday
              ? 'bg-emerald-50/70 text-emerald-900 border-emerald-300 hover:bg-emerald-100/70'
              : 'bg-slate-50 text-slate-700 border-slate-200 hover:bg-slate-100'
          }">
            <span class="text-xs font-bold flex items-center gap-1">${lbl}${isToday ? '<span class="w-1.5 h-1.5 rounded-full bg-emerald-400"></span>' : ''}</span>
            <span class="text-[10px] font-medium ${active ? 'text-indigo-100' : 'text-slate-500'}">${formatShortDate(dt)}</span>
            <span class="text-[10px] mt-0.5 ${active ? 'text-indigo-100' : 'text-slate-500'}">${ds.done}/${ds.total}</span>
            <div class="w-full h-1.5 rounded-full mt-1 overflow-hidden ${active ? 'bg-white/25' : 'bg-slate-200'}">
              <div class="h-full rounded-full ${active ? 'bg-white' : 'bg-emerald-500'}" style="width: ${ds.pct}%"></div>
            </div>
          </button>
        `;
      }).join('');
    }

    function filterTaskList(tasks) {
      const q = (state.searchQuery || '').trim().toLowerCase();
      return tasks
        .filter(t => {
          const statusOk = state.filterStatus === 'all'
            || (state.filterStatus === 'done' && t.done)
            || (state.filterStatus === 'pending' && !t.done);
          const catOk = state.filterCategory === 'all' || t.category === state.filterCategory;
          const queryOk = !q || t.title.toLowerCase().includes(q) || t.category.toLowerCase().includes(q);
          return statusOk && catOk && queryOk;
        })
        .sort((a, b) => (a.day - b.day) || ((a.order ?? 9999) - (b.order ?? 9999)) || a.start.localeCompare(b.start));
    }

    function renderTasks() {
      const listEl = document.getElementById('taskList');
      const gridEl = document.getElementById('weeklyGrid');

      if (state.viewMode === 'week') {
        listEl.classList.add('hidden');
        gridEl.classList.remove('hidden');
        gridEl.classList.add('grid');

        gridEl.innerHTML = DAY_LABELS.map((lbl, dayIdx) => {
          const dayTasks = filterTaskList(state.tasks.filter(t => t.week === state.selectedWeek && t.day === dayIdx));
          const ds = getDayStats(state.selectedWeek, dayIdx);
          return `
            <div class="rounded-xl border ${isTodayWeekDay(state.selectedWeek, dayIdx) ? 'border-emerald-300 bg-emerald-50/30' : 'border-slate-200 bg-slate-50/60'} p-2.5 flex flex-col gap-2 min-h-[160px]">
              <div class="flex items-center justify-between border-b border-slate-200/70 pb-1.5">
                <div>
                  <span class="text-xs font-bold text-slate-800">${DAY_FULL_NAMES[dayIdx]}</span>
                  <span class="block text-[10px] text-slate-500">${formatShortDate(getDateForWeekDay(state.selectedWeek, dayIdx))}${isTodayWeekDay(state.selectedWeek, dayIdx) ? ' • Hôm nay' : ''}</span>
                </div>
                <span class="text-[10px] font-bold px-1.5 py-0.5 rounded-md ${ds.pct === 100 && ds.total > 0 ? 'bg-emerald-100 text-emerald-700' : 'bg-slate-200 text-slate-600'}">${ds.done}/${ds.total}</span>
              </div>
              <div class="space-y-1.5 flex-1">
                ${dayTasks.length === 0 ? '<p class="text-[11px] text-slate-400 text-center py-4">Trống</p>' : dayTasks.map(task => `
                  <div class="p-2 rounded-lg border text-left transition ${task.done ? 'bg-emerald-50/70 border-emerald-200' : 'bg-white border-slate-200'}">
                    <div class="flex items-start gap-1.5">
                      <button type="button" data-action="toggle" data-id="${task.id}" title="${isTodayWeekDay(task.week, task.day) ? 'Đánh dấu hoàn thành' : 'Chỉ được tích hoàn thành vào đúng ngày thực tế'}" class="mt-0.5 w-4 h-4 rounded border flex items-center justify-center shrink-0 cursor-pointer ${task.done ? 'bg-emerald-500 border-emerald-500 text-white' : isTodayWeekDay(task.week, task.day) ? 'border-slate-300 bg-white' : 'border-slate-200 bg-slate-100 text-slate-400'}">
                        ${task.done ? '<i data-lucide="check" class="w-3 h-3"></i>' : (!isTodayWeekDay(task.week, task.day) ? '<i data-lucide="lock" class="w-2.5 h-2.5"></i>' : '')}
                      </button>
                      <div class="min-w-0 flex-1">
                        <p class="text-[10px] font-bold text-indigo-600">${escapeHtml(task.start)}</p>
                        <p class="text-xs font-semibold leading-snug break-words ${task.done ? 'line-through text-slate-400' : 'text-slate-800'}">${escapeHtml(task.title)}</p>
                      </div>
                    </div>
                  </div>
                `).join('')}
              </div>
              <button type="button" data-quick-add-day="${dayIdx}" class="w-full py-1 text-[11px] font-semibold text-indigo-600 hover:bg-indigo-50 rounded-lg transition cursor-pointer">+ Thêm</button>
            </div>
          `;
        }).join('');
        return;
      }

      // Day View
      gridEl.classList.add('hidden');
      gridEl.classList.remove('grid');
      listEl.classList.remove('hidden');

      const baseTasks = state.searchAllWeek
        ? state.tasks.filter(t => t.week === state.selectedWeek)
        : state.tasks.filter(t => t.week === state.selectedWeek && t.day === state.selectedDay);
      const dayTasks = filterTaskList(baseTasks);

      if (dayTasks.length === 0) {
        listEl.innerHTML = `
          <div class="text-center py-10 px-4 border border-dashed border-slate-200 rounded-xl bg-slate-50/50">
            <p class="text-sm font-semibold text-slate-700">Chưa có công việc cho ${DAY_FULL_NAMES[state.selectedDay]} (Tuần ${state.selectedWeek})</p>
            <p class="text-xs text-slate-500 mt-1">Nhấn "Thêm công việc" để lên lịch cho ngày này hoặc lặp cả tuần.</p>
          </div>
        `;
        return;
      }

      listEl.innerHTML = dayTasks.map(task => {
        const catClass = getCategoryStyle(task.category);
        return `
          <div draggable="true" data-drag-id="${task.id}" class="task-draggable group flex items-start sm:items-center gap-3 p-3.5 rounded-xl border transition-all ${
            task.done
              ? 'bg-emerald-50/40 border-emerald-200/70'
              : task.priority === 'high'
              ? 'bg-white border-rose-200/90 hover:border-rose-300 hover:shadow-xs'
              : 'bg-white border-slate-200 hover:border-indigo-300 hover:shadow-xs'
          }">
            <button type="button" data-action="toggle" data-id="${task.id}" aria-label="Đánh dấu hoàn thành"
              title="${isTodayWeekDay(task.week, task.day) ? 'Đánh dấu hoàn thành' : (isPastWeekDay(task.week, task.day) && !task.done ? 'Việc bỏ lỡ: Bấm để dùng Lượt bù' : 'Chưa đến ngày thực tế')}"
              class="mt-0.5 sm:mt-0 w-6 h-6 rounded-lg border-2 flex items-center justify-center shrink-0 transition cursor-pointer ${
                task.done
                  ? 'bg-emerald-500 border-emerald-500 text-white'
                  : isTodayWeekDay(task.week, task.day)
                  ? 'border-slate-300 hover:border-indigo-500 bg-white'
                  : isPastWeekDay(task.week, task.day)
                  ? 'border-sky-300 bg-sky-50 text-sky-600 hover:bg-sky-100'
                  : 'border-slate-200 bg-slate-100 text-slate-400'
              }">
              ${task.done ? '<i data-lucide="check" class="w-4 h-4"></i>' : (isPastWeekDay(task.week, task.day) ? '<i data-lucide="rotate-ccw" class="w-3.5 h-3.5"></i>' : (!isTodayWeekDay(task.week, task.day) ? '<i data-lucide="lock" class="w-3.5 h-3.5"></i>' : ''))}
            </button>

            <div class="flex-1 min-w-0">
              <div class="flex flex-wrap items-center gap-2 mb-1">
                ${state.searchAllWeek ? `<span class="text-[11px] font-bold text-slate-700 bg-slate-100 px-2 py-0.5 rounded-md">${DAY_LABELS[task.day]}</span>` : ''}
                <span class="text-xs font-bold tabular-nums text-indigo-700 bg-indigo-50 px-2 py-0.5 rounded-md">
                  ${escapeHtml(task.start)} – ${escapeHtml(task.end)}
                </span>
                ${isTaskHappeningNow(task) ? '<span class="text-[10px] font-bold text-rose-700 bg-rose-100 px-2 py-0.5 rounded-full animate-pulse">Đang diễn ra</span>' : ''}
                <span class="text-[11px] font-semibold px-2 py-0.5 rounded-md border ${catClass}">
                  ${escapeHtml(task.category)}
                </span>
                <span class="text-[11px] font-bold text-amber-600 bg-amber-50 px-2 py-0.5 rounded-md">
                  +${task.points}đ
                </span>
                ${getPriorityBadge(task.priority || 'medium')}
                ${task.madeUp ? '<span class="text-[10px] font-bold text-sky-700 bg-sky-50 border border-sky-200 px-1.5 py-0.5 rounded-md">🔄 Đã bù</span>' : ''}
              </div>
              <p class="text-sm font-semibold leading-snug ${task.done ? 'line-through text-slate-400' : 'text-slate-900'}">
                ${escapeHtml(task.title)}
              </p>
            </div>

            <div class="flex items-center gap-1 shrink-0 sm:opacity-75 group-hover:opacity-100 transition">
              <button type="button" data-action="focus" data-id="${task.id}" title="Tập trung (Pomodoro)"
                class="p-1.5 rounded-lg text-slate-400 hover:text-rose-600 hover:bg-rose-50 cursor-pointer">
                <i data-lucide="timer" class="w-4 h-4"></i>
              </button>
              <button type="button" data-action="edit" data-id="${task.id}" title="Chỉnh sửa"
                class="p-1.5 rounded-lg text-slate-400 hover:text-indigo-600 hover:bg-indigo-50 cursor-pointer">
                <i data-lucide="pencil" class="w-4 h-4"></i>
              </button>
              <button type="button" data-action="delete" data-id="${task.id}" title="Xóa"
                class="p-1.5 rounded-lg text-slate-400 hover:text-rose-600 hover:bg-rose-50 cursor-pointer">
                <i data-lucide="trash-2" class="w-4 h-4"></i>
              </button>
            </div>
          </div>
        `;
      }).join('');
    }

    function renderMilestones() {
      const ws = getWeekStats(state.selectedWeek);
      const container = document.getElementById('milestoneList');
      container.innerHTML = getSortedMilestones().map(m => {
        const unlocked = ws.pct >= m.percent;
        return `
          <div class="p-3 rounded-xl border transition-all ${
            unlocked
              ? 'bg-gradient-to-br from-amber-50 to-orange-50/60 border-amber-200 shadow-xs'
              : 'bg-slate-50/70 border-slate-200/80 opacity-85'
          }">
            <div class="flex items-start gap-2.5">
              <div class="w-9 h-9 rounded-xl flex items-center justify-center text-lg shrink-0 overflow-hidden ${
                unlocked ? 'bg-white shadow-xs' : 'bg-slate-200/70 grayscale'
              }">
                ${renderIconHtml(m.emoji)}
              </div>
              <div class="flex-1 min-w-0">
                <div class="flex items-center justify-between gap-2">
                  <span class="text-[11px] font-bold uppercase tracking-wider ${unlocked ? 'text-amber-700' : 'text-slate-500'}">
                    Mốc ${m.percent}%
                  </span>
                  <div class="flex items-center gap-1">
                    <span class="inline-flex items-center gap-1 text-[10px] font-semibold px-2 py-0.5 rounded-full ${
                      unlocked ? 'bg-emerald-100 text-emerald-700' : 'bg-slate-200 text-slate-600'
                    }">
                      <i data-lucide="${unlocked ? 'unlock' : 'lock'}" class="w-3 h-3"></i>
                      ${unlocked ? 'Đã mở' : `Cần ${m.percent}%`}
                    </span>
                    <button type="button" data-action="edit-milestone" data-id="${m.id}" title="Chỉnh sửa mốc" class="p-1 rounded-md text-slate-400 hover:text-amber-700 hover:bg-amber-100/70 cursor-pointer">
                      <i data-lucide="pencil" class="w-3.5 h-3.5"></i>
                    </button>
                  </div>
                </div>
                <h3 class="text-xs sm:text-sm font-bold text-slate-900 mt-0.5">${escapeHtml(m.title)}</h3>
                <p class="text-[11px] text-slate-600 mt-0.5 leading-relaxed">${escapeHtml(m.desc)}</p>
                ${unlocked ? `
                  <div class="mt-1.5 px-2 py-1 rounded-lg bg-white/80 border border-amber-200/70 text-[11px] font-medium text-amber-900">
                    ✨ ${escapeHtml(m.bonusTip)}
                  </div>
                ` : ''}
              </div>
            </div>
          </div>
        `;
      }).join('');
    }

    function renderCustomRewards() {
      const availablePts = getAvailablePoints();
      const container = document.getElementById('customRewardList');

      if (state.customRewards.length === 0) {
        container.innerHTML = `<p class="text-xs text-slate-500 text-center py-4">Chưa có phần thưởng tự tạo nào.</p>`;
        return;
      }

      container.innerHTML = state.customRewards.map(r => {
        const canRedeem = availablePts >= r.cost;
        return `
          <div class="p-3 rounded-xl border border-slate-200 bg-white flex items-center justify-between gap-2.5">
            <div class="flex items-center gap-2.5 min-w-0">
              <div class="w-9 h-9 rounded-xl bg-violet-50 flex items-center justify-center text-lg shrink-0 overflow-hidden">
                ${renderIconHtml(r.emoji)}
              </div>
              <div class="min-w-0">
                <div class="flex items-center gap-1.5">
                  <h3 class="text-xs sm:text-sm font-bold text-slate-900 truncate">${escapeHtml(r.title)}</h3>
                  ${r.redeemedCount > 0 ? `<span class="text-[10px] font-semibold px-1.5 py-0.5 rounded-md bg-emerald-50 text-emerald-700">${r.redeemedCount}x</span>` : ''}
                </div>
                <p class="text-[11px] text-slate-500 truncate">${escapeHtml(r.desc || 'Phần thưởng tự chọn')}</p>
              </div>
            </div>
            <div class="flex items-center gap-1 shrink-0">
              <button type="button" data-action="redeem" data-id="${r.id}" ${canRedeem ? '' : 'disabled'}
                class="px-2.5 py-1.5 rounded-xl text-xs font-bold transition cursor-pointer ${
                  canRedeem
                    ? 'bg-violet-600 text-white hover:bg-violet-700 shadow-xs active:scale-[0.97]'
                    : 'bg-slate-100 text-slate-400 cursor-not-allowed'
                }">
                Đổi ${r.cost}đ
              </button>
              <button type="button" data-action="edit-reward" data-id="${r.id}" title="Chỉnh sửa phần thưởng"
                class="p-1.5 rounded-lg text-slate-400 hover:text-violet-600 hover:bg-violet-50 cursor-pointer">
                <i data-lucide="pencil" class="w-3.5 h-3.5"></i>
              </button>
              <button type="button" data-action="delete-reward" data-id="${r.id}" title="Xóa phần thưởng"
                class="p-1.5 rounded-lg text-slate-400 hover:text-rose-600 hover:bg-rose-50 cursor-pointer">
                <i data-lucide="trash-2" class="w-3.5 h-3.5"></i>
              </button>
            </div>
          </div>
        `;
      }).join('');
    }

    const BG_PRESETS = {
      clean: 'linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%)',
      aurora: 'linear-gradient(135deg, #eef2ff 0%, #f5f3ff 50%, #e0f2fe 100%)',
      sunset: 'linear-gradient(135deg, #fef3c7 0%, #ffedd5 50%, #ffe4e6 100%)',
      forest: 'linear-gradient(135deg, #d1fae5 0%, #ecfdf5 50%, #cffafe 100%)',
      midnight: 'linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #0f172a 100%)'
    };

    function applyTheme() {
      const overlayEl = document.getElementById('bgOverlay');
      const slider = document.getElementById('bgOverlayRange');
      const label = document.getElementById('overlayValueLabel');
      const t = state.theme || { preset: 'aurora', customImage: '', overlay: 20 };

      if (t.customImage) {
        document.body.style.backgroundImage = `url("${t.customImage}")`;
        document.body.style.backgroundColor = '#0f172a';
      } else {
        document.body.style.backgroundImage = BG_PRESETS[t.preset] || BG_PRESETS.aurora;
      }

      const alpha = (t.overlay || 0) / 100;
      const isDarkPreset = !t.customImage && t.preset === 'midnight';
      overlayEl.style.backgroundColor = isDarkPreset ? `rgba(15, 23, 42, ${alpha})` : `rgba(255, 255, 255, ${alpha * 0.65})`;
      overlayEl.style.backdropFilter = t.customImage && alpha > 0 ? `blur(${Math.round(alpha * 8)}px)` : 'none';

      const appIconDisp = document.getElementById('appIconDisplay');
      const appIconInp = document.getElementById('appIconInput');
      if (appIconDisp) appIconDisp.innerHTML = renderIconHtml(t.appIcon || '📅');
      if (appIconInp) appIconInp.value = (t.appIcon && t.appIcon.startsWith('data:image')) ? '' : (t.appIcon || '📅');
      if (slider) slider.value = t.overlay;
      if (label) label.textContent = `${t.overlay}%`;

      document.querySelectorAll('.preset-btn').forEach(btn => {
        const active = !t.customImage && btn.dataset.preset === t.preset;
        btn.classList.toggle('border-indigo-600', active);
        btn.classList.toggle('ring-2', active);
        btn.classList.toggle('ring-indigo-300', active);
        btn.classList.toggle('border-slate-200', !active);
      });
    }

    function renderBadges() {
      const totalDone = state.tasks.filter(t => t.done).length;
      const streak = getStreakDays();
      const hasFullWeek = Array.from({ length: state.totalWeeks }, (_, i) => getWeekStats(i + 1)).some(ws => ws.total > 0 && ws.pct === 100);
      const badges = [
        { emoji: '🌱', name: 'Khởi đầu', ok: totalDone >= 1 },
        { emoji: '🔥', name: 'Chuỗi 3 ngày', ok: streak >= 3 },
        { emoji: '⏱️', name: 'Tập trung', ok: (state.focusSessionsDone || 0) >= 1 },
        { emoji: '👑', name: '100% Tuần', ok: hasFullWeek }
      ];
      const unlocked = badges.filter(b => b.ok).length;
      const countEl = document.getElementById('badgeCountLabel');
      if (countEl) countEl.textContent = `${unlocked}/${badges.length}`;
      const grid = document.getElementById('badgesGrid');
      if (!grid) return;
      grid.innerHTML = badges.map(b => `
        <div title="${b.name}" class="flex flex-col items-center p-2 rounded-xl border text-center transition ${
          b.ok ? 'bg-amber-50 border-amber-200' : 'bg-slate-50 border-slate-200/70 opacity-50 grayscale'
        }">
          <span class="text-xl leading-none mb-1">${b.emoji}</span>
          <span class="text-[10px] font-semibold text-slate-700 leading-tight">${b.name}</span>
        </div>
      `).join('');
    }

    function renderAll() {
      applyTheme();
      renderBadges();
      renderWeekTabs();
      renderProgress();
      renderChart();
      renderDaySelectorStrip();
      renderTasks();
      renderMilestones();
      renderCustomRewards();
      if (window.lucide) lucide.createIcons();
    }

    // Modal helpers
    function populateTaskWeekSelect() {
      const sel = document.getElementById('taskWeekInput');
      let opts = '';
      for (let w = 1; w <= state.totalWeeks; w++) {
        opts += `<option value="${w}">Tuần ${w}</option>`;
      }
      sel.innerHTML = opts;
    }

    function openTaskModal(task = null, presetDay = null) {
      populateTaskWeekSelect();
      const daySel = document.getElementById('taskDayInput');
      if (daySel) {
        daySel.innerHTML = DAY_FULL_NAMES.map((name, i) => `<option value="${i}">${name} (${formatShortDate(getDateForWeekDay(state.selectedWeek, i))})</option>`).join('');
      }
      const modal = document.getElementById('taskModal');
      const repeatWrapper = document.getElementById('repeatDaysWrapper');
      document.getElementById('taskModalTitle').textContent = task ? 'Chỉnh sửa công việc' : 'Thêm công việc mới';
      document.getElementById('taskIdInput').value = task ? task.id : '';
      document.getElementById('taskTitleInput').value = task ? task.title : '';
      document.getElementById('taskWeekInput').value = task ? task.week : state.selectedWeek;
      document.getElementById('taskDayInput').value = task ? task.day : (presetDay !== null ? presetDay : state.selectedDay);
      document.getElementById('taskStartInput').value = task ? task.start : '09:00';
      document.getElementById('taskEndInput').value = task ? task.end : '10:00';
      document.getElementById('taskCategoryInput').value = task ? task.category : 'Công việc';
      document.getElementById('taskPointsInput').value = task ? task.points : 20;
      document.getElementById('taskPriorityInput').value = task ? (task.priority || 'medium') : 'medium';
      document.getElementById('taskRepeatWeekdays').checked = false;
      repeatWrapper.style.display = task ? 'none' : 'block';
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      document.getElementById('taskTitleInput').focus();
    }

    function closeTaskModal() {
      const modal = document.getElementById('taskModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function renderEmojiPicker(containerId, emojis, targetInputId) {
      const el = document.getElementById(containerId);
      if (!el) return;
      el.innerHTML = emojis.map(em => `
        <button type="button" data-emoji="${em}" class="w-8 h-8 rounded-lg bg-slate-100 hover:bg-indigo-100 text-base flex items-center justify-center transition cursor-pointer">${em}</button>
      `).join('');
      el.onclick = (e) => {
        const b = e.target.closest('button[data-emoji]');
        if (b) {
          const inp = document.getElementById(targetInputId);
          inp.value = b.dataset.emoji;
          inp.dataset.customIcon = '';
          if (targetInputId === 'rewardEmojiInput') {
            document.getElementById('rewardIconPreview').innerHTML = renderIconHtml(b.dataset.emoji);
          } else if (targetInputId === 'milestoneEmojiInput') {
            document.getElementById('milestoneIconPreview').innerHTML = renderIconHtml(b.dataset.emoji);
          } else if (targetInputId === 'appIconInput') {
            state.theme.appIcon = b.dataset.emoji;
            saveState();
            applyTheme();
          }
        }
      };
    }

    function openRewardModal(reward = null) {
      const modal = document.getElementById('rewardModal');
      document.getElementById('rewardModalTitle').textContent = reward ? 'Chỉnh sửa phần thưởng' : 'Thêm phần thưởng mới';
      document.getElementById('rewardIdInput').value = reward ? reward.id : '';
      document.getElementById('rewardTitleInput').value = reward ? reward.title : '';
      document.getElementById('rewardDescInput').value = reward ? reward.desc : '';
      const rIcon = reward ? reward.emoji : '🎁';
      const rInp = document.getElementById('rewardEmojiInput');
      rInp.value = rIcon.startsWith('data:image') ? '' : rIcon;
      rInp.dataset.customIcon = rIcon.startsWith('data:image') ? rIcon : '';
      document.getElementById('rewardIconPreview').innerHTML = renderIconHtml(rIcon);
      document.getElementById('rewardCostInput').value = reward ? reward.cost : 60;
      renderEmojiPicker('rewardEmojiPicker', QUICK_EMOJIS, 'rewardEmojiInput');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      document.getElementById('rewardTitleInput').focus();
    }

    function openMilestoneModal(milestone = null) {
      const modal = document.getElementById('milestoneModal');
      const delBtn = document.getElementById('btnDeleteMilestone');
      document.getElementById('milestoneModalTitle').textContent = milestone ? 'Chỉnh sửa mốc thưởng' : 'Thêm mốc thưởng mới';
      document.getElementById('milestoneIdInput').value = milestone ? milestone.id : '';
      document.getElementById('milestonePercentInput').value = milestone ? milestone.percent : 50;
      const mIcon = milestone ? milestone.emoji : '🎯';
      const mInp = document.getElementById('milestoneEmojiInput');
      mInp.value = mIcon.startsWith('data:image') ? '' : mIcon;
      mInp.dataset.customIcon = mIcon.startsWith('data:image') ? mIcon : '';
      document.getElementById('milestoneIconPreview').innerHTML = renderIconHtml(mIcon);
      document.getElementById('milestoneTitleInput').value = milestone ? milestone.title : '';
      document.getElementById('milestoneDescInput').value = milestone ? milestone.desc : '';
      document.getElementById('milestoneTipInput').value = milestone ? (milestone.bonusTip || '') : '';
      delBtn.style.display = milestone && state.milestones.length > 1 ? 'inline-block' : 'none';
      renderEmojiPicker('milestoneEmojiPicker', QUICK_EMOJIS, 'milestoneEmojiInput');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      document.getElementById('milestoneTitleInput').focus();
    }

    function closeMilestoneModal() {
      const modal = document.getElementById('milestoneModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function closeRewardModal() {
      const modal = document.getElementById('rewardModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    // Event Listeners
    document.getElementById('weekTabsContainer').addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-week]');
      if (!btn) return;
      state.selectedWeek = parseInt(btn.dataset.week, 10);
      saveState();
      renderAll();
    });

    document.getElementById('btnAddWeek').addEventListener('click', () => {
      state.totalWeeks += 1;
      state.selectedWeek = state.totalWeeks;
      saveState();
      renderAll();
      showToast('Đã thêm tuần mới', `Tuần ${state.totalWeeks} đã sẵn sàng để bạn lên kế hoạch.`);
    });

    document.getElementById('daySelectorStrip').addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-day]');
      if (!btn) return;
      state.selectedDay = parseInt(btn.dataset.day, 10);
      saveState();
      renderAll();
    });

    document.getElementById('viewModeDay').addEventListener('click', () => {
      state.viewMode = 'day';
      document.getElementById('viewModeDay').className = 'view-mode-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs transition cursor-pointer';
      document.getElementById('viewModeWeek').className = 'view-mode-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 hover:text-slate-900 transition cursor-pointer';
      renderDaySelectorStrip();
      renderTasks();
      if (window.lucide) lucide.createIcons();
    });

    document.getElementById('viewModeWeek').addEventListener('click', () => {
      state.viewMode = 'week';
      document.getElementById('viewModeWeek').className = 'view-mode-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs transition cursor-pointer';
      document.getElementById('viewModeDay').className = 'view-mode-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 hover:text-slate-900 transition cursor-pointer';
      renderDaySelectorStrip();
      renderTasks();
      if (window.lucide) lucide.createIcons();
    });

    document.getElementById('chartTabDays').addEventListener('click', () => {
      state.chartMode = 'days';
      document.getElementById('chartTabDays').className = 'chart-tab-btn px-2.5 py-1 text-[11px] font-semibold rounded-md bg-white text-slate-900 shadow-xs cursor-pointer';
      document.getElementById('chartTabWeeks').className = 'chart-tab-btn px-2.5 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer';
      renderChart();
    });

    document.getElementById('chartTabWeeks').addEventListener('click', () => {
      state.chartMode = 'weeks';
      document.getElementById('chartTabWeeks').className = 'chart-tab-btn px-2.5 py-1 text-[11px] font-semibold rounded-md bg-white text-slate-900 shadow-xs cursor-pointer';
      document.getElementById('chartTabDays').className = 'chart-tab-btn px-2.5 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer';
      renderChart();
    });

    document.getElementById('timetableContainer').addEventListener('click', (e) => {
      const quickAdd = e.target.closest('button[data-quick-add-day]');
      if (quickAdd) {
        openTaskModal(null, parseInt(quickAdd.dataset.quickAddDay, 10));
        return;
      }

      const btn = e.target.closest('button[data-action]');
      if (!btn) return;
      const action = btn.dataset.action;
      const id = btn.dataset.id;
      const task = state.tasks.find(t => t.id === id);
      if (!task) return;

      if (action === 'toggle') {
        if (isPastWeekDay(task.week, task.day)) {
          if (task.done) {
            showToast('Đã hoàn thành', 'Công việc của ngày trước đã được ghi nhận hoàn thành.');
            return;
          }
          const credits = getAvailableMakeupCredits();
          const taskDateStr = formatShortDate(getDateForWeekDay(task.week, task.day));
          if (credits < 1) {
            showToast('Chưa có Lượt bù!', `Hãy hoàn thành thêm việc của hôm nay để nhận Lượt bù cho việc bỏ lỡ ngày ${taskDateStr}.`, 'error');
            return;
          }
          openMakeupConfirmModal(task);
          return;
        }
        if (isFutureWeekDay(task.week, task.day)) {
          const taskDateStr = formatShortDate(getDateForWeekDay(task.week, task.day));
          const todayStr = formatShortDate(new Date());
          showToast('Chưa đến ngày!', `Việc này thuộc ngày ${taskDateStr}. Chỉ được tích hoàn thành vào đúng ngày hôm nay (${todayStr}).`, 'error');
          return;
        }
        task.done = !task.done;
        if (task.done) task.madeUp = false;
        const ws = getWeekStats(task.week);
        if (task.done) {
          showToast('Hoàn thành công việc!', `+${task.points} điểm thưởng vào quỹ tích lũy.`);
          checkWeekMilestones(task.week, ws.pct);
        } else {
          const earned = getEarnedPoints();
          if (state.spentPoints > earned) state.spentPoints = earned;
          const key = String(task.week);
          if (Array.isArray(state.unlockedWeekMilestones[key])) {
            state.unlockedWeekMilestones[key] = state.unlockedWeekMilestones[key].filter(mid => {
              const m = state.milestones.find(item => item.id === mid);
              return m && ws.pct >= m.percent;
            });
          }
        }
        saveState();
        renderAll();
      } else if (action === 'focus') {
        openFocusModal(task.title);
      } else if (action === 'edit') {
        openTaskModal(task);
      } else if (action === 'delete') {
        state.tasks = state.tasks.filter(t => t.id !== id);
        const earned = getEarnedPoints();
        if (state.spentPoints > earned) state.spentPoints = earned;
        saveState();
        renderAll();
        showToast('Đã xóa công việc', `"${task.title}" đã được gỡ khỏi lịch trình.`);
      }
    });

    document.getElementById('customRewardList').addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-action]');
      if (!btn) return;
      const action = btn.dataset.action;
      const id = btn.dataset.id;
      const reward = state.customRewards.find(r => r.id === id);
      if (!reward) return;

      if (action === 'redeem') {
        if (getAvailablePoints() < reward.cost) {
          showToast('Chưa đủ điểm', `Bạn cần thêm ${reward.cost - getAvailablePoints()}đ để đổi thưởng này.`, 'error');
          return;
        }
        state.spentPoints += reward.cost;
        reward.redeemedCount += 1;
        saveState();
        renderAll();
        fireConfetti();
        showToast('Đổi thưởng thành công!', `Hãy tận hưởng ${reward.emoji} ${reward.title} nhé!`, 'reward');
      } else if (action === 'edit-reward') {
        openRewardModal(reward);
      } else if (action === 'delete-reward') {
        state.customRewards = state.customRewards.filter(r => r.id !== id);
        saveState();
        renderAll();
      }
    });

    document.querySelectorAll('.filter-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        state.filterStatus = btn.dataset.filter;
        document.querySelectorAll('.filter-btn').forEach(b => {
          b.className = b === btn
            ? 'filter-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs transition cursor-pointer'
            : 'filter-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 hover:text-slate-900 transition cursor-pointer';
        });
        renderTasks();
        if (window.lucide) lucide.createIcons();
      });
    });

    document.querySelectorAll('.cat-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        state.filterCategory = btn.dataset.cat;
        document.querySelectorAll('.cat-btn').forEach(b => {
          b.className = b === btn
            ? 'cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-indigo-50 text-indigo-700 border border-indigo-200 cursor-pointer'
            : 'cat-btn px-2.5 py-1 rounded-lg text-xs font-medium bg-white text-slate-600 border border-slate-200 hover:bg-slate-50 cursor-pointer';
        });
        renderTasks();
        if (window.lucide) lucide.createIcons();
      });
    });

    document.getElementById('taskForm').addEventListener('submit', (e) => {
      e.preventDefault();
      const id = document.getElementById('taskIdInput').value;
      const title = document.getElementById('taskTitleInput').value.trim();
      const week = parseInt(document.getElementById('taskWeekInput').value, 10) || state.selectedWeek;
      const day = parseInt(document.getElementById('taskDayInput').value, 10) || 0;
      const start = document.getElementById('taskStartInput').value;
      const end = document.getElementById('taskEndInput').value;
      const category = document.getElementById('taskCategoryInput').value;
      const points = Math.max(5, parseInt(document.getElementById('taskPointsInput').value, 10) || 20);
      const priority = document.getElementById('taskPriorityInput').value || 'medium';
      const repeatWeekdays = document.getElementById('taskRepeatWeekdays').checked;

      if (!title) return;

      if (id) {
        const existing = state.tasks.find(t => t.id === id);
        if (existing) {
          existing.title = title;
          existing.week = week;
          existing.day = day;
          existing.start = start;
          existing.end = end;
          existing.category = category;
          existing.points = points;
          existing.priority = priority;
        }
        showToast('Đã cập nhật', `Công việc "${title}" đã được lưu.`);
      } else if (repeatWeekdays) {
        for (let d = 0; d <= 4; d++) {
          state.tasks.push({
            id: `t_${Date.now()}_${d}`,
            week,
            day: d,
            title,
            start,
            end,
            category,
            points,
            priority,
            done: false
          });
        }
        showToast('Đã thêm lịch lặp tuần', `"${title}" đã được thêm vào T2 – T6 (Tuần ${week}).`);
      } else {
        state.tasks.push({
          id: `t_${Date.now()}`,
          week,
          day,
          title,
          start,
          end,
          category,
          points,
          priority,
          done: false
        });
        showToast('Đã thêm công việc', `"${title}" vào ${DAY_FULL_NAMES[day]} (Tuần ${week}).`);
      }

      state.selectedWeek = week;
      state.selectedDay = day;
      saveState();
      closeTaskModal();
      renderAll();
    });

    document.getElementById('rewardForm').addEventListener('submit', (e) => {
      e.preventDefault();
      const id = document.getElementById('rewardIdInput').value;
      const title = document.getElementById('rewardTitleInput').value.trim();
      const desc = document.getElementById('rewardDescInput').value.trim();
      const rInpEl = document.getElementById('rewardEmojiInput');
      const emoji = rInpEl.value.trim() || rInpEl.dataset.customIcon || '🎁';
      const cost = Math.max(10, parseInt(document.getElementById('rewardCostInput').value, 10) || 60);

      if (!title) return;

      if (id) {
        const existing = state.customRewards.find(r => r.id === id);
        if (existing) {
          existing.title = title;
          existing.desc = desc || 'Phần thưởng tự chọn';
          existing.emoji = emoji;
          existing.cost = cost;
        }
        showToast('Đã cập nhật phần thưởng', `${emoji} ${title} (${cost}đ) đã được lưu.`);
      } else {
        state.customRewards.push({
          id: `r_${Date.now()}`,
          emoji,
          title,
          desc: desc || 'Phần thưởng tự chọn',
          cost,
          redeemedCount: 0
        });
        showToast('Đã thêm phần thưởng', `${emoji} ${title} (${cost}đ) sẵn sàng để đổi.`);
      }

      saveState();
      closeRewardModal();
      renderAll();
    });

    document.getElementById('milestoneList').addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-action="edit-milestone"]');
      if (!btn) return;
      const m = state.milestones.find(item => item.id === btn.dataset.id);
      if (m) openMilestoneModal(m);
    });

    document.getElementById('btnOpenMilestoneModal').addEventListener('click', () => openMilestoneModal());
    document.getElementById('btnCloseMilestoneModal').addEventListener('click', closeMilestoneModal);
    document.getElementById('btnCancelMilestoneModal').addEventListener('click', closeMilestoneModal);
    document.getElementById('milestoneModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeMilestoneModal();
    });

    document.getElementById('milestoneForm').addEventListener('submit', (e) => {
      e.preventDefault();
      const id = document.getElementById('milestoneIdInput').value;
      const percent = Math.min(100, Math.max(5, parseInt(document.getElementById('milestonePercentInput').value, 10) || 25));
      const mInpEl = document.getElementById('milestoneEmojiInput');
      const emoji = mInpEl.value.trim() || mInpEl.dataset.customIcon || '🎯';
      const title = document.getElementById('milestoneTitleInput').value.trim();
      const desc = document.getElementById('milestoneDescInput').value.trim();
      const bonusTip = document.getElementById('milestoneTipInput').value.trim();
      if (!title) return;

      if (id) {
        const existing = state.milestones.find(m => m.id === id);
        if (existing) {
          existing.percent = percent;
          existing.emoji = emoji;
          existing.title = title;
          existing.desc = desc || `Đạt mốc ${percent}% tuần`;
          existing.bonusTip = bonusTip || 'Tuyệt vời! Tiếp tục phát huy nhé.';
        }
        showToast('Đã cập nhật mốc thưởng', `${emoji} Mốc ${percent}%: ${title}`);
      } else {
        state.milestones.push({
          id: `m_${Date.now()}`,
          percent,
          emoji,
          title,
          desc: desc || `Đạt mốc ${percent}% tuần`,
          bonusTip: bonusTip || 'Tuyệt vời! Tiếp tục phát huy nhé.'
        });
        showToast('Đã thêm mốc thưởng', `${emoji} Mốc ${percent}%: ${title}`);
      }
      saveState();
      closeMilestoneModal();
      renderAll();
    });

    document.getElementById('btnDeleteMilestone').addEventListener('click', () => {
      const id = document.getElementById('milestoneIdInput').value;
      if (!id || state.milestones.length <= 1) return;
      state.milestones = state.milestones.filter(m => m.id !== id);
      saveState();
      closeMilestoneModal();
      renderAll();
      showToast('Đã xóa mốc thưởng', 'Danh sách mốc thưởng đã được cập nhật.');
    });

    document.getElementById('btnOpenTaskModal').addEventListener('click', () => openTaskModal());
    document.getElementById('btnCloseTaskModal').addEventListener('click', closeTaskModal);
    document.getElementById('btnCancelTaskModal').addEventListener('click', closeTaskModal);

    document.getElementById('btnOpenRewardModal').addEventListener('click', () => openRewardModal());
    document.getElementById('btnCloseRewardModal').addEventListener('click', closeRewardModal);
    document.getElementById('btnCancelRewardModal').addEventListener('click', closeRewardModal);

    function closeConfirmResetModal() {
      const m = document.getElementById('confirmResetModal');
      m.classList.add('hidden');
      m.classList.remove('flex');
    }

    document.getElementById('btnResetDay').addEventListener('click', () => {
      document.getElementById('confirmResetWeekNum').textContent = state.selectedWeek;
      const m = document.getElementById('confirmResetModal');
      m.classList.remove('hidden');
      m.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    });

    document.getElementById('btnCancelResetModal').addEventListener('click', closeConfirmResetModal);
    document.getElementById('confirmResetModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeConfirmResetModal();
    });

    document.getElementById('btnConfirmResetModal').addEventListener('click', () => {
      state.tasks.forEach(t => {
        if (t.week === state.selectedWeek) t.done = false;
      });
      state.unlockedWeekMilestones[String(state.selectedWeek)] = [];
      const earned = getEarnedPoints();
      if (state.spentPoints > earned) state.spentPoints = earned;
      saveState();
      closeConfirmResetModal();
      renderAll();
      showToast('Đã đặt lại tuần', `Tiến độ Tuần ${state.selectedWeek} đã về 0%.`);
    });

    document.getElementById('taskModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeTaskModal();
    });
    document.getElementById('rewardModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeRewardModal();
    });

    function openThemeModal() {
      const modal = document.getElementById('themeModal');
      renderEmojiPicker('appIconPicker', APP_ICONS, 'appIconInput');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    }
    document.getElementById('btnAppIcon').addEventListener('click', openThemeModal);
    document.getElementById('appIconInput').addEventListener('input', (e) => {
      const val = e.target.value.trim() || '📅';
      state.theme.appIcon = val;
      saveState();
      applyTheme();
    });
    function closeThemeModal() {
      const modal = document.getElementById('themeModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    document.getElementById('btnOpenThemeModal').addEventListener('click', openThemeModal);
    document.getElementById('btnCloseThemeModal').addEventListener('click', closeThemeModal);
    document.getElementById('btnDoneThemeModal').addEventListener('click', closeThemeModal);
    document.getElementById('themeModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeThemeModal();
    });

    document.getElementById('bgPresetGrid').addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-preset]');
      if (!btn) return;
      state.theme.preset = btn.dataset.preset;
      state.theme.customImage = '';
      saveState();
      applyTheme();
    });

    document.getElementById('bgOverlayRange').addEventListener('input', (e) => {
      state.theme.overlay = parseInt(e.target.value, 10) || 0;
      saveState();
      applyTheme();
    });

    let pendingBgDataUrl = '';
    let pendingBgImg = null;

    function applyAndPersistBg(dataUrl, toastMsg = 'Hình nền tùy chỉnh của bạn đã được áp dụng.') {
      state.theme.customImage = dataUrl;
      try {
        saveState();
        showToast('Đã đổi hình nền!', toastMsg);
      } catch (err) {
        showToast('Ảnh vượt bộ nhớ lưu', 'Ảnh đã được áp dụng ngay nhưng quá nặng để lưu lại sau khi tải lại trang.', 'error');
      }
      applyTheme();
    }

    function closeOptimizeImgModal() {
      const m = document.getElementById('confirmOptimizeImgModal');
      m.classList.add('hidden');
      m.classList.remove('flex');
      pendingBgDataUrl = '';
      pendingBgImg = null;
    }

    document.getElementById('customBgFileInput').addEventListener('change', (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      const sizeKB = Math.round(file.size / 1024);
      const reader = new FileReader();
      reader.onload = () => {
        const img = new Image();
        img.onload = () => {
          const isLarge = file.size > 800 * 1024 || img.width > 1920 || img.height > 1920;
          if (!isLarge) {
            applyAndPersistBg(reader.result);
            return;
          }
          pendingBgDataUrl = reader.result;
          pendingBgImg = img;
          const sizeText = sizeKB >= 1024 ? `${(sizeKB / 1024).toFixed(1)} MB` : `${sizeKB} KB`;
          document.getElementById('optimizeImgMessage').textContent =
            `Ảnh của bạn có dung lượng ${sizeText} (${img.width}×${img.height}px). Thu gọn về tối đa 1920px sẽ giúp lưu ổn định và mượt hơn. Bạn muốn xử lý thế nào?`;
          const m = document.getElementById('confirmOptimizeImgModal');
          m.classList.remove('hidden');
          m.classList.add('flex');
          if (window.lucide) lucide.createIcons();
        };
        img.onerror = () => applyAndPersistBg(reader.result);
        img.src = reader.result;
      };
      reader.readAsDataURL(file);
      e.target.value = '';
    });

    document.getElementById('btnKeepOriginalImg').addEventListener('click', () => {
      if (pendingBgDataUrl) {
        applyAndPersistBg(pendingBgDataUrl, 'Đã áp dụng ảnh gốc của bạn.');
      }
      closeOptimizeImgModal();
    });

    document.getElementById('btnOptimizeAndSaveImg').addEventListener('click', () => {
      if (pendingBgImg) {
        const maxDim = 1920;
        let w = pendingBgImg.width, h = pendingBgImg.height;
        if (w > maxDim || h > maxDim) {
          const ratio = Math.min(maxDim / w, maxDim / h);
          w = Math.round(w * ratio);
          h = Math.round(h * ratio);
        }
        const canvas = document.createElement('canvas');
        canvas.width = w;
        canvas.height = h;
        canvas.getContext('2d').drawImage(pendingBgImg, 0, 0, w, h);
        const compressed = canvas.toDataURL('image/jpeg', 0.82);
        applyAndPersistBg(compressed, `Đã tối ưu ảnh (${w}×${h}px) và lưu thành công.`);
      }
      closeOptimizeImgModal();
    });

    document.getElementById('confirmOptimizeImgModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeOptimizeImgModal();
    });

    document.getElementById('btnResetTheme').addEventListener('click', () => {
      state.theme = { preset: 'aurora', customImage: '', overlay: 20, appIcon: '📅' };
      saveState();
      applyTheme();
      showToast('Đã khôi phục', 'Giao diện đã quay về màu nền mặc định.');
    });

    document.getElementById('rewardEmojiInput').addEventListener('input', (e) => {
      e.target.dataset.customIcon = '';
      document.getElementById('rewardIconPreview').innerHTML = renderIconHtml(e.target.value.trim() || '🎁');
    });

    document.getElementById('milestoneEmojiInput').addEventListener('input', (e) => {
      e.target.dataset.customIcon = '';
      document.getElementById('milestoneIconPreview').innerHTML = renderIconHtml(e.target.value.trim() || '🎯');
    });

    document.getElementById('rewardIconFileInput').addEventListener('change', (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      resizeIconFile(file, (dataUrl) => {
        const inp = document.getElementById('rewardEmojiInput');
        inp.value = '';
        inp.dataset.customIcon = dataUrl;
        document.getElementById('rewardIconPreview').innerHTML = renderIconHtml(dataUrl);
      });
      e.target.value = '';
    });

    document.getElementById('milestoneIconFileInput').addEventListener('change', (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      resizeIconFile(file, (dataUrl) => {
        const inp = document.getElementById('milestoneEmojiInput');
        inp.value = '';
        inp.dataset.customIcon = dataUrl;
        document.getElementById('milestoneIconPreview').innerHTML = renderIconHtml(dataUrl);
      });
      e.target.value = '';
    });

    document.getElementById('appIconFileInput').addEventListener('change', (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      resizeIconFile(file, (dataUrl) => {
        state.theme.appIcon = dataUrl;
        saveState();
        applyTheme();
        showToast('Đã đổi biểu tượng!', 'Icon đầu trang đã được cập nhật từ ảnh của bạn.');
      });
      e.target.value = '';
    });

    // Search & Scope Filter
    const searchInputEl = document.getElementById('taskSearchInput');
    const clearSearchBtn = document.getElementById('btnClearSearch');
    searchInputEl.addEventListener('input', (e) => {
      state.searchQuery = e.target.value;
      clearSearchBtn.classList.toggle('hidden', !state.searchQuery);
      renderTasks();
      if (window.lucide) lucide.createIcons();
    });
    clearSearchBtn.addEventListener('click', () => {
      state.searchQuery = '';
      searchInputEl.value = '';
      clearSearchBtn.classList.add('hidden');
      renderTasks();
      if (window.lucide) lucide.createIcons();
    });
    document.getElementById('searchAllWeekToggle').addEventListener('change', (e) => {
      state.searchAllWeek = e.target.checked;
      renderTasks();
      if (window.lucide) lucide.createIcons();
    });

    // Chart 3rd tab
    document.getElementById('chartTabCategories').addEventListener('click', () => {
      state.chartMode = 'categories';
      document.querySelectorAll('.chart-tab-btn').forEach(b => {
        b.className = b.id === 'chartTabCategories'
          ? 'chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md bg-white text-slate-900 shadow-xs cursor-pointer'
          : 'chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer';
      });
      renderChart();
    });
    // Ensure clicking 7 ngay / Cac tuan resets 3rd tab styling too
    document.getElementById('chartTabDays').addEventListener('click', () => {
      document.getElementById('chartTabCategories').className = 'chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer';
    });
    document.getElementById('chartTabWeeks').addEventListener('click', () => {
      document.getElementById('chartTabCategories').className = 'chart-tab-btn px-2 py-1 text-[11px] font-semibold rounded-md text-slate-600 hover:text-slate-900 cursor-pointer';
    });

    // Pomodoro Focus Timer + Synthesized Ambient Sound (Web Audio API)
    let focusTotalSeconds = 25 * 60;
    let focusRemaining = 25 * 60;
    let focusInterval = null;
    let ambientCtx = null;
    let ambientNodes = [];
    let ambientGain = null;
    let ambientFilter = null;
    let ambientPlaying = false;

    function updateMiniBar() {
      const bar = document.getElementById('miniFloatingBar');
      if (!bar) return;
      const timerActive = Boolean(focusInterval) || focusRemaining < focusTotalSeconds;
      const shouldShow = timerActive || ambientPlaying;
      bar.classList.toggle('hidden', !shouldShow);
      bar.classList.toggle('flex', shouldShow);
      const m = String(Math.floor(focusRemaining / 60)).padStart(2, '0');
      const sec = String(focusRemaining % 60).padStart(2, '0');
      document.getElementById('miniTimerText').textContent = `${m}:${sec}`;
      document.getElementById('miniFocusToggleBtn').textContent = focusInterval ? '⏸' : '▶';
      document.getElementById('miniSoundStatus').textContent = ambientPlaying ? 'Đang bật' : 'Tắt';
    }

    function playMeditationBell() {
      const bellToggle = document.getElementById('focusBellToggle');
      if (bellToggle && !bellToggle.checked) return;
      try {
        const AudioCtx = window.AudioContext || window.webkitAudioContext;
        if (!ambientCtx) ambientCtx = new AudioCtx();
        if (ambientCtx.state === 'suspended') ambientCtx.resume();
        const now = ambientCtx.currentTime;
        const osc = ambientCtx.createOscillator();
        const gain = ambientCtx.createGain();
        osc.type = 'sine';
        osc.frequency.setValueAtTime(528, now);
        gain.gain.setValueAtTime(0.001, now);
        gain.gain.exponentialRampToValueAtTime(0.28, now + 0.04);
        gain.gain.exponentialRampToValueAtTime(0.0001, now + 2.2);
        osc.connect(gain);
        gain.connect(ambientCtx.destination);
        osc.start(now);
        osc.stop(now + 2.25);
      } catch (e) {}
    }

    function updateFocusDisplay() {
      const m = String(Math.floor(focusRemaining / 60)).padStart(2, '0');
      const sec = String(focusRemaining % 60).padStart(2, '0');
      document.getElementById('focusTimerDisplay').textContent = `${m}:${sec}`;
      updateMiniBar();
    }

    function stopAmbientNoise() {
      ambientNodes.forEach(n => {
        try { n.stop(); } catch (e) {}
      });
      ambientNodes = [];
      ambientPlaying = false;
      const txt = document.getElementById('ambientBtnText');
      if (txt) txt.textContent = 'Bật âm';
      const dot = document.getElementById('soundActiveDot');
      if (dot) dot.classList.add('hidden');
      updateMiniBar();
    }

    function applyAmbientParams() {
      const vol = (parseInt(document.getElementById('ambientVolRange').value, 10) || 45) / 100;
      const tone = parseInt(document.getElementById('ambientToneRange').value, 10) || 60;
      document.getElementById('ambientVolLabel').textContent = `${Math.round(vol * 100)}%`;
      document.getElementById('ambientToneLabel').textContent = `${tone}%`;
      if (ambientGain && ambientCtx) {
        ambientGain.gain.setTargetAtTime(vol * 0.4, ambientCtx.currentTime, 0.05);
      }
      if (ambientFilter && ambientCtx) {
        const freq = 250 + (tone / 100) * 3200;
        ambientFilter.frequency.setTargetAtTime(freq, ambientCtx.currentTime, 0.05);
      }
    }

    function startAmbientNoise() {
      stopAmbientNoise();
      try {
        const AudioCtx = window.AudioContext || window.webkitAudioContext;
        if (!ambientCtx) ambientCtx = new AudioCtx();
        if (ambientCtx.state === 'suspended') ambientCtx.resume();

        const type = document.getElementById('ambientTypeSelect').value;
        ambientGain = ambientCtx.createGain();
        ambientFilter = ambientCtx.createBiquadFilter();
        ambientFilter.type = 'lowpass';
        ambientFilter.connect(ambientGain);
        ambientGain.connect(ambientCtx.destination);
        applyAmbientParams();

        if (type === 'binaural') {
          const oscL = ambientCtx.createOscillator();
          const oscR = ambientCtx.createOscillator();
          oscL.type = 'sine';
          oscR.type = 'sine';
          oscL.frequency.value = 200;
          oscR.frequency.value = 210; // 10Hz Alpha wave
          oscL.connect(ambientFilter);
          oscR.connect(ambientFilter);
          oscL.start();
          oscR.start();
          ambientNodes = [oscL, oscR];
        } else {
          const bufferSize = ambientCtx.sampleRate * 3;
          const buffer = ambientCtx.createBuffer(1, bufferSize, ambientCtx.sampleRate);
          const data = buffer.getChannelData(0);
          let lastOut = 0;
          let b0 = 0, b1 = 0, b2 = 0;
          for (let i = 0; i < bufferSize; i++) {
            const white = Math.random() * 2 - 1;
            if (type === 'brown') {
              data[i] = (lastOut + 0.02 * white) / 1.02;
              lastOut = data[i];
              data[i] *= 0.8;
            } else if (type === 'pink') {
              b0 = 0.99765 * b0 + white * 0.0990460;
              b1 = 0.96300 * b1 + white * 0.2965164;
              b2 = 0.57000 * b2 + white * 1.0526913;
              data[i] = (b0 + b1 + b2 + white * 0.1848) * 0.12;
            } else {
              data[i] = white * 0.18;
            }
          }
          const src = ambientCtx.createBufferSource();
          src.buffer = buffer;
          src.loop = true;
          src.connect(ambientFilter);
          src.start();
          ambientNodes = [src];
        }

        ambientPlaying = true;
        document.getElementById('ambientBtnText').textContent = 'Tắt âm';
        const dot = document.getElementById('soundActiveDot');
        if (dot) dot.classList.remove('hidden');
        updateMiniBar();
      } catch (e) {
        showToast('Không phát được âm thanh', 'Trình duyệt không hỗ trợ Web Audio.', 'error');
      }
    }

    function toggleAmbientNoise() {
      if (ambientPlaying) stopAmbientNoise();
      else startAmbientNoise();
    }

    function completeFocusSession() {
      clearInterval(focusInterval);
      focusInterval = null;
      document.getElementById('btnFocusToggle').textContent = 'Bắt đầu';
      playMeditationBell();
      state.focusSessionsDone = (state.focusSessionsDone || 0) + 1;
      saveState();
      renderAll();
      fireConfetti();
      showToast('Hoàn thành phiên tập trung!', '+10 điểm thưởng tập trung đã được cộng.', 'reward');
      focusRemaining = focusTotalSeconds;
      updateFocusDisplay();
    }

    function openFocusModal(taskTitle = 'Phiên tập trung tự do') {
      document.getElementById('focusTaskLabel').textContent = taskTitle;
      const modal = document.getElementById('focusModal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      updateFocusDisplay();
      if (window.lucide) lucide.createIcons();
    }

    function closeFocusModal() {
      const modal = document.getElementById('focusModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    document.getElementById('btnOpenFocusModal').addEventListener('click', () => openFocusModal());
    document.getElementById('btnCloseFocusModal').addEventListener('click', closeFocusModal);
    document.getElementById('focusModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeFocusModal();
    });

    document.querySelectorAll('.focus-preset-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        clearInterval(focusInterval);
        focusInterval = null;
        document.getElementById('btnFocusToggle').textContent = 'Bắt đầu';
        const mins = parseInt(btn.dataset.focusMin, 10) || 25;
        focusTotalSeconds = mins * 60;
        focusRemaining = focusTotalSeconds;
        document.querySelectorAll('.focus-preset-btn').forEach(b => {
          b.className = b === btn
            ? 'focus-preset-btn px-3 py-1 text-xs font-semibold rounded-lg bg-white text-slate-900 shadow-xs cursor-pointer'
            : 'focus-preset-btn px-3 py-1 text-xs font-semibold rounded-lg text-slate-600 cursor-pointer';
        });
        updateFocusDisplay();
      });
    });

    document.getElementById('btnFocusToggle').addEventListener('click', () => {
      const btn = document.getElementById('btnFocusToggle');
      if (focusInterval) {
        clearInterval(focusInterval);
        focusInterval = null;
        btn.textContent = 'Tiếp tục';
      } else {
        btn.textContent = 'Tạm dừng';
        focusInterval = setInterval(() => {
          focusRemaining -= 1;
          updateFocusDisplay();
          if (focusRemaining <= 0) {
            completeFocusSession();
          }
        }, 1000);
      }
    });

    document.getElementById('btnFocusReset').addEventListener('click', () => {
      clearInterval(focusInterval);
      focusInterval = null;
      document.getElementById('btnFocusToggle').textContent = 'Bắt đầu';
      focusRemaining = focusTotalSeconds;
      updateFocusDisplay();
    });

    document.getElementById('btnToggleAmbient').addEventListener('click', toggleAmbientNoise);
    document.getElementById('ambientTypeSelect').addEventListener('change', () => {
      if (ambientPlaying) startAmbientNoise();
    });
    document.getElementById('ambientVolRange').addEventListener('input', applyAmbientParams);
    document.getElementById('ambientToneRange').addEventListener('input', applyAmbientParams);

    function openSoundModal() {
      renderSavedPlaylists();
      const modal = document.getElementById('soundModal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    }
    function closeSoundModal() {
      const modal = document.getElementById('soundModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    document.getElementById('btnOpenSoundModal').addEventListener('click', openSoundModal);
    document.getElementById('btnCloseSoundModal').addEventListener('click', closeSoundModal);
    document.getElementById('soundModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeSoundModal();
    });
    document.getElementById('btnJumpToSound').addEventListener('click', () => {
      closeFocusModal();
      openSoundModal();
    });

    document.getElementById('soundTabMixer').addEventListener('click', () => {
      document.getElementById('soundPanelMixer').classList.remove('hidden');
      document.getElementById('soundPanelMusic').classList.add('hidden');
      document.getElementById('soundTabMixer').className = 'py-1.5 text-xs font-bold rounded-lg bg-white text-slate-900 shadow-xs cursor-pointer';
      document.getElementById('soundTabMusic').className = 'py-1.5 text-xs font-bold rounded-lg text-slate-600 hover:text-slate-900 cursor-pointer';
    });

    document.getElementById('soundTabMusic').addEventListener('click', () => {
      document.getElementById('soundPanelMusic').classList.remove('hidden');
      document.getElementById('soundPanelMixer').classList.add('hidden');
      document.getElementById('soundTabMusic').className = 'py-1.5 text-xs font-bold rounded-lg bg-white text-slate-900 shadow-xs cursor-pointer';
      document.getElementById('soundTabMixer').className = 'py-1.5 text-xs font-bold rounded-lg text-slate-600 hover:text-slate-900 cursor-pointer';
    });

    function renderSavedPlaylists() {
      const bar = document.getElementById('savedPlaylistsBar');
      if (!bar) return;
      bar.innerHTML = state.savedPlaylists.map(pl => `
        <div class="inline-flex items-center rounded-lg bg-slate-100 border border-slate-200 overflow-hidden">
          <button type="button" data-play-url="${escapeHtml(pl.url)}" class="px-2.5 py-1 text-[11px] font-semibold text-slate-700 hover:bg-violet-100 hover:text-violet-800 transition cursor-pointer">${escapeHtml(pl.name)}</button>
          <button type="button" data-del-pl="${pl.id}" title="Xóa" class="px-1.5 py-1 text-[10px] text-slate-400 hover:text-rose-600 cursor-pointer">×</button>
        </div>
      `).join('');
    }

    document.getElementById('savedPlaylistsBar').addEventListener('click', (e) => {
      const playBtn = e.target.closest('button[data-play-url]');
      if (playBtn) {
        const url = playBtn.dataset.playUrl;
        document.getElementById('musicLinkInput').value = url;
        loadMusicEmbed(url);
        return;
      }
      const delBtn = e.target.closest('button[data-del-pl]');
      if (delBtn) {
        state.savedPlaylists = state.savedPlaylists.filter(p => p.id !== delBtn.dataset.delPl);
        saveState();
        renderSavedPlaylists();
      }
    });

    function loadMusicEmbed(rawUrl) {
      const url = (rawUrl || '').trim();
      const box = document.getElementById('musicEmbedContainer');
      if (!url) return;

      const spMatch = url.match(/open\.spotify\.com\/(?:intl-[a-z-]+\/)?(track|album|playlist|episode|artist|show)\/([a-zA-Z0-9]+)/);
      if (spMatch) {
        const embedUrl = `https://open.spotify.com/embed/${spMatch[1]}/${spMatch[2]}?utm_source=generator&theme=0`;
        box.innerHTML = `
          <div class="w-full">
            <iframe src="${embedUrl}" width="100%" height="152" frameborder="0" allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture" loading="lazy"></iframe>
            <div class="bg-slate-50 px-2.5 py-1.5 text-[11px] text-slate-500 flex items-center justify-between border-t border-slate-200">
              <span>Nếu Spotify chỉ phát 30s, hãy đăng nhập Spotify trên trình duyệt hoặc mở tab ngoài.</span>
              <a href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer" class="font-bold text-emerald-700 hover:underline shrink-0 ml-2">Mở tab ngoài</a>
            </div>
          </div>`;
        return;
      }

      const ytVidMatch = url.match(/(?:v=|youtu\.be\/|embed\/|shorts\/)([a-zA-Z0-9_-]{11})/);
      const ytListMatch = url.match(/[?&]list=([a-zA-Z0-9_-]+)/);
      if (ytVidMatch || ytListMatch) {
        const embedUrl = ytVidMatch
          ? `https://www.youtube-nocookie.com/embed/${ytVidMatch[1]}?rel=0`
          : `https://www.youtube-nocookie.com/embed/videoseries?list=${ytListMatch[1]}`;
        box.innerHTML = `
          <div class="w-full">
            <iframe src="${embedUrl}" width="100%" height="180" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
            <div class="bg-slate-50 px-2.5 py-1.5 text-[11px] text-slate-500 flex items-center justify-between border-t border-slate-200">
              <span>Một số bài nhạc bản quyền chặn nhúng, bấm mở tab ngoài nếu không phát được.</span>
              <a href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer" class="font-bold text-rose-700 hover:underline shrink-0 ml-2">Mở YT Music</a>
            </div>
          </div>`;
        return;
      }

      box.innerHTML = `<p class="text-xs text-rose-600 p-3">Link chưa đúng định dạng Spotify hoặc YouTube / YT Music. Hãy copy nguyên URL từ thanh địa chỉ hoặc nút Chia sẻ.</p>`;
    }

    document.getElementById('btnLoadMusicLink').addEventListener('click', () => {
      loadMusicEmbed(document.getElementById('musicLinkInput').value);
    });

    document.getElementById('btnSaveMusicLink').addEventListener('click', () => {
      const url = document.getElementById('musicLinkInput').value.trim();
      const name = document.getElementById('musicNameInput').value.trim() || 'Danh sách của tôi';
      if (!url) {
        showToast('Thiếu link nhạc', 'Hãy dán link Spotify hoặc YouTube trước khi lưu.', 'error');
        return;
      }
      state.savedPlaylists.push({ id: `pl_${Date.now()}`, name, url });
      document.getElementById('musicNameInput').value = '';
      saveState();
      renderSavedPlaylists();
      loadMusicEmbed(url);
      showToast('Đã lưu danh sách phát!', `"${name}" đã được thêm vào phím tắt.`);
    });
    document.getElementById('btnFocusCompleteNow').addEventListener('click', completeFocusSession);

    // Calendar Export (.ics) & Backup/Restore JSON
    function openToolsModal() {
      document.getElementById('exportWeekNumLabel').textContent = state.selectedWeek;
      const modal = document.getElementById('toolsModal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    }
    function closeToolsModal() {
      const modal = document.getElementById('toolsModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }
    document.getElementById('btnOpenToolsModal').addEventListener('click', openToolsModal);
    document.getElementById('btnCloseToolsModal').addEventListener('click', closeToolsModal);
    document.getElementById('toolsModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeToolsModal();
    });

    document.getElementById('btnExportIcs').addEventListener('click', () => {
      const weekTasks = state.tasks.filter(t => t.week === state.selectedWeek);
      if (weekTasks.length === 0) {
        showToast('Tuần trống', 'Chưa có công việc nào trong tuần này để xuất.', 'error');
        return;
      }
      const now = new Date();
      const jsDay = now.getDay();
      const mondayOffset = jsDay === 0 ? -6 : 1 - jsDay;
      const baseMonday = new Date(now.getFullYear(), now.getMonth(), now.getDate() + mondayOffset + (state.selectedWeek - 1) * 7);

      const fmtIcs = (dt) => {
        const y = dt.getFullYear();
        const m = String(dt.getMonth() + 1).padStart(2, '0');
        const d = String(dt.getDate()).padStart(2, '0');
        const hh = String(dt.getHours()).padStart(2, '0');
        const mm = String(dt.getMinutes()).padStart(2, '0');
        return `${y}${m}${d}T${hh}${mm}00`;
      };

      const lines = ['BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//ThoiGianBieu//VN'];
      weekTasks.forEach(t => {
        const [sh, sm] = t.start.split(':').map(Number);
        const [eh, em] = t.end.split(':').map(Number);
        const startDt = new Date(baseMonday.getFullYear(), baseMonday.getMonth(), baseMonday.getDate() + t.day, sh, sm);
        const endDt = new Date(baseMonday.getFullYear(), baseMonday.getMonth(), baseMonday.getDate() + t.day, eh, em);
        lines.push('BEGIN:VEVENT');
        lines.push(`UID:${t.id}@thoigianbieu`);
        lines.push(`DTSTART:${fmtIcs(startDt)}`);
        lines.push(`DTEND:${fmtIcs(endDt)}`);
        lines.push(`SUMMARY:${t.title} (${t.category})`);
        lines.push('END:VEVENT');
      });
      lines.push('END:VCALENDAR');

      const blob = new Blob([lines.join('\r\n')], { type: 'text/calendar;charset=utf-8' });
      const a = document.createElement('a');
      a.href = URL.createObjectURL(blob);
      a.download = `lich-tuan-${state.selectedWeek}.ics`;
      a.click();
      URL.revokeObjectURL(a.href);
      showToast('Đã xuất file .ics', `Lịch Tuần ${state.selectedWeek} đã sẵn sàng nhập vào Google Calendar.`);
    });

    document.getElementById('btnExportJson').addEventListener('click', () => {
      const payload = {
        totalWeeks: state.totalWeeks,
        tasks: state.tasks,
        customRewards: state.customRewards,
        milestones: state.milestones,
        spentPoints: state.spentPoints,
        focusSessionsDone: state.focusSessionsDone,
        unlockedWeekMilestones: state.unlockedWeekMilestones,
        theme: state.theme
      };
      const blob = new Blob([JSON.stringify(payload, null, 2)], { type: 'application/json' });
      const a = document.createElement('a');
      a.href = URL.createObjectURL(blob);
      a.download = 'thoigianbieu-saoluu.json';
      a.click();
      URL.revokeObjectURL(a.href);
      showToast('Đã sao lưu!', 'File JSON dữ liệu đã được tải xuống.');
    });

    document.getElementById('importJsonInput').addEventListener('change', (e) => {
      const file = e.target.files && e.target.files[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        try {
          const data = JSON.parse(reader.result);
          if (Array.isArray(data.tasks)) state.tasks = data.tasks;
          if (Array.isArray(data.customRewards)) state.customRewards = data.customRewards;
          if (Array.isArray(data.milestones) && data.milestones.length > 0) state.milestones = data.milestones;
          if (typeof data.totalWeeks === 'number') state.totalWeeks = data.totalWeeks;
          if (typeof data.spentPoints === 'number') state.spentPoints = data.spentPoints;
          if (typeof data.focusSessionsDone === 'number') state.focusSessionsDone = data.focusSessionsDone;
          if (data.theme) state.theme = data.theme;
          saveState();
          renderAll();
          closeToolsModal();
          showToast('Khôi phục thành công!', 'Toàn bộ lịch trình và phần thưởng đã được nạp.');
        } catch (err) {
          showToast('File không hợp lệ', 'Vui lòng chọn đúng file sao lưu JSON.', 'error');
        }
      };
      reader.readAsText(file);
      e.target.value = '';
    });

    // Mini Floating Bar listeners
    document.getElementById('miniOpenFocusBtn').addEventListener('click', () => openFocusModal(document.getElementById('focusTaskLabel').textContent));
    document.getElementById('miniOpenSoundBtn').addEventListener('click', openSoundModal);
    document.getElementById('miniFocusToggleBtn').addEventListener('click', () => {
      document.getElementById('btnFocusToggle').click();
      updateMiniBar();
    });
    document.getElementById('miniSoundToggleBtn').addEventListener('click', toggleAmbientNoise);

    // Duplicate Week
    document.getElementById('btnDuplicateWeek').addEventListener('click', () => {
      const srcTasks = state.tasks.filter(t => t.week === state.selectedWeek);
      if (srcTasks.length === 0) {
        showToast('Tuần trống', 'Không có công việc nào để nhân bản.', 'error');
        return;
      }
      const nextWeek = state.selectedWeek + 1;
      if (nextWeek > state.totalWeeks) state.totalWeeks = nextWeek;
      srcTasks.forEach((t, i) => {
        state.tasks.push({
          ...t,
          id: `dup_${Date.now()}_${i}`,
          week: nextWeek,
          done: false
        });
      });
      state.selectedWeek = nextWeek;
      saveState();
      renderAll();
      showToast('Đã nhân bản tuần!', `Lịch trình đã được sao chép sang Tuần ${nextWeek}.`);
    });

    // Templates Modal
    const SCHEDULE_TEMPLATES = {
      deepwork: [
        { day: 0, start: '08:30', end: '10:30', title: 'Deep Work: Đầu việc quan trọng nhất', category: 'Công việc', priority: 'high', points: 35 },
        { day: 1, start: '08:30', end: '10:30', title: 'Deep Work: Phát triển dự án chính', category: 'Công việc', priority: 'high', points: 35 },
        { day: 2, start: '08:30', end: '10:30', title: 'Deep Work: Xử lý bài toán khó', category: 'Công việc', priority: 'high', points: 35 },
        { day: 3, start: '08:30', end: '10:30', title: 'Deep Work: Hoàn thiện sản phẩm', category: 'Công việc', priority: 'high', points: 35 },
        { day: 4, start: '15:00', end: '16:30', title: 'Tổng kết tuần & dọn dẹp hộp thư', category: 'Công việc', priority: 'medium', points: 25 }
      ],
      study: [
        { day: 0, start: '09:00', end: '11:00', title: 'Ôn tập lý thuyết trọng tâm', category: 'Học tập', priority: 'high', points: 30 },
        { day: 1, start: '19:30', end: '21:00', title: 'Làm đề thực hành & chấm điểm', category: 'Học tập', priority: 'high', points: 30 },
        { day: 3, start: '19:30', end: '20:30', title: 'Ôn flashcard & ghi chú lỗi sai', category: 'Học tập', priority: 'medium', points: 25 },
        { day: 5, start: '09:00', end: '11:00', title: 'Thi thử mô phỏng 100% thời gian', category: 'Học tập', priority: 'high', points: 40 }
      ],
      wellness: [
        { day: 0, start: '06:45', end: '07:30', title: 'Chạy bộ / Giãn cơ buổi sáng', category: 'Sức khỏe', priority: 'high', points: 25 },
        { day: 2, start: '06:45', end: '07:30', title: 'Tập thể dục & hít thở sâu', category: 'Sức khỏe', priority: 'high', points: 25 },
        { day: 4, start: '06:45', end: '07:30', title: 'Đi bộ ngoài trời 45 phút', category: 'Sức khỏe', priority: 'medium', points: 25 },
        { day: 6, start: '21:00', end: '21:45', title: 'Đọc sách & thư giãn không màn hình', category: 'Cá nhân', priority: 'low', points: 20 }
      ]
    };

    function openTemplatesModal() {
      document.getElementById('templateWeekLabel').textContent = state.selectedWeek;
      const modal = document.getElementById('templatesModal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    }
    function closeTemplatesModal() {
      const modal = document.getElementById('templatesModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }
    document.getElementById('btnOpenTemplatesModal').addEventListener('click', openTemplatesModal);
    document.getElementById('btnCloseTemplatesModal').addEventListener('click', closeTemplatesModal);
    document.getElementById('templatesModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeTemplatesModal();
    });

    document.querySelectorAll('.template-pick-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        const items = SCHEDULE_TEMPLATES[btn.dataset.template] || [];
        items.forEach((item, idx) => {
          state.tasks.push({
            id: `tpl_${Date.now()}_${idx}`,
            week: state.selectedWeek,
            ...item,
            done: false
          });
        });
        saveState();
        closeTemplatesModal();
        renderAll();
        showToast('Đã áp dụng mẫu lịch!', `${items.length} đầu việc đã được thêm vào Tuần ${state.selectedWeek}.`);
      });
    });

    // Drag & Drop task reordering in Day View
    let draggedTaskId = null;
    const taskListEl = document.getElementById('taskList');
    taskListEl.addEventListener('dragstart', (e) => {
      const card = e.target.closest('.task-draggable');
      if (!card) return;
      draggedTaskId = card.dataset.dragId;
      card.style.opacity = '0.5';
    });
    taskListEl.addEventListener('dragend', (e) => {
      const card = e.target.closest('.task-draggable');
      if (card) card.style.opacity = '1';
      draggedTaskId = null;
    });
    taskListEl.addEventListener('dragover', (e) => {
      if (draggedTaskId) e.preventDefault();
    });
    taskListEl.addEventListener('drop', (e) => {
      e.preventDefault();
      const targetCard = e.target.closest('.task-draggable');
      if (!targetCard || !draggedTaskId || targetCard.dataset.dragId === draggedTaskId) return;
      const dayTasks = filterTaskList(state.tasks.filter(t => t.week === state.selectedWeek && t.day === state.selectedDay));
      const fromIdx = dayTasks.findIndex(t => t.id === draggedTaskId);
      const toIdx = dayTasks.findIndex(t => t.id === targetCard.dataset.dragId);
      if (fromIdx === -1 || toIdx === -1) return;
      const [moved] = dayTasks.splice(fromIdx, 1);
      dayTasks.splice(toIdx, 0, moved);
      dayTasks.forEach((t, idx) => { t.order = idx; });
      saveState();
      renderTasks();
      if (window.lucide) lucide.createIcons();
    });

    // Customizable Keyboard Shortcuts
    const DEFAULT_SHORTCUTS = {
      newTask: 'n',
      search: '/',
      focusTimer: 'f',
      soundModal: 'm',
      toggleView: 'v',
      themeModal: 'g',
      pauseTimer: ' '
    };

    const SHORTCUT_ACTIONS = [
      { key: 'newTask', label: 'Thêm công việc mới' },
      { key: 'search', label: 'Tìm kiếm công việc' },
      { key: 'focusTimer', label: 'Mở Đồng hồ tập trung' },
      { key: 'soundModal', label: 'Mở Nhạc & Âm thanh' },
      { key: 'toggleView', label: 'Đổi xem Theo ngày / Cả tuần' },
      { key: 'themeModal', label: 'Mở Tùy chỉnh giao diện' },
      { key: 'pauseTimer', label: 'Bắt đầu / Tạm dừng đồng hồ' }
    ];

    let listeningShortcutAction = null;

    function formatKeyLabel(k) {
      if (k === ' ') return 'Space';
      if (!k) return 'Chưa gán';
      return k.length === 1 ? k.toUpperCase() : k;
    }

    function renderShortcutsList() {
      const listEl = document.getElementById('shortcutsList');
      const toggleEl = document.getElementById('shortcutsEnabledToggle');
      if (toggleEl) toggleEl.checked = state.shortcutsEnabled !== false;
      if (!listEl) return;

      listEl.innerHTML = SHORTCUT_ACTIONS.map(act => {
        const assigned = state.shortcuts[act.key] ?? '';
        const isListening = listeningShortcutAction === act.key;
        return `
          <div class="flex items-center justify-between gap-2 p-2.5 rounded-xl border border-slate-200 bg-white">
            <span class="text-xs font-semibold text-slate-800">${act.label}</span>
            <div class="flex items-center gap-2 shrink-0">
              <kbd class="min-w-[44px] text-center px-2 py-1 text-xs font-bold rounded-lg border ${
                isListening ? 'bg-indigo-600 text-white border-indigo-600 animate-pulse' : 'bg-slate-100 text-slate-800 border-slate-300'
              }">${isListening ? 'Nhấn phím...' : escapeHtml(formatKeyLabel(assigned))}</kbd>
              <button type="button" data-rebind="${act.key}" class="px-2.5 py-1 text-[11px] font-semibold rounded-lg bg-indigo-50 text-indigo-700 hover:bg-indigo-100 cursor-pointer">
                ${isListening ? 'Hủy' : 'Đổi phím'}
              </button>
            </div>
          </div>
        `;
      }).join('');
    }

    function openShortcutsModal() {
      listeningShortcutAction = null;
      renderShortcutsList();
      const m = document.getElementById('shortcutsModal');
      m.classList.remove('hidden');
      m.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    }

    function closeShortcutsModal() {
      listeningShortcutAction = null;
      const m = document.getElementById('shortcutsModal');
      m.classList.add('hidden');
      m.classList.remove('flex');
    }

    document.getElementById('btnOpenShortcutsModal').addEventListener('click', openShortcutsModal);
    document.getElementById('btnCloseShortcutsModal').addEventListener('click', closeShortcutsModal);
    document.getElementById('btnDoneShortcutsModal').addEventListener('click', closeShortcutsModal);
    document.getElementById('shortcutsModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeShortcutsModal();
    });

    document.getElementById('shortcutsEnabledToggle').addEventListener('change', (e) => {
      state.shortcutsEnabled = e.target.checked;
      saveState();
      showToast(state.shortcutsEnabled ? 'Đã bật phím tắt' : 'Đã tắt phím tắt', 'Cài đặt phím tắt đã được lưu.');
    });

    document.getElementById('shortcutsList').addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-rebind]');
      if (!btn) return;
      const actionKey = btn.dataset.rebind;
      listeningShortcutAction = listeningShortcutAction === actionKey ? null : actionKey;
      renderShortcutsList();
    });

    document.getElementById('btnResetShortcuts').addEventListener('click', () => {
      state.shortcuts = { ...DEFAULT_SHORTCUTS };
      state.shortcutsEnabled = true;
      listeningShortcutAction = null;
      saveState();
      renderShortcutsList();
      showToast('Đã khôi phục phím tắt', 'Toàn bộ phím tắt đã quay về mặc định.');
    });

    function closeAllModals() {
      ['taskModal', 'rewardModal', 'milestoneModal', 'themeModal', 'focusModal', 'soundModal', 'toolsModal', 'templatesModal', 'confirmResetModal', 'confirmOptimizeImgModal', 'shortcutsModal', 'accountModal', 'confirmMakeupModal', 'wrappedModal'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
          el.classList.add('hidden');
          el.classList.remove('flex');
        }
      });
      listeningShortcutAction = null;
    }

    document.addEventListener('keydown', (e) => {
      // If capturing a new key binding
      if (listeningShortcutAction) {
        e.preventDefault();
        if (e.key === 'Escape') {
          listeningShortcutAction = null;
          renderShortcutsList();
          return;
        }
        const captured = e.key === ' ' ? ' ' : e.key.toLowerCase();
        // Clear duplicate if another action uses this key
        Object.keys(state.shortcuts).forEach(k => {
          if (k !== listeningShortcutAction && state.shortcuts[k] === captured) {
            state.shortcuts[k] = '';
          }
        });
        state.shortcuts[listeningShortcutAction] = captured;
        listeningShortcutAction = null;
        saveState();
        renderShortcutsList();
        showToast('Đã cập nhật phím tắt!', `Phím [${formatKeyLabel(captured)}] đã được gán.`);
        return;
      }

      if (e.key === 'Escape') {
        closeAllModals();
        return;
      }

      if (!state.shortcutsEnabled) return;
      const tag = (e.target && e.target.tagName) ? e.target.tagName.toLowerCase() : '';
      if (tag === 'input' || tag === 'textarea' || tag === 'select' || e.ctrlKey || e.metaKey || e.altKey) return;

      const pressed = e.key === ' ' ? ' ' : e.key.toLowerCase();
      const sc = state.shortcuts || DEFAULT_SHORTCUTS;

      if (pressed === sc.newTask) {
        e.preventDefault();
        openTaskModal();
      } else if (pressed === sc.search) {
        e.preventDefault();
        const inp = document.getElementById('taskSearchInput');
        if (inp) { inp.focus(); inp.select(); }
      } else if (pressed === sc.focusTimer) {
        e.preventDefault();
        openFocusModal();
      } else if (pressed === sc.soundModal) {
        e.preventDefault();
        openSoundModal();
      } else if (pressed === sc.toggleView) {
        e.preventDefault();
        document.getElementById(state.viewMode === 'day' ? 'viewModeWeek' : 'viewModeDay').click();
      } else if (pressed === sc.themeModal) {
        e.preventDefault();
        openThemeModal();
      } else if (pressed === sc.pauseTimer) {
        e.preventDefault();
        document.getElementById('btnFocusToggle').click();
        updateMiniBar();
      }
    });

    // Email Account Profiles UI
    function renderSavedAccountsList() {
      const container = document.getElementById('savedAccountsList');
      if (!container) return;
      if (savedAccounts.length === 0) {
        container.innerHTML = '<p class="text-xs text-slate-400 italic">Chưa có tài khoản email nào được lưu.</p>';
        return;
      }
      container.innerHTML = savedAccounts.map(email => {
        const isCurrent = email === activeEmail;
        return `
          <div class="flex items-center justify-between gap-2 p-2 rounded-xl border ${isCurrent ? 'bg-indigo-50 border-indigo-200' : 'bg-slate-50 border-slate-200'}">
            <button type="button" data-switch-email="${escapeHtml(email)}" class="flex-1 text-left text-xs font-semibold truncate cursor-pointer ${isCurrent ? 'text-indigo-700' : 'text-slate-700 hover:text-indigo-600'}">
              📧 ${escapeHtml(email)} ${isCurrent ? '(Đang dùng)' : ''}
            </button>
            <button type="button" data-remove-email="${escapeHtml(email)}" title="Xóa khỏi danh sách" class="px-1.5 py-0.5 text-xs text-slate-400 hover:text-rose-600 cursor-pointer">×</button>
          </div>
        `;
      }).join('');
    }

    function openAccountModal() {
      updateAccountUI();
      renderSavedAccountsList();
      document.getElementById('accountEmailInput').value = '';
      document.getElementById('accountCarryOverCheck').checked = false;
      const m = document.getElementById('accountModal');
      m.classList.remove('hidden');
      m.classList.add('flex');
      if (window.lucide) lucide.createIcons();
    }

    function closeAccountModal() {
      const m = document.getElementById('accountModal');
      m.classList.add('hidden');
      m.classList.remove('flex');
    }

    function switchAccount(email, carryOverIfNew = false) {
      const clean = email.trim().toLowerCase();
      if (!clean) return;
      const currentSnapshot = serializeCurrentState();
      saveState();

      if (!savedAccounts.includes(clean)) {
        savedAccounts.push(clean);
      }
      activeEmail = clean;
      const existed = loadProfileData(clean);
      if (!existed && carryOverIfNew) {
        applyParsedState(currentSnapshot);
      }
      saveState();
      renderAll();
      renderSavedAccountsList();
      closeAccountModal();
      showToast('Đã chuyển tài khoản!', `Đang sử dụng hồ sơ: ${clean}`);
    }

    document.getElementById('btnOpenAccountModal').addEventListener('click', openAccountModal);
    document.getElementById('btnCloseAccountModal').addEventListener('click', closeAccountModal);
    document.getElementById('accountModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeAccountModal();
    });

    document.getElementById('accountLoginForm').addEventListener('submit', (e) => {
      e.preventDefault();
      const email = document.getElementById('accountEmailInput').value.trim().toLowerCase();
      if (!email) return;
      const carry = document.getElementById('accountCarryOverCheck').checked;
      switchAccount(email, carry);
    });

    document.getElementById('btnLogoutAccount').addEventListener('click', () => {
      saveState();
      activeEmail = '';
      loadProfileData('');
      saveState();
      renderAll();
      renderSavedAccountsList();
      closeAccountModal();
      showToast('Đã đăng xuất', 'Đã chuyển về chế độ Khách.');
    });

    document.getElementById('savedAccountsList').addEventListener('click', (e) => {
      const sw = e.target.closest('button[data-switch-email]');
      if (sw) {
        switchAccount(sw.dataset.switchEmail, false);
        return;
      }
      const rm = e.target.closest('button[data-remove-email]');
      if (rm) {
        const target = rm.dataset.removeEmail;
        savedAccounts = savedAccounts.filter(em => em !== target);
        try { localStorage.removeItem(getProfileStorageKey(target)); } catch (err) {}
        delete memoryProfiles[getProfileStorageKey(target)];
        if (activeEmail === target) {
          activeEmail = '';
          loadProfileData('');
        }
        saveState();
        renderAll();
        renderSavedAccountsList();
      }
    });

    let lastKnownTodayISO = toISODate(new Date());

    function syncRealTimeClockAndRollover() {
      const lbl = document.getElementById('currentDateLabel');
      if (lbl) lbl.textContent = formatDateVN();

      const nowISO = toISODate(new Date());
      if (nowISO !== lastKnownTodayISO) {
        lastKnownTodayISO = nowISO;
        // If new day falls in a week we track, re-render so today's lock/unlock updates automatically
        renderAll();
        showToast('Đã sang ngày mới!', `Lịch trình đã tự động cập nhật sang ngày ${formatShortDate(new Date())}.`);
        checkNewMonthWrappedPopup();
      }
    }

    // Make-up Confirmation Modal
    let pendingMakeupTaskId = null;
    function openMakeupConfirmModal(task) {
      pendingMakeupTaskId = task.id;
      const dtStr = formatShortDate(getDateForWeekDay(task.week, task.day));
      document.getElementById('makeupModalMessage').textContent =
        `Bạn đang có ${getAvailableMakeupCredits()} Lượt bù từ việc hoàn thành hôm nay. Dùng 1 Lượt bù để hoàn thành bù cho "${task.title}" (ngày ${dtStr})?`;
      const m = document.getElementById('confirmMakeupModal');
      m.classList.remove('hidden');
      m.classList.add('flex');
    }
    function closeMakeupConfirmModal() {
      pendingMakeupTaskId = null;
      const m = document.getElementById('confirmMakeupModal');
      m.classList.add('hidden');
      m.classList.remove('flex');
    }
    document.getElementById('btnCancelMakeupModal').addEventListener('click', closeMakeupConfirmModal);
    document.getElementById('confirmMakeupModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeMakeupConfirmModal();
    });
    document.getElementById('btnConfirmMakeupModal').addEventListener('click', () => {
      if (!pendingMakeupTaskId) return;
      const t = state.tasks.find(item => item.id === pendingMakeupTaskId);
      if (t && !t.done && getAvailableMakeupCredits() >= 1) {
        t.done = true;
        t.madeUp = true;
        const ws = getWeekStats(t.week);
        checkWeekMilestones(t.week, ws.pct);
        saveState();
        renderAll();
        fireConfetti();
        showToast('Đã hoàn thành bù!', `Đã dùng 1 Lượt bù cho "${t.title}" (+${t.points}đ).`, 'reward');
      }
      closeMakeupConfirmModal();
    });

    // Wrapped Story Slideshow, History Archive, Demo & New-Month Auto-Popup
    let wrappedMode = 'month'; // 'month' | 'half'
    let wrappedSlideIdx = 0;
    let wrappedAutoPlay = true;
    let wrappedTimer = null;
    let isWrappedDemo = false;
    let currentWrappedSummaryText = '';

    function getPreviousMonthKey(now = new Date()) {
      const prev = new Date(now.getFullYear(), now.getMonth() - 1, 1);
      return `${prev.getFullYear()}-${String(prev.getMonth() + 1).padStart(2, '0')}`;
    }

    function populateWrappedPeriods() {
      const sel = document.getElementById('wrappedPeriodSelect');
      const now = new Date();
      const curYM = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}`;
      if (wrappedMode === 'month') {
        const monthsSet = new Set();
        state.tasks.forEach(t => {
          const dt = getDateForWeekDay(t.week, t.day);
          const ym = `${dt.getFullYear()}-${String(dt.getMonth() + 1).padStart(2, '0')}`;
          if (ym < curYM) monthsSet.add(ym);
        });
        const sorted = [...monthsSet].sort().reverse();
        if (sorted.length === 0) {
          sel.innerHTML = `<option value="NONE" class="text-slate-900">Chưa có tháng đã qua (Hãy xem Demo)</option>`;
        } else {
          sel.innerHTML = sorted.map(ym => {
            const [y, m] = ym.split('-');
            return `<option value="${ym}" class="text-slate-900">Tháng ${m}/${y}</option>`;
          }).join('');
        }
      } else {
        const curHalfKey = `${now.getFullYear()}-${now.getMonth() < 6 ? 'H1' : 'H2'}`;
        const halvesSet = new Set();
        state.tasks.forEach(t => {
          const dt = getDateForWeekDay(t.week, t.day);
          const hk = `${dt.getFullYear()}-${dt.getMonth() < 6 ? 'H1' : 'H2'}`;
          if (hk < curHalfKey) halvesSet.add(hk);
        });
        const sorted = [...halvesSet].sort().reverse();
        if (sorted.length === 0) {
          sel.innerHTML = `<option value="NONE" class="text-slate-900">Chưa hết kỳ 6 tháng (Hãy xem Demo)</option>`;
        } else {
          sel.innerHTML = sorted.map(yh => {
            const [y, h] = yh.split('-');
            const label = h === 'H1' ? `6 tháng đầu ${y} (T1–T6)` : `6 tháng cuối ${y} (T7–T12)`;
            return `<option value="${yh}" class="text-slate-900">${label}</option>`;
          }).join('');
        }
      }
    }

    function computeWrappedStats() {
      const val = document.getElementById('wrappedPeriodSelect').value;
      if (isWrappedDemo || val === 'NONE') {
        const doneTasks = state.tasks.filter(t => t.done);
        const total = Math.max(state.tasks.length, 16);
        const doneCount = Math.max(doneTasks.length, 12);
        const rate = Math.min(100, Math.round((doneCount / total) * 100));
        const pts = Math.max(doneTasks.reduce((s, t) => s + t.points, 0), 340);
        const madeUpCount = Math.max(doneTasks.filter(t => t.madeUp).length, 2);
        const redeemedTotal = Math.max(state.customRewards.reduce((s, r) => s + (r.redeemedCount || 0), 0), 3);
        const focusCount = Math.max(state.focusSessionsDone || 0, 5);
        return {
          periodLabel: wrappedMode === 'month' ? 'Tháng Demo (Trình chiếu mẫu)' : '6 Tháng Demo (Trình chiếu mẫu)',
          total, doneCount, rate, pts, madeUpCount, redeemedTotal, focusCount,
          topCatText: 'Công việc (6 việc)',
          titleBadge: 'Chiến Binh Kỷ Luật 🏆',
          highlight: `Đạt tỷ lệ hoàn thành ấn tượng ${rate}% với ${focusCount} phiên tập trung sâu!`
        };
      }

      const periodTasks = state.tasks.filter(t => {
        const dt = getDateForWeekDay(t.week, t.day);
        if (wrappedMode === 'month') {
          return `${dt.getFullYear()}-${String(dt.getMonth() + 1).padStart(2, '0')}` === val;
        }
        return `${dt.getFullYear()}-${dt.getMonth() < 6 ? 'H1' : 'H2'}` === val;
      });
      const total = periodTasks.length;
      const doneTasks = periodTasks.filter(t => t.done);
      const doneCount = doneTasks.length;
      const rate = total === 0 ? 0 : Math.round((doneCount / total) * 100);
      const pts = doneTasks.reduce((sum, t) => sum + t.points, 0);
      const madeUpCount = doneTasks.filter(t => t.madeUp).length;
      const redeemedTotal = state.customRewards.reduce((sum, r) => sum + (r.redeemedCount || 0), 0);
      const focusCount = state.focusSessionsDone || 0;

      const catCounts = {};
      doneTasks.forEach(t => { catCounts[t.category] = (catCounts[t.category] || 0) + 1; });
      const topCatEntry = Object.entries(catCounts).sort((a, b) => b[1] - a[1])[0];
      const topCatText = topCatEntry ? `${topCatEntry[0]} (${topCatEntry[1]} việc)` : 'Chưa có';

      let titleBadge = 'Người Khởi Hành 🌱';
      let highlight = 'Mỗi bước nhỏ đều tạo nên sự thay đổi lớn!';
      if (rate >= 85 && doneCount >= 5) {
        titleBadge = 'Chiến Binh Kỷ Luật 🏆';
        highlight = `Đạt tỷ lệ hoàn thành ấn tượng ${rate}% trong kỳ!`;
      } else if (focusCount >= 3) {
        titleBadge = 'Bậc Thầy Tập Trung 🎯';
        highlight = 'Duy trì nhịp độ tập trung sâu cực kỳ ổn định.';
      } else if (madeUpCount >= 1) {
        titleBadge = 'Người Không Bỏ Cuộc 🔄';
        highlight = `Đã chủ động hoàn thành bù ${madeUpCount} công việc bỏ lỡ!`;
      } else if (doneCount >= 1) {
        titleBadge = 'Nhịp Độ Bền Bỉ ⚡';
        highlight = `Đã hoàn thành ${doneCount} công việc và tích lũy ${pts}đ.`;
      }

      const sel = document.getElementById('wrappedPeriodSelect');
      const periodLabel = sel.options[sel.selectedIndex] ? sel.options[sel.selectedIndex].text : val;
      return { periodLabel, total, doneCount, rate, pts, madeUpCount, redeemedTotal, focusCount, topCatText, titleBadge, highlight };
    }

    function renderWrappedSlide() {
      const data = computeWrappedStats();
      currentWrappedSummaryText = `✨ Wrapped (${data.periodLabel})\n🏅 Danh hiệu: ${data.titleBadge}\n✅ Hoàn thành: ${data.doneCount}/${data.total} (${data.rate}%)\n⭐ Điểm thưởng: ${data.pts}đ\n📌 Nhóm nổi bật: ${data.topCatText}`;

      document.getElementById('wrappedDemoBadge').classList.toggle('hidden', !isWrappedDemo);
      const bars = document.querySelectorAll('#wrappedStoryBars > div > div');
      bars.forEach((b, i) => {
        b.style.width = i <= wrappedSlideIdx ? '100%' : '0%';
      });

      const stage = document.getElementById('wrappedSlideStage');
      const slides = [
        `<div class="animate-pop">
          <p class="text-xs font-bold uppercase tracking-widest text-amber-300 mb-2">${escapeHtml(data.periodLabel)}</p>
          <div class="text-5xl mb-3">🚀</div>
          <h4 class="text-2xl font-extrabold mb-2">Nhìn lại chặng đường vừa qua!</h4>
          <p class="text-xs sm:text-sm text-indigo-100 leading-relaxed">Cùng khám phá những con số ấn tượng, thói quen nổi bật và thành quả bạn đã chinh phục.</p>
        </div>`,
        `<div class="animate-pop">
          <p class="text-xs font-bold uppercase tracking-widest text-emerald-300 mb-2">Năng suất bứt phá</p>
          <p class="text-5xl font-extrabold text-white mb-1">${data.doneCount}<span class="text-2xl text-indigo-200">/${data.total}</span></p>
          <p class="text-sm font-bold text-emerald-300 mb-4">Đạt ${data.rate}% kế hoạch đề ra</p>
          <div class="w-full max-w-xs mx-auto h-3 bg-white/15 rounded-full overflow-hidden">
            <div class="h-full bg-gradient-to-r from-emerald-400 to-teal-300 rounded-full" style="width:${data.rate}%"></div>
          </div>
        </div>`,
        `<div class="animate-pop">
          <p class="text-xs font-bold uppercase tracking-widest text-sky-300 mb-3">Dấu ấn nổi bật</p>
          <div class="grid grid-cols-2 gap-3 text-left">
            <div class="p-3 rounded-xl bg-white/10 border border-white/10">
              <p class="text-[11px] text-indigo-200">Nhóm việc tâm huyết</p>
              <p class="text-sm font-extrabold text-sky-300 mt-1">${escapeHtml(data.topCatText)}</p>
            </div>
            <div class="p-3 rounded-xl bg-white/10 border border-white/10">
              <p class="text-[11px] text-indigo-200">Điểm &amp; Tập trung</p>
              <p class="text-sm font-extrabold text-amber-300 mt-1">${data.pts}đ • ${data.focusCount} phiên</p>
            </div>
          </div>
          <p class="text-xs text-indigo-100 mt-3">Đã hoàn thành bù <strong>${data.madeUpCount} việc</strong> và tự thưởng <strong>${data.redeemedTotal} phần quà</strong>.</p>
        </div>`,
        `<div class="animate-pop">
          <p class="text-xs font-bold uppercase tracking-widest text-amber-300 mb-2">Danh hiệu của bạn</p>
          <div class="p-4 rounded-2xl bg-gradient-to-r from-amber-400/25 to-rose-400/25 border border-amber-300/40 mb-2">
            <p class="text-2xl font-extrabold text-white">${escapeHtml(data.titleBadge)}</p>
          </div>
          <p class="text-xs sm:text-sm text-indigo-100">${escapeHtml(data.highlight)}</p>
        </div>`
      ];

      stage.innerHTML = slides[wrappedSlideIdx] || slides[0];
      if (wrappedSlideIdx === 3) fireConfetti();
    }

    function startWrappedAutoPlay() {
      clearInterval(wrappedTimer);
      if (!wrappedAutoPlay) return;
      wrappedTimer = setInterval(() => {
        if (wrappedSlideIdx < 3) {
          wrappedSlideIdx += 1;
          renderWrappedSlide();
        } else {
          clearInterval(wrappedTimer);
          wrappedAutoPlay = false;
          document.getElementById('btnWrappedAutoToggle').textContent = '▶ Chiếu lại';
        }
      }, 3800);
    }

    function openWrappedModal(demo = false) {
      isWrappedDemo = demo;
      wrappedSlideIdx = 0;
      wrappedAutoPlay = true;
      document.getElementById('btnWrappedAutoToggle').textContent = '⏸ Tự chiếu';
      populateWrappedPeriods();
      renderWrappedSlide();
      const m = document.getElementById('wrappedModal');
      m.classList.remove('hidden');
      m.classList.add('flex');
      if (window.lucide) lucide.createIcons();
      startWrappedAutoPlay();
    }

    function closeWrappedModal() {
      clearInterval(wrappedTimer);
      const m = document.getElementById('wrappedModal');
      m.classList.add('hidden');
      m.classList.remove('flex');
    }

    function checkNewMonthWrappedPopup() {
      const now = new Date();
      const prevYM = getPreviousMonthKey(now);
      const hasPrevMonthTasks = state.tasks.some(t => {
        const dt = getDateForWeekDay(t.week, t.day);
        return `${dt.getFullYear()}-${String(dt.getMonth() + 1).padStart(2, '0')}` === prevYM;
      });
      if (hasPrevMonthTasks && !state.seenWrappedPeriods.includes(prevYM)) {
        state.seenWrappedPeriods.push(prevYM);
        saveState();
        openWrappedModal(false);
        showToast('Chào tháng mới!', 'Wrapped tổng kết tháng vừa qua đã sẵn sàng!');
      }
    }

    document.getElementById('btnOpenWrappedModal').addEventListener('click', () => openWrappedModal(false));
    document.getElementById('btnPlayWrappedDemo').addEventListener('click', () => openWrappedModal(true));
    document.getElementById('btnCloseWrappedModal').addEventListener('click', closeWrappedModal);
    document.getElementById('wrappedModal').addEventListener('click', (e) => {
      if (e.target === e.currentTarget) closeWrappedModal();
    });

    document.getElementById('btnWrappedPrev').addEventListener('click', () => {
      wrappedSlideIdx = Math.max(0, wrappedSlideIdx - 1);
      renderWrappedSlide();
    });
    document.getElementById('btnWrappedNext').addEventListener('click', () => {
      wrappedSlideIdx = (wrappedSlideIdx + 1) % 4;
      renderWrappedSlide();
    });
    document.getElementById('btnWrappedAutoToggle').addEventListener('click', () => {
      wrappedAutoPlay = !wrappedAutoPlay;
      if (wrappedAutoPlay && wrappedSlideIdx === 3) wrappedSlideIdx = 0;
      document.getElementById('btnWrappedAutoToggle').textContent = wrappedAutoPlay ? '⏸ Tự chiếu' : '▶ Tự chiếu';
      renderWrappedSlide();
      if (wrappedAutoPlay) startWrappedAutoPlay();
      else clearInterval(wrappedTimer);
    });

    document.getElementById('wrappedTabMonth').addEventListener('click', () => {
      wrappedMode = 'month';
      isWrappedDemo = false;
      wrappedSlideIdx = 0;
      document.getElementById('wrappedTabMonth').className = 'py-1 text-xs font-bold rounded-lg bg-white text-indigo-950 shadow-xs cursor-pointer';
      document.getElementById('wrappedTabHalfYear').className = 'py-1 text-xs font-bold rounded-lg text-indigo-100 hover:text-white cursor-pointer';
      populateWrappedPeriods();
      renderWrappedSlide();
    });
    document.getElementById('wrappedTabHalfYear').addEventListener('click', () => {
      wrappedMode = 'half';
      isWrappedDemo = false;
      wrappedSlideIdx = 0;
      document.getElementById('wrappedTabHalfYear').className = 'py-1 text-xs font-bold rounded-lg bg-white text-indigo-950 shadow-xs cursor-pointer';
      document.getElementById('wrappedTabMonth').className = 'py-1 text-xs font-bold rounded-lg text-indigo-100 hover:text-white cursor-pointer';
      populateWrappedPeriods();
      renderWrappedSlide();
    });
    document.getElementById('wrappedPeriodSelect').addEventListener('change', () => {
      isWrappedDemo = false;
      wrappedSlideIdx = 0;
      renderWrappedSlide();
    });

    document.getElementById('btnCopyWrapped').addEventListener('click', () => {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(currentWrappedSummaryText).then(() => showToast('Đã sao chép!', 'Bạn có thể dán để chia sẻ thành tích Wrapped.')).catch(() => {});
      } else {
        const ta = document.createElement('textarea');
        ta.value = currentWrappedSummaryText;
        document.body.appendChild(ta);
        ta.select();
        document.execCommand('copy');
        ta.remove();
        showToast('Đã sao chép!', 'Bạn có thể dán để chia sẻ thành tích Wrapped.');
      }
    });

    window.addEventListener('DOMContentLoaded', () => {
      loadState();
      renderAll();
      syncRealTimeClockAndRollover();
      checkNewMonthWrappedPopup();
      setInterval(syncRealTimeClockAndRollover, 1000);
      setInterval(() => renderTasks(), 30000);
      document.addEventListener('visibilitychange', () => {
        if (!document.hidden) syncRealTimeClockAndRollover();
      });
    });
  </script>
</body>
</html>
