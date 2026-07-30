<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        :root{
            --navy:#0f2027;
            --navy-2:#203a43;
            --teal:#2c5364;
            --gold:#d4af37;
            --cream:#f4f1ea;
        }

        body{
            background-color:var(--cream);
        }

        /* ---------- Navbar ---------- */
        .navbar{
            background-color:var(--navy) !important;
        }

        .navbar-brand i{
            color:var(--gold);
            margin-right:8px;
        }

        .nav-icon-btn{
            width:38px;
            height:38px;
            border-radius:50%;
            background:rgba(255,255,255,0.08);
            display:flex;
            align-items:center;
            justify-content:center;
            color:#fff;
            position:relative;
            border:none;
        }

        .nav-icon-btn .badge-dot{
            position:absolute;
            top:6px;
            right:7px;
            width:8px;
            height:8px;
            border-radius:50%;
            background:#dc3545;
            border:1.5px solid var(--navy);
        }

        .avatar-circle{
            width:38px;
            height:38px;
            border-radius:50%;
            background:var(--gold);
            color:var(--navy);
            font-weight:700;
            display:flex;
            align-items:center;
            justify-content:center;
        }

        .dropdown-menu-dark-custom{
            background:var(--navy-2);
            border:1px solid rgba(255,255,255,0.1);
        }

        .dropdown-menu-dark-custom .dropdown-item{
            color:#f1f1f1;
        }

        .dropdown-menu-dark-custom .dropdown-item:hover{
            background:rgba(212,175,55,0.15);
            color:var(--gold);
        }

        .btn-logout-nav{
            border:1px solid var(--gold);
            color:var(--gold);
            background:transparent;
            font-weight:600;
        }

        .btn-logout-nav:hover{
            background-color:var(--gold);
            color:var(--navy);
        }

        /* ---------- Welcome / balance banner ---------- */
        .welcome-banner{
            background:linear-gradient(135deg, var(--navy) 0%, var(--teal) 100%);
            color:#fff;
            border-radius:16px;
            padding:30px 35px;
        }

        .welcome-banner .sub{
            color:var(--gold);
            font-weight:600;
            letter-spacing:0.5px;
            font-size:0.8rem;
        }

        .balance-pill{
            background:rgba(255,255,255,0.08);
            border:1px solid rgba(255,255,255,0.15);
            border-radius:14px;
            padding:16px 22px;
            min-width:200px;
        }

        .balance-pill .label{
            font-size:0.75rem;
            color:rgba(255,255,255,0.65);
            text-transform:uppercase;
            letter-spacing:0.5px;
        }

        .balance-pill .amount{
            font-size:1.6rem;
            font-weight:700;
            color:var(--gold);
        }

        .btn-quick{
            background:var(--gold);
            color:var(--navy);
            font-weight:600;
            border:none;
            border-radius:10px;
            padding:8px 16px;
        }

        .btn-quick:hover{
            background:#e6c453;
            color:var(--navy);
        }

        .btn-quick-outline{
            border:1px solid rgba(255,255,255,0.4);
            color:#fff;
            font-weight:600;
            border-radius:10px;
            padding:8px 16px;
            background:transparent;
        }

        .btn-quick-outline:hover{
            border-color:var(--gold);
            color:var(--gold);
        }

        /* ---------- Section headers ---------- */
        .section-title{
            font-weight:700;
            color:var(--navy);
            margin:35px 0 15px;
            font-size:1.05rem;
            text-transform:uppercase;
            letter-spacing:0.5px;
            display:flex;
            align-items:center;
            gap:8px;
        }

        .section-title::after{
            content:"";
            flex:1;
            height:1px;
            background:rgba(15,32,39,0.12);
        }

        /* ---------- Action cards ---------- */
        .action-card{
            display:flex;
            align-items:center;
            gap:16px;
            border:none;
            border-radius:14px;
            padding:22px 20px;
            background:#fff;
            text-decoration:none;
            color:var(--navy);
            box-shadow:0 2px 10px rgba(15,32,39,0.08);
            transition:all 0.2s ease;
            height:100%;
        }

        .action-card:hover{
            transform:translateY(-4px);
            box-shadow:0 8px 20px rgba(15,32,39,0.15);
            color:var(--navy);
        }

        .action-icon{
            width:52px;
            height:52px;
            min-width:52px;
            border-radius:12px;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:22px;
            color:#fff;
        }

        .icon-navy{ background-color:var(--navy); }
        .icon-gold{ background-color:var(--gold); }
        .icon-teal{ background-color:var(--teal); }
        .icon-slate{ background-color:var(--navy-2); }
        .icon-plum{ background-color:#5b3a5c; }
        .icon-green{ background-color:#2f6f4f; }

        .action-card .title{
            font-weight:600;
            font-size:1rem;
            margin-bottom:2px;
        }

        .action-card .desc{
            font-size:0.8rem;
            color:#6c757d;
        }

        .action-card .chevron{
            margin-left:auto;
            color:#c9c9c9;
            font-size:1rem;
        }

        .danger-card{
            border:1.5px solid #dc3545;
        }

        .danger-card .action-icon{
            background-color:#dc3545;
        }

        .danger-card .title{
            color:#dc3545;
        }

        /* ---------- Help strip ---------- */
        .help-strip{
            background:#fff;
            border-radius:14px;
            padding:16px 22px;
            display:flex;
            align-items:center;
            justify-content:space-between;
            box-shadow:0 2px 10px rgba(15,32,39,0.06);
            margin-top:35px;
        }

        .help-strip .icon{
            width:40px;
            height:40px;
            border-radius:10px;
            background:rgba(212,175,55,0.15);
            color:var(--gold);
            display:flex;
            align-items:center;
            justify-content:center;
        }

        footer.app-footer{
            text-align:center;
            padding:25px 0;
            color:#6c757d;
            font-size:0.85rem;
        }

        @media (max-width: 767px){
            .welcome-banner{
                padding:24px;
                text-align:center;
            }
            .balance-pill{
                margin-top:16px;
                width:100%;
            }
            .help-strip{
                flex-direction:column;
                gap:12px;
                text-align:center;
            }
        }

    </style>
</head>
<body>

<%
    String name = (String) session.getAttribute("name_key");
    String displayName = (name != null) ? name : "Customer";
    String initial = displayName.substring(0, 1).toUpperCase();
%>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center" href="#">
            <i class="bi bi-bank2 fs-4"></i>
            Elite Bank
        </a>

        <div class="d-flex align-items-center gap-2">

            <button type="button" class="nav-icon-btn" title="Notifications">
                <i class="bi bi-bell-fill"></i>
                <span class="badge-dot"></span>
            </button>

            <div class="dropdown">
                <button class="avatar-circle border-0" data-bs-toggle="dropdown" aria-expanded="false" title="Account">
                    <%= initial %>
                </button>
                <ul class="dropdown-menu dropdown-menu-end dropdown-menu-dark-custom mt-2">
                    <li><h6 class="dropdown-header text-white-50">Signed in as <%= displayName %></h6></li>
                    <li><a class="dropdown-item" href="ProfileServlet"><i class="bi bi-person-fill me-2"></i>My Profile</a></li>
                    <li><a class="dropdown-item" href="resetPassword.jsp"><i class="bi bi-shield-lock-fill me-2"></i>Reset Password</a></li>
                    <li><hr class="dropdown-divider" style="border-color:rgba(255,255,255,0.1)"></li>
                    <li><a class="dropdown-item" href="logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                </ul>
            </div>

        </div>
    </div>
</nav>

<div class="container mt-4 mb-5">

    <div class="welcome-banner shadow-sm d-flex flex-wrap justify-content-between align-items-center gap-3">
        <div>
            <div class="sub">DASHBOARD</div>
            <h2 class="mb-1 mt-1">
                Welcome back, <span style="color:var(--gold)"><%= displayName %></span>!
            </h2>
            <p class="mb-3 text-white-50">
                Here's what you can do with your account today.
            </p>
            <div class="d-flex gap-2 flex-wrap">
                <a href="transfer.jsp" class="btn btn-quick btn-sm">
                    <i class="bi bi-arrow-left-right me-1"></i> Transfer
                </a>
                <a href="deposit.jsp" class="btn btn-quick-outline btn-sm">
                    <i class="bi bi-piggy-bank-fill me-1"></i> Deposit
                </a>
                <a href="withdraw.jsp" class="btn btn-quick-outline btn-sm">
                    <i class="bi bi-cash-stack me-1"></i> Withdraw
                </a>
            </div>
        </div>

        <div class="balance-pill text-center">
            <div class="label">Available Balance</div>
            <div class="amount">
                <%
                    Object bal = session.getAttribute("balance_key");
                    if (bal != null) {
                %>
                ₹<%= bal %>
                <%
                    } else {
                %>
                ••••••
                <%
                    }
                %>
            </div>
            <a href="BalanceServlet" class="text-white-50 small text-decoration-none">
                View details <i class="bi bi-arrow-right-short"></i>
            </a>
        </div>
    </div>

    <div class="section-title">Transactions</div>
    <div class="row g-3">

        <div class="col-sm-6 col-md-4">
            <a href="deposit.jsp" class="action-card">
                <div class="action-icon icon-navy">
                    <i class="bi bi-piggy-bank-fill"></i>
                </div>
                <div>
                    <div class="title">Deposit</div>
                    <div class="desc">Add funds to your account</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="withdraw.jsp" class="action-card">
                <div class="action-icon icon-slate">
                    <i class="bi bi-cash-stack"></i>
                </div>
                <div>
                    <div class="title">Withdraw</div>
                    <div class="desc">Withdraw available balance</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="transfer.jsp" class="action-card">
                <div class="action-icon icon-gold">
                    <i class="bi bi-arrow-left-right"></i>
                </div>
                <div>
                    <div class="title">Transfer Money</div>
                    <div class="desc">Send funds to another account</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

    </div>

    <div class="section-title">Account</div>
    <div class="row g-3">

        <div class="col-sm-6 col-md-4">
            <a href="ProfileServlet" class="action-card">
                <div class="action-icon icon-teal">
                    <i class="bi bi-person-fill"></i>
                </div>
                <div>
                    <div class="title">My Profile</div>
                    <div class="desc">View and edit your details</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="BalanceServlet" class="action-card">
                <div class="action-icon icon-navy">
                    <i class="bi bi-wallet2"></i>
                </div>
                <div>
                    <div class="title">Check Balance</div>
                    <div class="desc">View current account balance</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="resetPassword.jsp" class="action-card">
                <div class="action-icon icon-gold">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>
                <div>
                    <div class="title">Reset Password</div>
                    <div class="desc">Update your login credentials</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

    </div>

    <div class="section-title">History & Records</div>
    <div class="row g-3">

        <div class="col-sm-6 col-md-4">
            <a href="TransactionServlet" class="action-card">
                <div class="action-icon icon-slate">
                    <i class="bi bi-clock-history"></i>
                </div>
                <div>
                    <div class="title">Transaction History</div>
                    <div class="desc">View all past transactions</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="MiniStatementServlet" class="action-card">
                <div class="action-icon icon-teal">
                    <i class="bi bi-file-earmark-text-fill"></i>
                </div>
                <div>
                    <div class="title">Mini Statement</div>
                    <div class="desc">Quick view of recent activity</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="AuditServlet" class="action-card">
                <div class="action-icon icon-navy">
                    <i class="bi bi-journal-check"></i>
                </div>
                <div>
                    <div class="title">Audit Logs</div>
                    <div class="desc">Review account activity logs</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

    </div>

    <div class="section-title">Other</div>
    <div class="row g-3">

        <div class="col-sm-6 col-md-4">
            <a href="BeneficiaryServlet" class="action-card">
                <div class="action-icon icon-plum">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div>
                    <div class="title">Beneficiaries</div>
                    <div class="desc">Manage saved payees</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="StatementServlet" class="action-card">
                <div class="action-icon icon-green">
                    <i class="bi bi-download"></i>
                </div>
                <div>
                    <div class="title">Download Statement</div>
                    <div class="desc">Get a PDF of your account activity</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

        <div class="col-sm-6 col-md-4">
            <a href="logout" class="action-card danger-card">
                <div class="action-icon">
                    <i class="bi bi-box-arrow-right"></i>
                </div>
                <div>
                    <div class="title">Logout</div>
                    <div class="desc">Sign out of your account</div>
                </div>
                <i class="bi bi-chevron-right chevron"></i>
            </a>
        </div>

    </div>

    <div class="help-strip">
        <div class="d-flex align-items-center gap-3">
            <div class="icon"><i class="bi bi-headset"></i></div>
            <div>
                <div class="fw-semibold" style="color:var(--navy)">Need help with something?</div>
                <div class="text-muted small">Our support team is available 24/7.</div>
            </div>
        </div>
        <a href="SupportServlet" class="btn btn-outline-dark btn-sm">Contact Support</a>
    </div>

</div>

<footer class="app-footer">
    © 2026 Elite Bank. Safe • Secure • Reliable
</footer>

<!-- Bootstrap JS (needed for the account dropdown) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
