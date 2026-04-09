<?php
include 'db.php';

// URL માંથી પ્રોડક્ટ ID લેવી
$product_id = isset($_GET['id']) ? $_GET['id'] : 0;
$query = mysqli_query($conn, "SELECT * FROM products WHERE id = '$product_id'");
$product = mysqli_fetch_assoc($query);

// સાઇટ સેટિંગ્સ મેળવો (On/Off Control માટે)
$settings_query = mysqli_query($conn, "SELECT * FROM site_settings");
$ui = [];
while($s = mysqli_fetch_assoc($settings_query)) {
    $ui[$s['feature_key']] = $s['is_enabled'];
}

if (!$product) {
    echo "Product not found!";
    exit;
}

// બધી ઈમેજને એક લિસ્ટમાં ભેગી કરો (JS માટે)
$all_images = [];
$all_images[] = 'uploads/' . $product['image'];
if(!empty($product['additional_images'])) {
    $extras = explode(',', $product['additional_images']);
    foreach($extras as $img) {
        if(!empty(trim($img))) {
            $all_images[] = 'uploads/' . trim($img);
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $product['product_name']; ?> -Global Trade</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>

<body class="bg-gray-50">
    <?php include 'header.php'; ?>

    <main class="max-w-7xl mx-auto px-6 py-12">
        <nav class="text-sm text-gray-500 mb-8">
            Home > Category > <?php echo $product['product_name']; ?>
        </nav>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-12 bg-white p-8 rounded-3xl shadow-sm items-start">
            <div class="sticky top-24">
                <div class="relative group bg-white rounded-[2.5rem] overflow-hidden mb-8 shadow-[0_20px_50px_rgba(0,0,0,0.05)] border border-gray-100 flex items-center justify-center h-[550px] transition-all duration-500 hover:shadow-[0_30px_60px_rgba(0,0,0,0.1)]">
                    
                    <button onclick="prevImage()" class="absolute left-4 z-10 bg-white/80 hover:bg-yellow-500 hover:text-white p-4 rounded-full shadow-lg transition-all opacity-0 group-hover:opacity-100">
                        <i class="fa fa-chevron-left"></i>
                    </button>

                    <img src="uploads/<?php echo $product['image']; ?>"
                        class="max-w-[85%] max-h-[85%] object-contain transition-all duration-500 ease-out group-hover:scale-105 drop-shadow-2xl"
                        id="mainImage" alt="<?php echo $product['product_name']; ?>">

                    <button onclick="nextImage()" class="absolute right-4 z-10 bg-white/80 hover:bg-yellow-500 hover:text-white p-4 rounded-full shadow-lg transition-all opacity-0 group-hover:opacity-100">
                        <i class="fa fa-chevron-right"></i>
                    </button>

                    <div class="absolute top-6 left-6">
                        <span class="bg-black/5 backdrop-blur-md border border-white/20 text-black text-[10px] font-black px-4 py-2 rounded-full uppercase tracking-widest shadow-sm">
                            Premium Quality
                        </span>
                    </div>
                </div>

                <div class="grid grid-cols-4 gap-5 px-2" id="thumbnailContainer">
                    <?php foreach($all_images as $index => $img_path): ?>
                    <div class="thumb-node aspect-square border-2 <?php echo $index === 0 ? 'border-yellow-500' : 'border-transparent'; ?> rounded-2xl p-2 cursor-pointer bg-white shadow-sm transition-all hover:-translate-y-1 overflow-hidden"
                        onclick="updateImage(<?php echo $index; ?>)">
                        <img src="<?php echo $img_path; ?>" class="w-full h-full object-contain rounded-lg">
                    </div>
                    <?php endforeach; ?>
                </div>
            </div>

            <div>
                <span class="bg-green-100 text-green-700 text-[10px] font-bold px-2 py-1 rounded uppercase">
                    <?php echo $product['stock_status']; ?>
                </span>
                <span class="text-gray-400 text-xs ml-3">SKU: <?php echo $product['sku']; ?></span>

                <h1 class="text-4xl font-serif font-bold text-gray-900 mt-4"><?php echo $product['product_name']; ?></h1>

                <?php if($ui['show_rating']): ?>
                <div class="flex items-center gap-3 mt-2">
                    <div class="flex text-yellow-400 text-sm">
                        <?php 
                        $current_rating = (float)$product['rating'];
                        for($i = 1; $i <= 5; $i++) {
                            if($i <= $current_rating) echo '<i class="fa-solid fa-star"></i>';
                            elseif($i - 0.5 <= $current_rating) echo '<i class="fa-solid fa-star-half-stroke"></i>';
                            else echo '<i class="fa-regular fa-star text-gray-300"></i>';
                        }
                        ?>
                    </div>
                    <span class="text-gray-500 text-xs font-bold"><?php echo number_format($product['rating'], 1); ?> Rating</span>
                </div>
                <?php endif; ?>

                <?php if($ui['show_price']): ?>
                <div class="flex items-baseline gap-4 mt-6">
                    <span class="text-4xl font-bold text-yellow-600">₹<?php echo number_format($product['discounted_price']); ?></span>
                    <span class="text-xl text-gray-400 line-through">₹<?php echo number_format($product['original_price']); ?></span>
                    <span class="bg-red-100 text-red-600 text-xs font-bold px-2 py-1 rounded">Save <?php echo $product['discount_percent']; ?>%</span>
                </div>
                <?php endif; ?>

                <p class="text-gray-500 mt-6 leading-relaxed"><?php echo $product['short_description']; ?></p>

                <div class="mt-8">
                    <span class="text-gray-400 text-sm">Available: <?php echo $product['available_units']; ?>+ units</span>

                    <form action="add_to_inquiry.php" method="POST" class="mt-8">
                        <input type="hidden" name="product_id" value="<?php echo $product['id']; ?>">

                        <div class="flex items-center gap-4 mb-6">
                            <label class="font-bold text-gray-700">Quantity:</label>
                            <input type="number" name="qty" value="<?php echo $product['min_qty']; ?>"
                                min="<?php echo $product['min_qty']; ?>"
                                class="border-2 border-gray-100 p-2 w-24 rounded-xl focus:ring-2 focus:ring-yellow-500 outline-none font-bold">
                            <span class="text-red-500 text-xs font-bold uppercase tracking-tight">Min order: <?php echo $product['min_qty']; ?> units</span>
                        </div>

                        <div class="flex flex-col sm:flex-row gap-4 mb-8">
                            <button type="submit" name="add_to_list"
                                class="flex-[2] bg-black text-white px-8 py-4 rounded-2xl font-black uppercase tracking-widest hover:bg-yellow-600 transition-all shadow-xl shadow-black/10 flex items-center justify-center gap-2">
                                <i class="fa fa-list-check"></i> Add to Inquiry List
                            </button>

                            <?php if(!empty($product['brochure_pdf'])): ?>
                            <button type="button" onclick="toggleBrochureModal()"
                                class="flex-1 flex items-center justify-center bg-red-50 text-red-700 px-6 py-4 rounded-2xl font-black uppercase tracking-widest hover:bg-red-100 transition-all border border-red-100 group shadow-lg">
                                <i class="fas fa-file-pdf mr-2 text-red-600"></i>
                                Brochure
                            </button>
                            <?php endif; ?>
                        </div>
                    </form>
                </div>

                <div class="bg-gray-50 rounded-3xl p-8 border border-gray-100">
                    <h3 class="text-sm font-black text-gray-400 uppercase tracking-[0.2em] mb-8">Technical Details</h3>
                    <div class="space-y-0 border-t border-gray-200">
                        <div class="grid grid-cols-2 py-4 border-b border-gray-200">
                            <span class="text-xs font-bold text-gray-500 uppercase">Brand</span>
                            <span class="text-sm font-black text-gray-900"><?php echo $product['brand']; ?></span>
                        </div>
                        <div class="grid grid-cols-2 py-4 border-b border-gray-200">
                            <span class="text-xs font-bold text-gray-500 uppercase">Model Number (SKU)</span>
                            <span class="text-sm font-mono text-gray-900"><?php echo $product['sku']; ?></span>
                        </div>
                        <?php if(!empty($product['category_details'])): 
                            $details = json_decode($product['category_details'], true);
                            if(is_array($details)):
                                foreach($details as $key => $value): ?>
                        <div class="grid grid-cols-2 py-4 border-b border-gray-200 group hover:bg-white transition-colors px-2 rounded-lg">
                            <span class="text-xs font-bold text-gray-500 uppercase"><?php echo str_replace('_', ' ', $key); ?></span>
                            <span class="text-sm font-black text-black italic"><?php echo $value; ?></span>
                        </div>
                        <?php endforeach; endif; endif; ?>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <div id="brochureModal" class="fixed inset-0 z-[100] hidden flex items-center justify-center bg-black/60 backdrop-blur-sm p-4">
        <div class="bg-white w-full max-w-md rounded-3xl shadow-2xl overflow-hidden">
            <div class="bg-gradient-to-r from-red-600 to-red-800 p-6 text-white flex justify-between items-center">
                <h3 class="text-sm font-black uppercase tracking-widest">Get Brochure</h3>
                <button type="button" onclick="toggleBrochureModal()" class="text-white/80"><i class="fa fa-times text-xl"></i></button>
            </div>
            <form id="brochureForm" class="p-8 space-y-5">
                <input type="hidden" name="brochure_file" value="<?php echo $product['brochure_pdf']; ?>">
                <input type="hidden" name="product_name" value="<?php echo $product['product_name']; ?>">
                <input type="text" name="u_name" required class="w-full border-2 border-gray-100 p-3 rounded-xl outline-none" placeholder="Your Full Name">
                <input type="email" name="u_email" required class="w-full border-2 border-gray-100 p-3 rounded-xl outline-none" placeholder="Email Address">
                <input type="tel" name="u_phone" required class="w-full border-2 border-gray-100 p-3 rounded-xl outline-none" placeholder="Phone Number">
                <button type="submit" id="submitBrochureBtn" class="w-full bg-red-600 text-white font-black py-4 rounded-2xl">Download Now</button>
            </form>
        </div>
    </div>

    <?php include 'footer.php'; ?>

    <script>
    // ૧. બધી ઈમેજને JS એરેમાં લોડ કરો
    const images = <?php echo json_encode($all_images); ?>;
    let currentIndex = 0;

    function updateImage(index) {
        currentIndex = index;
        const mainImg = document.getElementById('mainImage');
        
        // એનિમેશન
        mainImg.style.opacity = '0';
        mainImg.style.transform = 'scale(0.95)';
        
        setTimeout(() => {
            mainImg.src = images[currentIndex];
            mainImg.style.opacity = '1';
            mainImg.style.transform = 'scale(1)';

            // થંબનેલની બોર્ડર અપડેટ કરો
            const thumbs = document.querySelectorAll('.thumb-node');
            thumbs.forEach((thumb, i) => {
                if(i === currentIndex) {
                    thumb.classList.add('border-yellow-500');
                    thumb.classList.remove('border-transparent');
                } else {
                    thumb.classList.remove('border-yellow-500');
                    thumb.classList.add('border-transparent');
                }
            });
        }, 200);
    }

    function nextImage() {
        let newIndex = currentIndex + 1;
        if (newIndex >= images.length) newIndex = 0; // જો છેલ્લી ઈમેજ હોય તો પહેલી પર જાવ
        updateImage(newIndex);
    }

    function prevImage() {
        let newIndex = currentIndex - 1;
        if (newIndex < 0) newIndex = images.length - 1; // જો પહેલી ઈમેજ હોય તો છેલ્લી પર જાવ
        updateImage(newIndex);
    }

    // Modal Control
    function toggleBrochureModal() {
        document.getElementById('brochureModal').classList.toggle('hidden');
    }

    // Brochure Form Submit Logic (Same as your original)
    document.getElementById('brochureForm').addEventListener('submit', function(e) {
        e.preventDefault();
        const btn = document.getElementById('submitBrochureBtn');
        btn.innerText = "Processing...";
        btn.disabled = true;

        const formData = new FormData(this);
        fetch('./process_brochure_request.php', { method: 'POST', body: formData })
        .then(res => res.json())
        .then(data => {
            if(data.success) {
                const link = document.createElement('a');
                link.href = 'uploads/pdf/' + formData.get('brochure_file');
                link.download = formData.get('brochure_file');
                link.click();
                toggleBrochureModal();
                this.reset();
            }
        })
        .finally(() => {
            btn.innerText = "Download Now";
            btn.disabled = false;
        });
    });
    </script>
</body>
</html>