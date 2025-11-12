<?php
include 'views/header.php';
?>

<h2>Statistik Masa Kerja Karyawan</h2>
<p style="margin-bottom: 2rem; color: #666;">
    Data ini diambil menggunakan fungsi <code>COUNT()</code>, <code>CASE WHEN</code>, dan <code>GROUP BY</code>.
</p>

<?php if ($stats->rowCount() > 0): ?>
    <table class="data-table" style="max-width: 600px; margin: 0 auto;">
        <thead>
            <tr>
                <th>Kelompok Masa Kerja</th>
                <th>Jumlah Karyawan</th>
            </tr>
        </thead>
        <tbody>
            <?php while ($row = $stats->fetch(PDO::FETCH_ASSOC)): ?>
                <tr>
                    <td><strong><?php echo htmlspecialchars($row['tenure_group']); ?></strong></td>
                    <td style="text-align: center;">
                        <span style="padding: 0.25rem 0.75rem; background: #667eea; color: white; border-radius: 20px; font-size: 1.1rem; font-weight: bold;">
                            <?php echo $row['total_employees']; ?>
                        </span>
                    </td>
                </tr>
            <?php endwhile; ?>
        </tbody>
    </table>
<?php else: ?>
    <p>Tidak ada data untuk ditampilkan.</p>
<?php endif; ?>

<?php include 'views/footer.php'; ?>