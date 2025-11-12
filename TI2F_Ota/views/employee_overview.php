<?php
include 'views/header.php';
?>

<h2>Ringkasan Karyawan</h2>
<p style="margin-bottom: 2rem; color: #666;">
    Data ini diambil menggunakan fungsi <code>COUNT()</code>, <code>SUM()</code>, dan <code>AVG()</code>.
</p>

<div class="dashboard-cards" style="grid-template-columns: 1fr; max-width: 800px; margin: 0 auto;">
    
    <div class="card">
        <h3>Total Karyawan</h3>
        <div class="number"><?php echo $overview['total_employees']; ?></div>
    </div>
    
    <div class="card" style="border-left-color: #27ae60;">
        <h3 style="color: #27ae60;">Total Gaji per Bulan</h3>
        <div class="number" style="color: #27ae60;">
            Rp <?php echo number_format($overview['total_monthly_salary'], 0, ',', '.'); ?>
        </div>
    </div>
    
    <div class="card" style="border-left-color: #e67e22;">
        <h3 style="color: #e67e22;">Rata-rata Masa Kerja</h3>
        <div class="number" style="color: #e67e22;">
            <?php echo number_format($overview['avg_tenure_years'], 1, ',', '.'); ?> tahun
        </div>
    </div>

</div>

<?php include 'views/footer.php'; ?>