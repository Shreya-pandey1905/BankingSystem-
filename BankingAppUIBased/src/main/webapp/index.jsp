<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Elite Bank</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>

    :root{
        --ink-deep:#080f18;
        --ink:#0f1e2e;
        --ink-light:#16283b;
        --gold:#c9a35a;
        --gold-bright:#e8cd8f;
        --ivory:#f6f1e6;
        --ivory-dim:#c7c2b6;
        --line:rgba(201,163,90,0.25);
    }

    *{ box-sizing:border-box; }

    html{ scroll-behavior:smooth; }

    body{
        margin:0;
        font-family:'Inter', sans-serif;
        background:var(--ink-deep);
        color:var(--ivory);
    }

    a{ text-decoration:none; }

    .section{ position:relative; }

    /* ---------- shared engraved texture ---------- */
    .engraving{
        position:absolute;
        inset:0;
        pointer-events:none;
        opacity:0.3;
        background-image:
            repeating-radial-gradient(circle at 15% 20%, transparent 0, transparent 18px, rgba(201,163,90,0.06) 19px, transparent 20px, transparent 38px),
            repeating-radial-gradient(circle at 88% 80%, transparent 0, transparent 22px, rgba(201,163,90,0.05) 23px, transparent 24px, transparent 46px);
    }

    /* ---------- nav ---------- */
    .navbar-elite{
        position:fixed;
        top:0; left:0; right:0;
        z-index:100;
        padding:1.1rem 0;
        background:rgba(8,15,24,0.0);
        border-bottom:1px solid transparent;
        transition:background 0.35s ease, border-color 0.35s ease;
    }

    .navbar-elite.scrolled{
        background:rgba(8,15,24,0.88);
        border-bottom:1px solid var(--line);
        backdrop-filter:blur(8px);
    }

    .nav-inner{
        max-width:1180px;
        margin:0 auto;
        padding:0 2rem;
        display:flex;
        align-items:center;
        justify-content:space-between;
    }

    .brand{
        display:flex;
        align-items:center;
        gap:0.65rem;
        font-family:'Playfair Display', serif;
        font-weight:700;
        font-size:1.25rem;
        color:var(--ivory);
    }

    .brand .mini-seal{
        width:34px; height:34px;
        border:1px solid var(--gold);
        border-radius:50%;
        display:flex; align-items:center; justify-content:center;
        font-size:0.72rem;
        color:var(--gold-bright);
        letter-spacing:0.5px;
    }

    .nav-actions{ display:flex; gap:0.75rem; }

    /* ---------- buttons ---------- */
    .btn-custom{
        font-size:15px;
        font-weight:600;
        letter-spacing:0.3px;
        border-radius:3px;
        padding:0.6rem 1.4rem;
        display:inline-flex;
        align-items:center;
        justify-content:center;
        gap:0.5rem;
        transition:transform 0.2s ease, box-shadow 0.2s ease;
        position:relative;
        overflow:hidden;
    }

    .btn-gold{
        background:linear-gradient(155deg, var(--gold-bright), var(--gold));
        border:none;
        color:var(--ink-deep);
    }

    .btn-gold:hover{ color:var(--ink-deep); transform:translateY(-2px); box-shadow:0 10px 24px rgba(201,163,90,0.3); }

    .btn-gold::after{
        content:"";
        position:absolute;
        top:0; left:-60%;
        width:40%; height:100%;
        background:linear-gradient(120deg, transparent, rgba(255,255,255,0.55), transparent);
        transform:skewX(-20deg);
        transition:left 0.6s ease;
    }

    .btn-gold:hover::after{ left:130%; }

    .btn-outline-gold{
        background:transparent;
        border:1px solid rgba(201,163,90,0.6);
        color:var(--gold-bright);
    }

    .btn-outline-gold:hover{
        background:rgba(201,163,90,0.1);
        border-color:var(--gold);
        color:var(--gold-bright);
        transform:translateY(-2px);
    }

    .btn-lg-custom{ height:52px; padding:0 1.9rem; font-size:16px; }

    /* ---------- hero ---------- */
    .hero{
        min-height:100vh;
        display:flex;
        align-items:center;
        background:
            radial-gradient(circle at 75% 20%, rgba(201,163,90,0.10), transparent 55%),
            radial-gradient(ellipse at center, var(--ink) 0%, var(--ink-deep) 75%);
        padding:7rem 2rem 4rem;
    }

    .hero-inner{
        max-width:1180px;
        margin:0 auto;
        display:grid;
        grid-template-columns:1.05fr 0.95fr;
        gap:3rem;
        align-items:center;
    }

    .eyebrow{
        display:inline-flex;
        align-items:center;
        gap:0.6rem;
        color:var(--gold-bright);
        font-size:0.78rem;
        letter-spacing:2.5px;
        text-transform:uppercase;
        margin-bottom:1.4rem;
    }

    .eyebrow::before{
        content:"";
        width:28px; height:1px;
        background:var(--gold);
    }

    h1.hero-title{
        font-family:'Playfair Display', serif;
        font-weight:700;
        font-size:3.1rem;
        line-height:1.15;
        margin-bottom:1.3rem;
        color:var(--ivory);
    }

    h1.hero-title em{
        font-style:normal;
        background:linear-gradient(180deg, var(--gold-bright), var(--gold));
        -webkit-background-clip:text;
        background-clip:text;
        color:transparent;
    }

    .hero-sub{
        color:var(--ivory-dim);
        font-size:1.08rem;
        line-height:1.75;
        max-width:480px;
        margin-bottom:2.3rem;
    }

    .hero-actions{ display:flex; gap:1rem; flex-wrap:wrap; }

    .hero-art{
        position:relative;
        display:flex;
        align-items:center;
        justify-content:center;
    }

    .hero-art svg{ width:100%; max-width:420px; height:auto; }

    /* ---------- reveal on scroll ---------- */
    .reveal{
        opacity:0;
        transform:translateY(24px);
        transition:opacity 0.7s ease, transform 0.7s ease;
    }

    .reveal.in{ opacity:1; transform:translateY(0); }

    /* ---------- stats ribbon ---------- */
    .stats-ribbon{
        background:var(--ink-light);
        border-top:1px solid var(--line);
        border-bottom:1px solid var(--line);
        padding:2.6rem 2rem;
    }

    .stats-inner{
        max-width:1180px;
        margin:0 auto;
        display:grid;
        grid-template-columns:repeat(4, 1fr);
        gap:1.5rem;
        text-align:center;
    }

    .stat-num{
        font-family:'Playfair Display', serif;
        font-size:2.1rem;
        font-weight:700;
        color:var(--gold-bright);
    }

    .stat-label{
        color:var(--ivory-dim);
        font-size:0.8rem;
        letter-spacing:1.5px;
        text-transform:uppercase;
        margin-top:0.35rem;
    }

    /* ---------- features ---------- */
    .features{
        background:var(--ivory);
        color:var(--ink-deep);
        padding:6rem 2rem;
    }

    .features-inner{ max-width:1180px; margin:0 auto; }

    .section-head{ text-align:center; max-width:560px; margin:0 auto 3.5rem; }

    .section-head .eyebrow{ color:var(--gold); justify-content:center; }
    .section-head .eyebrow::before{ display:none; }

    h2.section-title{
        font-family:'Playfair Display', serif;
        font-weight:700;
        font-size:2.2rem;
        color:var(--ink);
    }

    .section-desc{ color:#5b5648; margin-top:0.75rem; line-height:1.7; }

    .feature-grid{
        display:grid;
        grid-template-columns:repeat(4, 1fr);
        gap:1.75rem;
    }

    .feature-card{
        background:#fff;
        border:1px solid #e7e1d2;
        border-radius:6px;
        padding:2.1rem 1.6rem;
        text-align:left;
        transition:transform 0.25s ease, box-shadow 0.25s ease;
    }

    .feature-card:hover{
        transform:translateY(-6px);
        box-shadow:0 18px 34px rgba(15,30,46,0.1);
    }

    .feature-icon{
        width:46px; height:46px;
        border-radius:50%;
        background:var(--ink);
        color:var(--gold-bright);
        display:flex; align-items:center; justify-content:center;
        font-size:1.2rem;
        margin-bottom:1.2rem;
    }

    .feature-card h3{
        font-size:1.05rem;
        font-weight:700;
        color:var(--ink);
        margin-bottom:0.5rem;
    }

    .feature-card p{
        font-size:0.92rem;
        color:#6b6558;
        line-height:1.6;
        margin:0;
    }

    /* ---------- carousel ---------- */
    .showcase{
        background:var(--ink-deep);
        padding:6rem 2rem;
    }

    .showcase-inner{ max-width:900px; margin:0 auto; }

    .showcase .section-head .eyebrow{ color:var(--gold-bright); }
    .showcase h2.section-title{ color:var(--ivory); }
    .showcase .section-desc{ color:var(--ivory-dim); }

    .elite-carousel .carousel-item{ padding:1rem 0 0.5rem; }

    .slide-card{
        background:linear-gradient(155deg, var(--ink-light) 0%, var(--ink) 70%);
        border:1px solid var(--line);
        border-radius:8px;
        padding:3rem 2.5rem;
        display:grid;
        grid-template-columns:0.85fr 1.15fr;
        gap:2rem;
        align-items:center;
        min-height:320px;
    }

    .slide-card svg{ width:100%; max-width:200px; margin:0 auto; display:block; }

    .slide-copy .eyebrow{ margin-bottom:1rem; }

    .slide-copy h3{
        font-family:'Playfair Display', serif;
        font-size:1.5rem;
        color:var(--ivory);
        margin-bottom:0.7rem;
    }

    .slide-copy p{ color:var(--ivory-dim); line-height:1.7; font-size:0.96rem; }

    .elite-carousel .carousel-indicators{ position:static; margin-top:2rem; }
    .elite-carousel .carousel-indicators [data-bs-target]{
        width:8px; height:8px; border-radius:50%;
        background-color:var(--gold); opacity:0.35;
        border:none;
    }
    .elite-carousel .carousel-indicators .active{ opacity:1; }

    .elite-carousel .carousel-control-prev,
    .elite-carousel .carousel-control-next{
        width:5%;
        opacity:0.7;
    }

    .elite-carousel .carousel-control-prev-icon,
    .elite-carousel .carousel-control-next-icon{
        filter: invert(72%) sepia(23%) saturate(482%) hue-rotate(357deg) brightness(93%) contrast(88%);
        width:1.4rem; height:1.4rem;
    }

    /* ---------- final cta ---------- */
    .cta-band{
        background:var(--ink-light);
        border-top:1px solid var(--line);
        padding:5rem 2rem;
        text-align:center;
    }

    .cta-band h2{
        font-family:'Playfair Display', serif;
        font-size:2rem;
        color:var(--ivory);
        margin-bottom:0.8rem;
    }

    .cta-band p{ color:var(--ivory-dim); margin-bottom:2rem; }

    .cta-actions{ display:flex; justify-content:center; gap:1rem; flex-wrap:wrap; }

    /* ---------- footer ---------- */
    .site-footer{
        background:var(--ink-deep);
        border-top:1px solid var(--line);
        padding:1.5rem;
        text-align:center;
    }

    .site-footer small{
        color:var(--ivory-dim);
        font-size:0.72rem;
        letter-spacing:2.5px;
        text-transform:uppercase;
    }

    @media (max-width:900px){
        .hero-inner{ grid-template-columns:1fr; text-align:center; }
        .hero-sub{ margin-left:auto; margin-right:auto; }
        .eyebrow{ justify-content:center; }
        .eyebrow::before{ display:none; }
        .hero-actions{ justify-content:center; }
        .stats-inner{ grid-template-columns:repeat(2, 1fr); }
        .feature-grid{ grid-template-columns:repeat(2, 1fr); }
        .slide-card{ grid-template-columns:1fr; text-align:center; }
        .slide-card svg{ max-width:150px; }
    }

    @media (max-width:576px){
        h1.hero-title{ font-size:2.2rem; }
        .feature-grid{ grid-template-columns:1fr; }
        .nav-actions .btn-custom{ padding:0.5rem 0.9rem; font-size:13px; }
    }

    @media (prefers-reduced-motion: reduce){
        .reveal, .navbar-elite, .btn-gold::after{ transition:none !important; animation:none !important; }
        .reveal{ opacity:1; transform:none; }
    }

</style>
</head>

<body>

<nav class="navbar-elite" id="mainNav">
    <div class="nav-inner">
        <div class="brand">
            <span class="mini-seal">EB</span>
            Elite Bank
        </div>
        <div class="nav-actions">
            <a href="login.jsp" class="btn btn-custom btn-outline-gold">Sign In</a>
            <a href="register.jsp" class="btn btn-custom btn-gold">Sign Up</a>
        </div>
    </div>
</nav>

<!-- ============ HERO ============ -->
<section class="hero section">
    <div class="engraving"></div>
    <div class="hero-inner">
        <div>
            <div class="eyebrow">Private &amp; Personal Banking</div>
            <h1 class="hero-title">Banking built on <em>trust</em>, engineered for today.</h1>
            <p class="hero-sub">
                Balance inquiries, deposits, withdrawals and transfers — handled
                with vault-grade security and none of the friction. Elite Bank
                keeps your money moving on your terms.
            </p>
            <div class="hero-actions">
                <a href="register.jsp" class="btn btn-custom btn-gold btn-lg-custom">
                    <i class="bi bi-person-plus-fill"></i> Open an Account
                </a>
                <a href="login.jsp" class="btn btn-custom btn-outline-gold btn-lg-custom">
                    <i class="bi bi-box-arrow-in-right"></i> Sign In
                </a>
            </div>
        </div>
        <div class="hero-art">
            <!-- Vault door illustration -->
            <svg viewBox="0 0 400 400" xmlns="http://www.w3.org/2000/svg">
                <circle cx="200" cy="200" r="180" fill="none" stroke="#c9a35a" stroke-opacity="0.25" stroke-width="1"/>
                <circle cx="200" cy="200" r="150" fill="#16283b" stroke="#c9a35a" stroke-opacity="0.5" stroke-width="1.5"/>
                <circle cx="200" cy="200" r="150" fill="none" stroke="#c9a35a" stroke-opacity="0.15" stroke-width="14" stroke-dasharray="2 10"/>
                <circle cx="200" cy="200" r="95" fill="none" stroke="#e8cd8f" stroke-opacity="0.55" stroke-width="1.5"/>
                <circle cx="200" cy="200" r="60" fill="#0f1e2e" stroke="#c9a35a" stroke-width="2"/>
                <g stroke="#e8cd8f" stroke-width="2.5" stroke-linecap="round">
                    <line x1="200" y1="150" x2="200" y2="250"/>
                    <line x1="150" y1="200" x2="250" y2="200"/>
                    <line x1="164" y1="164" x2="236" y2="236"/>
                    <line x1="236" y1="164" x2="164" y2="236"/>
                </g>
                <circle cx="200" cy="200" r="10" fill="#e8cd8f"/>
                <g stroke="#c9a35a" stroke-opacity="0.6" stroke-width="2">
                    <circle cx="200" cy="66" r="4" fill="#c9a35a"/>
                    <circle cx="200" cy="334" r="4" fill="#c9a35a"/>
                    <circle cx="66" cy="200" r="4" fill="#c9a35a"/>
                    <circle cx="334" cy="200" r="4" fill="#c9a35a"/>
                </g>
            </svg>
        </div>
    </div>
</section>

<!-- ============ STATS ============ -->
<div class="stats-ribbon">
    <div class="stats-inner">
        <div class="reveal">
            <div class="stat-num">2.4M+</div>
            <div class="stat-label">Customers Served</div>
        </div>
        <div class="reveal">
            <div class="stat-num">$18.6B</div>
            <div class="stat-label">Assets Managed</div>
        </div>
        <div class="reveal">
            <div class="stat-num">30 Yrs</div>
            <div class="stat-label">In Operation</div>
        </div>
        <div class="reveal">
            <div class="stat-num">99.98%</div>
            <div class="stat-label">Uptime Guaranteed</div>
        </div>
    </div>
</div>

<!-- ============ FEATURES ============ -->
<section class="features section">
    <div class="features-inner">
        <div class="section-head reveal">
            <div class="eyebrow">What You Get</div>
            <h2 class="section-title">Everything your account needs</h2>
            <p class="section-desc">One login, every essential service — built to feel as
                dependable as the vault it's modeled after.</p>
        </div>
        <div class="feature-grid">
            <div class="feature-card reveal">
                <div class="feature-icon"><i class="bi bi-shield-lock-fill"></i></div>
                <h3>Vault-Grade Security</h3>
                <p>Multi-layer encryption and real-time fraud monitoring on every transaction.</p>
            </div>
            <div class="feature-card reveal">
                <div class="feature-icon"><i class="bi bi-arrow-left-right"></i></div>
                <h3>Instant Transfers</h3>
                <p>Move funds between accounts or to others in seconds, not business days.</p>
            </div>
            <div class="feature-card reveal">
                <div class="feature-icon"><i class="bi bi-phone-fill"></i></div>
                <h3>Bank Anywhere</h3>
                <p>Full account access from any device — deposits, withdrawals, statements.</p>
            </div>
            <div class="feature-card reveal">
                <div class="feature-icon"><i class="bi bi-piggy-bank-fill"></i></div>
                <h3>Smart Savings</h3>
                <p>Automated round-ups and goal-based savings that grow in the background.</p>
            </div>
        </div>
    </div>
</section>

<!-- ============ CAROUSEL SHOWCASE ============ -->
<section class="showcase section">
    <div class="showcase-inner">
        <div class="section-head reveal">
            <div class="eyebrow">See It In Action</div>
            <h2 class="section-title">Three ways Elite Bank works for you</h2>
        </div>

        <div id="eliteCarousel" class="carousel slide elite-carousel reveal" data-bs-ride="carousel">
            <div class="carousel-inner">

                <div class="carousel-item active">
                    <div class="slide-card">
                        <svg viewBox="0 0 200 130" xmlns="http://www.w3.org/2000/svg">
                            <rect x="10" y="20" width="180" height="100" rx="12" fill="#16283b" stroke="#c9a35a" stroke-width="1.5"/>
                            <rect x="10" y="20" width="180" height="100" rx="12" fill="none" stroke="#e8cd8f" stroke-opacity="0.2" stroke-width="10"/>
                            <rect x="28" y="45" width="30" height="22" rx="4" fill="#e8cd8f"/>
                            <line x1="28" y1="90" x2="90" y2="90" stroke="#c9a35a" stroke-width="3" stroke-linecap="round"/>
                            <line x1="28" y1="102" x2="70" y2="102" stroke="#c9a35a" stroke-opacity="0.5" stroke-width="3" stroke-linecap="round"/>
                            <line x1="150" y1="45" x2="170" y2="45" stroke="#c9a35a" stroke-width="3" stroke-linecap="round"/>
                        </svg>
                        <div class="slide-copy">
                            <div class="eyebrow">Instant Transfers</div>
                            <h3>Send money in seconds</h3>
                            <p>Transfer between your own accounts or to anyone else's, with confirmations you can trust and a running record you can always find.</p>
                        </div>
                    </div>
                </div>

                <div class="carousel-item">
                    <div class="slide-card">
                        <svg viewBox="0 0 200 130" xmlns="http://www.w3.org/2000/svg">
                            <path d="M20 100 L55 60 L85 85 L120 40 L150 65 L180 25" fill="none" stroke="#e8cd8f" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
                            <circle cx="55" cy="60" r="4" fill="#c9a35a"/>
                            <circle cx="85" cy="85" r="4" fill="#c9a35a"/>
                            <circle cx="120" cy="40" r="4" fill="#c9a35a"/>
                            <circle cx="150" cy="65" r="4" fill="#c9a35a"/>
                            <line x1="20" y1="110" x2="180" y2="110" stroke="#c9a35a" stroke-opacity="0.3" stroke-width="1.5"/>
                        </svg>
                        <div class="slide-copy">
                            <div class="eyebrow">Real-Time Tracking</div>
                            <h3>Watch your balance move</h3>
                            <p>Every deposit, withdrawal and transfer updates instantly, so your statement always matches what's actually in your account.</p>
                        </div>
                    </div>
                </div>

                <div class="carousel-item">
                    <div class="slide-card">
                        <svg viewBox="0 0 200 130" xmlns="http://www.w3.org/2000/svg">
                            <rect x="65" y="10" width="70" height="110" rx="10" fill="#16283b" stroke="#c9a35a" stroke-width="1.5"/>
                            <rect x="75" y="24" width="50" height="80" rx="3" fill="#0f1e2e" stroke="#c9a35a" stroke-opacity="0.4"/>
                            <circle cx="100" cy="112" r="3" fill="#c9a35a"/>
                            <rect x="83" y="34" width="34" height="8" rx="2" fill="#e8cd8f"/>
                            <rect x="83" y="48" width="24" height="5" rx="2" fill="#c9a35a" opacity="0.6"/>
                            <rect x="83" y="60" width="34" height="26" rx="3" fill="#c9a35a" opacity="0.15"/>
                        </svg>
                        <div class="slide-copy">
                            <div class="eyebrow">Bank Anywhere</div>
                            <h3>Your vault, in your pocket</h3>
                            <p>The full range of services — balances, deposits, withdrawals — travels with you on any device, day or night.</p>
                        </div>
                    </div>
                </div>

            </div>

            <button class="carousel-control-prev" type="button" data-bs-target="#eliteCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon"></span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#eliteCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon"></span>
            </button>

            <div class="carousel-indicators">
                <button type="button" data-bs-target="#eliteCarousel" data-bs-slide-to="0" class="active"></button>
                <button type="button" data-bs-target="#eliteCarousel" data-bs-slide-to="1"></button>
                <button type="button" data-bs-target="#eliteCarousel" data-bs-slide-to="2"></button>
            </div>
        </div>
    </div>
</section>

<!-- ============ FINAL CTA ============ -->
<div class="cta-band">
    <h2 class="reveal">Ready when you are.</h2>
    <p class="reveal">Opening an account takes minutes. Managing it well takes Elite Bank.</p>
    <div class="cta-actions reveal">
        <a href="register.jsp" class="btn btn-custom btn-gold btn-lg-custom">
            <i class="bi bi-person-plus-fill"></i> Sign Up
        </a>
        <a href="login.jsp" class="btn btn-custom btn-outline-gold btn-lg-custom">
            <i class="bi bi-box-arrow-in-right"></i> Sign In
        </a>
    </div>
</div>

<footer class="site-footer">
    <small>&copy; 2026 Elite Bank &bull; Safe &bull; Secure &bull; Reliable</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Nav background on scroll
    var nav = document.getElementById('mainNav');
    window.addEventListener('scroll', function(){
        if(window.scrollY > 40){ nav.classList.add('scrolled'); }
        else{ nav.classList.remove('scrolled'); }
    });

    // Scroll-triggered reveal
    var revealEls = document.querySelectorAll('.reveal');
    var observer = new IntersectionObserver(function(entries){
        entries.forEach(function(entry){
            if(entry.isIntersecting){
                entry.target.classList.add('in');
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.15 });
    revealEls.forEach(function(el){ observer.observe(el); });
</script>

</body>
</html>
