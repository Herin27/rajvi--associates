<?php
include 'db.php';
session_start();
$ip = $_SERVER['REMOTE_ADDR'];

$query = "SELECT p.* FROM products p 
          JOIN wishlist w ON p.id = w.product_id 
          WHERE w.ip_address = '$ip' 
          ORDER BY w.created_at DESC";
$result = mysqli_query($conn, $query);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Wishlist |Global Trade</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700;900&display=swap" rel="stylesheet">
    <style> body { font-family: 'Inter', sans-serif; } </style>
</head>
<body class="bg-[#F9F9F9]">
    <?php include 'header.php'; ?>

    <main class="max-w-7xl mx-auto px-6 py-16">
        <div class="mb-12 text-center">
            <h1 class="text-4xl font-black italic uppercase tracking-tighter text-gray-900">My Wishlist</h1>
        </div>

        <?php if(mysqli_num_rows($result) > 0): ?>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
            <?php while($row = mysqli_fetch_assoc($result)): ?>
            <div class="product-card group bg-white rounded-3xl overflow-hidden border border-gray-100 shadow-sm transition-all duration-500">
                <div class="relative h-72 overflow-hidden bg-gray-50">
                    <button onclick="toggleWishlist(<?php echo $row['id']; ?>, this)"
                        class="absolute top-4 right-4 w-10 h-10 bg-white rounded-full flex items-center justify-center text-red-500 shadow-md z-10 active:scale-90 transition-transform">
                        <i class="fa-solid fa-heart"></i>
                    </button>
                    <img src="uploads/<?php echo $row['image']; ?>" class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-700">
                </div>
                <div class="p-6">
                    <h3 class="font-bold text-gray-800 text-sm mb-2"><?php echo $row['product_name']; ?></h3>
                    <p class="text-xl font-black text-black">₹<?php echo number_format($row['discounted_price']); ?></p>
                </div>
            </div>
            <?php endwhile; ?>
        </div>
        <?php else: ?>
        <div class="text-center py-20 bg-white rounded-[3rem] border border-dashed border-gray-200">
            <h3 class="text-xl font-bold text-gray-400">Your wishlist is empty.</h3>
        </div>
        <?php endif; ?>
    </main>

    <script>
function toggleWishlist(productId, element) {
    const formData = new FormData();
    formData.append('product_id', productId);

    fetch('toggle_wishlist.php', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            // હેડરનો કાઉન્ટ લાઈવ અપડેટ કરો
            if (typeof updateWishlistCount === "function") {
                updateWishlistCount(data.count);
            }

            if (data.status === 'removed') {
                const card = element.closest('.product-card');
                if (card) {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(20px)';
                    setTimeout(() => {
                        card.remove();
                        // જો લિસ્ટ ખાલી થાય તો પેજ રીફ્રેશ કરો
                        if (data.count === 0) {
                            location.reload();
                        }
                    }, 300);
                }
            }
        })
        .catch(error => console.error('Error:', error));
}
</script>
</body>
</html>