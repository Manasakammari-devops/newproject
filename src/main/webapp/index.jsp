<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
    <title>ÉLYSIAN — premium e‑commerce</title>
    
    <!-- Google Fonts & Font Awesome -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --bg-deep: #0b0c10;
            --bg-surface: #12141c;
            --bg-card: #1a1e2a;
            --glow-primary: #5f7aff;
            --glow-accent: #ff6ac4;
            --text-light: #f0f3fa;
            --text-muted: #9198a8;
            --border-glass: rgba(95, 122, 255, 0.2);
            --shadow-xl: 0 25px 40px -12px rgba(0, 0, 0, 0.45);
            --radius-2xl: 28px;
            --radius-xl: 20px;
            --radius-lg: 16px;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg-deep);
            color: var(--text-light);
            overflow-x: hidden;
            scroll-behavior: smooth;
        }

        /* Custom scroll */
        ::-webkit-scrollbar {
            width: 6px;
        }
        ::-webkit-scrollbar-track {
            background: #1e202a;
        }
        ::-webkit-scrollbar-thumb {
            background: var(--glow-primary);
            border-radius: 8px;
        }

        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 28px;
        }

        /* GLASS HEADER */
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(16px);
            background: rgba(11, 12, 16, 0.75);
            border-bottom: 1px solid var(--border-glass);
        }

        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 14px 0;
            gap: 20px;
            flex-wrap: wrap;
        }

        .brand {
            font-family: 'Space Grotesk', monospace;
            font-size: 1.85rem;
            font-weight: 700;
            background: linear-gradient(130deg, #fff, var(--glow-primary), var(--glow-accent));
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            letter-spacing: -0.02em;
        }

        .search {
            background: rgba(26, 30, 42, 0.9);
            backdrop-filter: blur(4px);
            border-radius: 60px;
            padding: 10px 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            border: 1px solid var(--border-glass);
            transition: all 0.2s;
            min-width: 260px;
        }
        .search:focus-within {
            border-color: var(--glow-primary);
            box-shadow: 0 0 12px rgba(95,122,255,0.3);
        }
        .search input {
            background: transparent;
            border: none;
            color: white;
            width: 100%;
            font-size: 0.9rem;
            outline: none;
        }
        .search input::placeholder {
            color: var(--text-muted);
        }

        .icon-btn {
            background: transparent;
            border: none;
            color: var(--text-light);
            font-size: 1.25rem;
            cursor: pointer;
            transition: 0.2s;
            width: 40px;
            height: 40px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 40px;
        }
        .icon-btn:hover {
            background: rgba(95, 122, 255, 0.2);
            color: var(--glow-primary);
        }

        .cart {
            position: relative;
            background: rgba(26,30,42,0.7);
            border-radius: 40px;
            padding: 8px 16px;
            display: flex;
            gap: 10px;
            align-items: center;
            font-weight: 600;
        }
        .cart-count {
            background: var(--glow-accent);
            border-radius: 30px;
            padding: 2px 8px;
            font-size: 12px;
            font-weight: 700;
            color: #0b0c10;
        }

        /* NAVIGATION */
        .main-nav ul {
            display: flex;
            gap: 8px;
            list-style: none;
        }
        .main-nav li a {
            padding: 10px 18px;
            border-radius: 40px;
            font-weight: 500;
            transition: 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .main-nav li a:hover {
            background: rgba(95, 122, 255, 0.2);
            color: var(--glow-primary);
        }
        .mobile-toggle {
            display: none;
            background: rgba(26,30,42,0.8);
            border: none;
            color: white;
            font-size: 1.6rem;
            padding: 8px 12px;
            border-radius: 40px;
        }

        /* HERO SECTION with abstract glow */
        .hero {
            position: relative;
            margin: 32px 28px 48px;
            border-radius: var(--radius-2xl);
            background: radial-gradient(circle at 70% 30%, rgba(95,122,255,0.2), rgba(255,106,196,0.05));
            border: 1px solid var(--border-glass);
            padding: 70px 40px;
            text-align: center;
            overflow: hidden;
            backdrop-filter: blur(2px);
        }
        .hero::before {
            content: '';
            position: absolute;
            top: -40%;
            left: -20%;
            width: 140%;
            height: 140%;
            background: radial-gradient(circle, rgba(95,122,255,0.08) 0%, transparent 70%);
            pointer-events: none;
        }
        .hero h1 {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 3.6rem;
            font-weight: 700;
            background: linear-gradient(135deg, #fff 30%, #b7c9ff 80%);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }
        .hero p {
            color: var(--text-muted);
            max-width: 640px;
            margin: 20px auto;
            font-size: 1.1rem;
        }
        .btn-group {
            display: flex;
            gap: 18px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn {
            border: none;
            padding: 12px 32px;
            border-radius: 60px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.25s;
            display: inline-flex;
            align-items: center;
            gap: 12px;
        }
        .btn-primary {
            background: linear-gradient(95deg, var(--glow-primary), #8b5cf6);
            color: white;
            box-shadow: 0 6px 14px rgba(95,122,255,0.4);
        }
        .btn-primary:hover {
            transform: scale(1.02);
            box-shadow: 0 12px 22px rgba(95,122,255,0.5);
        }
        .btn-outline {
            background: transparent;
            border: 1.5px solid var(--glow-primary);
            color: var(--glow-primary);
        }
        .btn-outline:hover {
            background: rgba(95,122,255,0.1);
            border-color: white;
            color: white;
        }

        /* section titles */
        .section-title {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 2.1rem;
            margin-bottom: 8px;
        }
        .section-sub {
            color: var(--text-muted);
            margin-bottom: 32px;
            font-size: 1rem;
        }

        /* category cards */
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
            gap: 24px;
            margin: 32px 0;
        }
        .cat-card {
            background: var(--bg-card);
            border-radius: var(--radius-xl);
            padding: 24px 12px;
            text-align: center;
            backdrop-filter: blur(2px);
            border: 1px solid var(--border-glass);
            transition: all 0.25s ease;
            cursor: pointer;
        }
        .cat-card:hover {
            transform: translateY(-8px);
            border-color: var(--glow-primary);
            background: rgba(26,30,42,0.9);
            box-shadow: 0 20px 30px -12px rgba(0,0,0,0.5);
        }
        .cat-icon {
            font-size: 2.6rem;
            background: linear-gradient(145deg, var(--glow-primary), #b983ff);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        /* products grid modern */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 28px;
            margin-top: 20px;
        }
        .product-card {
            background: var(--bg-card);
            border-radius: var(--radius-xl);
            overflow: hidden;
            transition: all 0.3s;
            border: 1px solid rgba(95,122,255,0.2);
            backdrop-filter: blur(2px);
        }
        .product-card:hover {
            transform: translateY(-8px);
            border-color: var(--glow-primary);
            box-shadow: 0 25px 35px -12px black;
        }
        .product-img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            transition: 0.4s;
        }
        .product-body {
            padding: 18px;
        }
        .product-title {
            font-weight: 700;
            font-size: 1.2rem;
        }
        .product-category {
            font-size: 0.75rem;
            color: var(--glow-primary);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .price-line {
            display: flex;
            align-items: baseline;
            gap: 12px;
            margin: 12px 0;
        }
        .current-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: white;
        }
        .old-price {
            color: var(--text-muted);
            text-decoration: line-through;
            font-size: 0.9rem;
        }
        .rating i {
            color: #ffcd3c;
            font-size: 0.8rem;
        }
        .add-to-cart {
            background: rgba(95,122,255,0.15);
            border: 1px solid var(--glow-primary);
            border-radius: 40px;
            padding: 10px 0;
            font-weight: 600;
            width: 100%;
            transition: all 0.2s;
            cursor: pointer;
            color: white;
        }
        .add-to-cart:hover {
            background: var(--glow-primary);
            box-shadow: 0 0 12px var(--glow-primary);
        }

        /* FLASH DEAL premium */
        .flash-deal {
            display: flex;
            flex-wrap: wrap;
            background: linear-gradient(125deg, #0e1020, #171b2a);
            border-radius: var(--radius-2xl);
            border: 1px solid var(--border-glass);
            overflow: hidden;
            margin: 40px 0;
        }
        .deal-img {
            flex: 1.2;
            min-width: 240px;
            object-fit: cover;
        }
        .deal-content {
            flex: 1;
            padding: 36px 32px;
        }
        .timer-group {
            display: flex;
            gap: 18px;
            margin: 28px 0;
        }
        .time-card {
            background: rgba(0,0,0,0.5);
            backdrop-filter: blur(4px);
            border-radius: 20px;
            padding: 12px 16px;
            text-align: center;
            min-width: 70px;
            border: 1px solid rgba(255,255,255,0.1);
        }
        .time-card span:first-child {
            font-size: 2rem;
            font-weight: 700;
            font-family: monospace;
        }
        .badge-discount {
            background: #ff4d6d;
            padding: 6px 16px;
            border-radius: 80px;
            font-weight: 700;
            display: inline-block;
        }

        /* testimonials */
        .testimonial-scroll {
            display: flex;
            gap: 28px;
            overflow-x: auto;
            padding-bottom: 16px;
        }
        .testimonial-card {
            min-width: 300px;
            background: var(--bg-card);
            border-radius: var(--radius-lg);
            padding: 24px;
            border: 1px solid var(--border-glass);
        }
        .testimonial-card i.fa-quote-left {
            color: var(--glow-primary);
            opacity: 0.6;
            font-size: 1.4rem;
        }

        /* newsletter glam */
        .newsletter-glow {
            background: linear-gradient(125deg, #11141f, #0b0d18);
            border-radius: var(--radius-2xl);
            padding: 48px 36px;
            text-align: center;
            border: 1px solid var(--border-glass);
            margin: 48px 0;
        }
        .newsletter-group {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 12px;
            margin-top: 24px;
        }
        .newsletter-group input {
            background: #1f2332;
            border: 1px solid var(--border-glass);
            padding: 14px 22px;
            border-radius: 80px;
            width: 300px;
            color: white;
        }

        footer {
            border-top: 1px solid rgba(95,122,255,0.2);
            padding: 48px 0 28px;
            margin-top: 48px;
        }

        @media (max-width: 860px) {
            .main-nav { display: none; }
            .mobile-toggle { display: inline-flex; }
            .hero h1 { font-size: 2.4rem; }
            .container { padding: 0 20px; }
        }
        @media (max-width: 560px) {
            .search { min-width: 160px; }
            .hero { margin: 16px; padding: 40px 24px; }
        }
        .hidden-mobile { display: initial; }
    </style>
</head>
<body>

<header>
    <div class="container header-inner">
        <div style="display: flex; gap: 16px; align-items: center;">
            <button class="mobile-toggle" id="mobileMenuToggle"><i class="fas fa-bars"></i></button>
            <div class="brand">ÉLYSIAN<span style="font-size: 1rem;">⌇</span>STUDIO</div>
        </div>

        <nav class="main-nav" id="desktopNav">
            <ul>
                <li><a href="#"><i class="fas fa-compass"></i> Discover</a></li>
                <li><a href="#" id="categoryScroller"><i class="fas fa-layer-group"></i> Categories</a></li>
                <li><a href="#deals"><i class="fas fa-bolt"></i> Flash sale</a></li>
                <li><a href="#"><i class="fas fa-crown"></i> Premium</a></li>
            </ul>
        </nav>

        <div style="display: flex; gap: 16px; align-items: center;">
            <div class="search">
                <i class="fas fa-search" style="color: var(--glow-primary);"></i>
                <input type="text" id="searchInput" placeholder="Search for magic...">
            </div>
            <div class="cart" id="cartBtn">
                <i class="fas fa-bag-shopping"></i>
                <span class="cart-count" id="cartCount">0</span>
            </div>
            <button class="icon-btn"><i class="far fa-user-circle"></i></button>
        </div>
    </div>
    <div id="mobileMenuPanel" style="display: none; background: #0b0c10; border-top: 1px solid #2a2e42; padding: 18px 24px;">
        <nav style="display: flex; flex-direction: column; gap: 14px;">
            <a href="#"><i class="fas fa-home"></i> Home</a>
            <a href="#"><i class="fas fa-fire"></i> Trending</a>
            <a href="#deals"><i class="fas fa-tag"></i> Flash sale</a>
            <a href="#"><i class="fas fa-gem"></i> About</a>
        </nav>
    </div>
</header>

<main>
    <!-- Hero Elegant -->
    <section class="hero">
        <div class="container" style="position: relative; z-index: 2;">
            <h1>where vision meets <span style="color:var(--glow-primary);">velocity</span></h1>
            <p>Curated futuristic goods, hyper-modern design & limited drops — redefine your style.</p>
            <div class="btn-group">
                <button class="btn btn-primary" id="shopNowBtn"><i class="fas fa-store"></i> Shop Collection</button>
                <button class="btn btn-outline" id="exploreFlash"><i class="fas fa-hourglass-half"></i> Explore Drops</button>
            </div>
        </div>
    </section>

    <div class="container">
        <!-- Categories -->
        <section>
            <div class="section-title">🎯 curated worlds</div>
            <div class="section-sub">shop by your vibe — minimal, tech, streetwear</div>
            <div class="categories-grid" id="categoriesGrid"></div>
        </section>

        <!-- Products Dynamic -->
        <section>
            <div class="section-title">✨ trending objects</div>
            <div class="section-sub">bestsellers that speak innovation</div>
            <div class="products-grid" id="productsGrid"></div>
        </section>

        <!-- Flash Deal Premium -->
        <section id="deals">
            <div class="flash-deal">
                <img class="deal-img" src="https://images.unsplash.com/photo-1541807084-5c52b6b3adef?auto=format&fit=crop&w=800&q=80" alt="macbook deal">
                <div class="deal-content">
                    <span class="badge-discount"><i class="fas fa-bell"></i> LIMITED 24H</span>
                    <h2 style="font-size: 2rem; margin: 16px 0 8px;">MacBook Pro M3 Pro</h2>
                    <p style="color: var(--text-muted);">Next‑gen power. 36GB RAM · 1TB SSD · Liquid Retina XDR</p>
                    <div class="timer-group" id="dealTimer">
                        <div class="time-card"><span id="dealDays">0</span><div>days</div></div>
                        <div class="time-card"><span id="dealHours">00</span><div>hrs</div></div>
                        <div class="time-card"><span id="dealMinutes">00</span><div>min</div></div>
                        <div class="time-card"><span id="dealSeconds">00</span><div>sec</div></div>
                    </div>
                    <div style="display: flex; align-items: baseline; gap: 14px; margin: 20px 0;">
                        <span class="current-price" style="font-size: 2rem;">$2,299</span>
                        <span class="old-price">$2,999</span>
                        <span style="background: #ff4d6d; padding: 4px 12px; border-radius: 80px;">-23%</span>
                    </div>
                    <button class="btn btn-primary" id="dealBuyNow"><i class="fas fa-bolt"></i> claim deal</button>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section>
            <div class="section-title">💬 echoes of trust</div>
            <div class="section-sub">from our global community</div>
            <div class="testimonial-scroll" id="testimonialsList">
                <div class="testimonial-card"><i class="fas fa-quote-left"></i><p style="margin: 12px 0;">“Insane quality and fast shipping. The interface alone made me buy again.”</p><div><strong>— Sofia C.</strong></div></div>
                <div class="testimonial-card"><i class="fas fa-quote-left"></i><p style="margin: 12px 0;">“Best premium marketplace. Minimalist but powerful design.”</p><div><strong>— Marcus L.</strong></div></div>
                <div class="testimonial-card"><i class="fas fa-quote-left"></i><p style="margin: 12px 0;">“Flash deals are addictive! Got my dream laptop under budget.”</p><div><strong>— Elena V.</strong></div></div>
            </div>
        </section>

        <!-- Newsletter luxury -->
        <div class="newsletter-glow">
            <i class="fas fa-paper-plane" style="font-size: 2.5rem; color: var(--glow-primary);"></i>
            <h3 style="font-size: 1.8rem;">horizon access</h3>
            <p>Receive early access to drops & secret discounts.</p>
            <div class="newsletter-group">
                <input type="email" id="newsEmail" placeholder="your@email.com">
                <button class="btn btn-primary" id="subNewsBtn">Subscribe →</button>
            </div>
            <div id="newsMsg" style="margin-top: 14px; font-size: 0.85rem;"></div>
        </div>
    </div>
</main>

<footer>
    <div class="container" style="display: flex; justify-content: space-between; flex-wrap: wrap; gap: 30px;">
        <div><div class="brand" style="font-size: 1.4rem;">ÉLYSIAN</div><p style="color: var(--text-muted); max-width: 260px;">Designed for dreamers, creators and futurists.</p></div>
        <div style="display: flex; gap: 48px; flex-wrap: wrap;"><div><strong>Explore</strong><br>Studio<br>Archive<br>Journal</div><div><strong>Support</strong><br>Center<br>Returns<br>Contact</div></div>
    </div>
    <div class="container" style="text-align: center; margin-top: 36px; color: var(--text-muted); font-size: 12px;">© 2025 ÉLYSIAN — infinite edge commerce</div>
</footer>

<script>
    // ---------- MOCK DATA with edge ----------
    const CATEGORIES = [
        { id: 'wear', name: 'Cyberwear', icon: 'fa-robot' },
        { id: 'audio', name: 'Spatial Audio', icon: 'fa-headphones-simple' },
        { id: 'laptops', name: 'Edge Laptops', icon: 'fa-microchip' },
        { id: 'wearables', name: 'Wearables', icon: 'fa-clock' },
        { id: 'street', name: 'Street Futura', icon: 'fa-crown' },
        { id: 'access', name: 'Digital Acc', icon: 'fa-bolt' }
    ];

    const PRODUCTS = [
        { id: 101, title: 'NeoGlass Laptop X1', price: 1849, oldPrice: 2299, rating: 5, reviews: 89, img: 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?auto=format&fit=crop&w=600&q=80', category: 'laptops', badge: 'new chip' },
        { id: 102, title: 'Halo Buds Pro', price: 249, oldPrice: 349, rating: 4.5, reviews: 312, img: 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?auto=format&fit=crop&w=600&q=80', category: 'audio', badge: '-28%' },
        { id: 103, title: 'Aether Smart Ring', price: 189, rating: 4.8, reviews: 57, img: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?auto=format&fit=crop&w=600&q=80', category: 'wearables' },
        { id: 104, title: 'Cyberparka V2', price: 299, oldPrice: 459, rating: 4.7, reviews: 204, img: 'https://images.unsplash.com/photo-1541123437800-1bb1313badc2?auto=format&fit=crop&w=600&q=80', category: 'street' },
        { id: 105, title: 'Studio Display XDR', price: 1599, rating: 4.9, reviews: 43, img: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?auto=format&fit=crop&w=600&q=80', category: 'access' },
        { id: 106, title: 'Quantum Sneakers', price: 189, oldPrice: 270, rating: 4.6, reviews: 198, img: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80', category: 'wear' }
    ];

    let cartTotal = 0;
    const cartCountSpan = document.getElementById('cartCount');

    function updateCartUI() { cartCountSpan.innerText = cartTotal; }

    function addToCartById(pid) {
        cartTotal++;
        updateCartUI();
        const btn = document.querySelector(`.add-btn[data-pid='${pid}']`);
        if(btn) {
            const original = btn.innerHTML;
            btn.innerHTML = '<i class="fas fa-check"></i> added';
            setTimeout(() => { btn.innerHTML = original; }, 1000);
        } else {
            alert(`✨ added to cart — total items: ${cartTotal}`);
        }
    }

    function renderCategories() {
        const grid = document.getElementById('categoriesGrid');
        grid.innerHTML = CATEGORIES.map(cat => `
            <div class="cat-card" data-cat="${cat.name}">
                <div class="cat-icon"><i class="fas ${cat.icon}"></i></div>
                <h4 style="margin-top:12px">${cat.name}</h4>
                <p style="font-size:12px; color:#828ab0">explore</p>
            </div>
        `).join('');
        document.querySelectorAll('.cat-card').forEach(card => {
            card.addEventListener('click', () => {
                const catName = card.getAttribute('data-cat');
                document.getElementById('searchInput').value = catName;
                filterProductsByQuery(catName);
                window.scrollTo({ top: document.querySelector('.products-grid').offsetTop - 80, behavior: 'smooth' });
            });
        });
    }

    function filterProductsByQuery(query) {
        const q = query.trim().toLowerCase();
        if(!q) return renderProducts(PRODUCTS);
        const filtered = PRODUCTS.filter(p => p.title.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
        renderProducts(filtered);
    }

    function renderProducts(productsArr) {
        const container = document.getElementById('productsGrid');
        container.innerHTML = productsArr.map(prod => `
            <div class="product-card">
                <img class="product-img" src="${prod.img}" alt="${prod.title}">
                <div class="product-body">
                    <div class="product-category">${prod.category}</div>
                    <div class="product-title">${prod.title}</div>
                    <div class="price-line">
                        <span class="current-price">$${prod.price.toLocaleString()}</span>
                        ${prod.oldPrice ? `<span class="old-price">$${prod.oldPrice.toLocaleString()}</span>` : ''}
                    </div>
                    <div class="rating">${'★'.repeat(Math.floor(prod.rating))}${prod.rating % 1 ? '½' : ''} <span style="color:#6a6f8a;">(${prod.reviews})</span></div>
                    <button class="add-to-cart add-btn" data-pid="${prod.id}"><i class="fas fa-shopping-cart"></i> add to bag</button>
                </div>
            </div>
        `).join('');
        document.querySelectorAll('.add-btn').forEach(btn => {
            btn.addEventListener('click', (e) => {
                const pid = parseInt(btn.getAttribute('data-pid'));
                addToCartById(pid);
            });
        });
    }

    // search interactivity
    const searchInputDom = document.getElementById('searchInput');
    const searchBtn = document.querySelector('.search i');
    function performSearch() { filterProductsByQuery(searchInputDom.value); }
    searchBtn?.addEventListener('click', performSearch);
    searchInputDom?.addEventListener('keypress', (e) => { if(e.key === 'Enter') performSearch(); });

    // mobile menu
    const mobileToggle = document.getElementById('mobileMenuToggle');
    const mobilePanel = document.getElementById('mobileMenuPanel');
    mobileToggle?.addEventListener('click', () => {
        mobilePanel.style.display = mobilePanel.style.display === 'none' ? 'block' : 'none';
    });
    // category scroller from nav
    document.getElementById('categoryScroller')?.addEventListener('click', (e) => {
        e.preventDefault();
        document.querySelector('.categories-grid')?.scrollIntoView({ behavior: 'smooth', block: 'start' });
    });
    document.getElementById('shopNowBtn')?.addEventListener('click', () => {
        document.querySelector('.products-grid')?.scrollIntoView({ behavior: 'smooth' });
    });
    document.getElementById('exploreFlash')?.addEventListener('click', () => {
        document.getElementById('deals')?.scrollIntoView({ behavior: 'smooth' });
    });

    // flash deal timer
    function startDealTimer() {
        const target = new Date();
        target.setDate(target.getDate() + 1);
        target.setHours(target.getHours() + 6);
        function update() {
            const now = new Date();
            const diff = target - now;
            if(diff <= 0) { clearInterval(interval); document.getElementById('dealDays').innerText = '0'; return; }
            const days = Math.floor(diff / (1000*3600*24));
            const hours = Math.floor((diff % (86400000))/3600000);
            const mins = Math.floor((diff % 3600000)/60000);
            const secs = Math.floor((diff % 60000)/1000);
            document.getElementById('dealDays').innerText = days;
            document.getElementById('dealHours').innerText = String(hours).padStart(2,'0');
            document.getElementById('dealMinutes').innerText = String(mins).padStart(2,'0');
            document.getElementById('dealSeconds').innerText = String(secs).padStart(2,'0');
        }
        update(); const interval = setInterval(update, 1000);
    }
    startDealTimer();

    document.getElementById('dealBuyNow')?.addEventListener('click', () => {
        cartTotal += 1;
        updateCartUI();
        alert('🔥 MacBook M3 Pro added to cart (flash deal).');
    });
    document.getElementById('cartBtn')?.addEventListener('click', () => alert(`🛍️ Your cart has ${cartTotal} item(s). (demo checkout)`));

    // newsletter
    document.getElementById('subNewsBtn')?.addEventListener('click', () => {
        const email = document.getElementById('newsEmail').value;
        const msgDiv = document.getElementById('newsMsg');
        if(!email.includes('@')) {
            msgDiv.innerHTML = '<span style="color:#ff8a8a;">enter valid email ✧</span>';
            msgDiv.style.opacity = '1';
            setTimeout(() => msgDiv.innerHTML = '', 2500);
            return;
        }
        msgDiv.innerHTML = '<span style="color:#82ffb6;">✔ welcome to the inner circle</span>';
        document.getElementById('newsEmail').value = '';
        setTimeout(() => msgDiv.innerHTML = '', 2800);
    });

    renderCategories();
    renderProducts(PRODUCTS);
    updateCartUI();
</script>
</body>
</html>
