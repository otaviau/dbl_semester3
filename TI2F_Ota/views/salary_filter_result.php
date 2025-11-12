<?php
include 'views/header.php';
?>

<h2>Hasil Pencarian Gaji</h2>
<p style="margin-bottom: 1.5rem;">
    Menampilkan karyawan dengan gaji antara 
    **Rp <?php echo number_format($min_display, 0, ',', '.'); ?>** dan **Rp <?php echo number_format($max_display, 0, ',', '.'); ?>**
</p>

<table class="data-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Nama Lengkap</th>
            <th>Departemen</th>
            <th>Posisi</th>
            <th>Gaji</th>
        </tr>
    </thead>
    <tbody>
        <?php if ($filtered_employees->rowCount() > 0): ?>
            <?php while ($row = $filtered_employees->fetch(PDO::FETCH_ASSOC)): ?>
                <tr>
                    <td><?php echo htmlspecialchars($row['id']); ?></td>
                    <td><strong><?php echo htmlspecialchars($row['full_name']); ?></strong></td>
                    <td><?php echo htmlspecialchars($row['department']); ?></td>
                    <td><?php echo htmlspecialchars($row['position']); ?></td>
                    <td><strong>Rp <?php echo number_format($row['salary'], 0, ',', '.'); ?></strong></td>
                </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr>
                <td colspan="5" style="text-align: center;">Tidak ada karyawan dalam rentang gaji ini.</td>
            </tr>
        <?php endif; ?>
    </tbody>
</table>

<?php include 'views/footer.php'; ?>