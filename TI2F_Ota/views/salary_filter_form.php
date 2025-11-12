<?php
/**
 * FILE: views/salary_filter_form.php
 * FUNGSI: Form untuk input rentang gaji
 */

include 'views/header.php';
?>

<h2>Cari Karyawan Berdasarkan Rentang Gaji</h2>

<form method="POST" action="index.php?action=salary_filter_results">
    
    <div class="form-group">
        <label for="min_salary" class="form-label">Gaji Minimum (Rp) *</label>
        <input type="number" id="min_salary" name="min_salary" class="form-input" required min="0" step="1000000" placeholder="Contoh: 10000000">
        <small style="color: #666;">Isikan angka tanpa titik (Gaji Terendah)</small>
    </div>

    <div class="form-group">
        <label for="max_salary" class="form-label">Gaji Maksimum (Rp) *</label>
        <input type="number" id="max_salary" name="max_salary" class="form-input" required min="0" step="1000000" placeholder="Contoh: 20000000">
        <small style="color: #666;">Isikan angka tanpa titik (Gaji Tertinggi)</small>
    </div>

    <div class="form-group" style="margin-top: 2rem;">
        <button type="submit" class="btn btn-primary">Cari Karyawan</button>
    </div>
</form>

<?php include 'views/footer.php'; ?>