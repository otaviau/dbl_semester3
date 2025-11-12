<?php
include 'views/header.php';
?>

<h2>Statistik Gaji per Departemen</h2>
<p style="margin-bottom: 2rem; color: #666;">
    Data ini diambil menggunakan fungsi agregat <code>AVG()</code>, <code>MAX()</code>, <code>MIN()</code>, dan <code>GROUP BY</code>.
</p>

<?php if ($stats->rowCount() > 0): ?>
    <table class="data-table">
        <thead>
            <tr>
                <th>Departemen</th>
                <th>Gaji Rata-rata</th>
                <th>Gaji Tertinggi</th>
                <th>Gaji Terendah</th>
            </tr>
        </thead>
        <tbody>
            <?php while ($row = $stats->fetch(PDO::FETCH_ASSOC)): ?>
                <tr>
                    <td><strong><?php echo htmlspecialchars($row['department']); ?></strong></td>
                    <td><strong>Rp <?php echo number_format($row['avg_salary'], 0, ',', '.'); ?></strong></td>
                    <td>Rp <?php echo number_format($row['max_salary'], 0, ',', '.'); ?></td>
                    <td>Rp <?php echo number_format($row['min_salary'], 0, ',', '.'); ?></td>
                </tr>
            <?php endwhile; ?>
        </tbody>
    </table>
<?php else: ?>
    <p>Tidak ada data untuk ditampilkan.</p>
<?php endif; ?>

<?php include 'views/footer.php'; ?>