<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Funds</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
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

        .navbar{
            background-color:var(--navy) !important;
        }

        .navbar-brand i{
            color:var(--gold);
            margin-right:8px;
        }

        .btn-back{
            border:1px solid var(--gold);
            color:var(--gold);
            background:transparent;
            font-weight:600;
        }

        .btn-back:hover{
            background-color:var(--gold);
            color:var(--navy);
        }

        .page-header{
            background:linear-gradient(135deg, var(--navy) 0%, var(--teal) 100%);
            color:#fff;
            border-radius:16px;
            padding:26px 30px;
            margin-top:30px;
        }

        .page-header .sub{
            color:var(--gold);
            font-weight:600;
            letter-spacing:0.5px;
            font-size:0.8rem;
        }

        .deposit-card{
            background:#fff;
            border-radius:16px;
            padding:32px;
            box-shadow:0 2px 10px rgba(15,32,39,0.08);
            margin-top:24px;
        }

        .amount-input-group{
            border:1.5px solid #e0ddd4;
            border-radius:12px;
            overflow:hidden;
        }

        .amount-input-group .input-group-text{
            background:var(--navy);
            color:var(--gold);
            font-weight:700;
            border:none;
        }

        .amount-input-group input{
            border:none;
            font-size:1.3rem;
            font-weight:600;
        }

        .amount-input-group input:focus{
            box-shadow:none;
        }

        .quick-amounts .btn{
            border-radius:20px;
            border:1px solid #e0ddd4;
            color:var(--navy);
            font-weight:600;
            font-size:0.85rem;
        }

        .quick-amounts .btn:hover, .quick-amounts .btn.active{
            background:var(--navy);
            color:#fff;
            border-color:var(--navy);
        }

        .btn-deposit{
            background:var(--gold);
            color:var(--navy);
            font-weight:700;
            border:none;
            border-radius:10px;
            padding:12px;
            font-size:1rem;
        }

        .btn-deposit:hover{
            background:#e6c453;
            color:var(--navy);
        }

        .info-note{
            font-size:0.85rem;
            color:#6c757d;
        }

        footer.app-footer{
            text-align:center;
            padding:25px 0;
            color:#6c757d;
            font-size:0.85rem;
        }

    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center" href="dashboard.jsp">
            <i class="bi bi-bank2 fs-4"></i>
            Elite Bank
        </a>
        <a href="userDashboard.jsp" class="btn btn-back btn-sm px-3">
            <i class="bi bi-arrow-left"></i>
            Back to Dashboard
        </a>
    </div>
</nav>

<div class="container" style="max-width:640px;">

    <div class="page-header">
        <div class="sub">TRANSACTIONS</div>
        <h3 class="mb-0 mt-1"><i class="bi bi-piggy-bank-fill me-2"></i>Deposit Funds</h3>
    </div>

     <%
         String success = (String) request.getAttribute("success");
         String error = (String) request.getAttribute("error");
     %>

     <% if(success != null){ %>

     <div class="alert alert-success d-flex align-items-center gap-2 mt-3" role="alert">
         <i class="bi bi-check-circle-fill"></i>
         <span><%= success %></span>
     </div>

     <% } %>

     <% if(error != null){ %>

     <div class="alert alert-danger d-flex align-items-center gap-2 mt-3" role="alert">
         <i class="bi bi-x-circle-fill"></i>
         <span><%= error %></span>
     </div>

     <% } %>

    <div class="deposit-card">

        <form action="deposit" method="post" id="depositForm">

            <label class="form-label fw-semibold" style="color:var(--navy)">Amount to deposit</label>

            <div class="input-group amount-input-group mb-2">
                <span class="input-group-text">₹</span>
                <input
                    type="number"
                    step="0.01"
                    min="1"
                    name="amount"
                    id="amount"
                    class="form-control"
                    placeholder="0.00"
                    required
                    autofocus>
            </div>

            <div class="quick-amounts d-flex gap-2 flex-wrap mb-4">
                <button type="button" class="btn btn-sm quick-amt" data-val="500">₹500</button>
                <button type="button" class="btn btn-sm quick-amt" data-val="1000">₹1,000</button>
                <button type="button" class="btn btn-sm quick-amt" data-val="5000">₹5,000</button>
                <button type="button" class="btn btn-sm quick-amt" data-val="10000">₹10,000</button>
            </div>

            <button type="submit" class="btn btn-deposit w-100">
                <i class="bi bi-piggy-bank-fill me-2"></i>Deposit Now
            </button>

            <p class="info-note mt-3 mb-0 text-center">
                <i class="bi bi-shield-lock-fill me-1"></i>
                Funds are added to your account instantly and recorded in your transaction history.
            </p>

        </form>

    </div>

</div>

<footer class="app-footer">
    © 2026 Elite Bank. Safe • Secure • Reliable
</footer>

<script>
    document.querySelectorAll('.quick-amt').forEach(function(btn){
        btn.addEventListener('click', function(){
            document.getElementById('amount').value = this.dataset.val;
            document.querySelectorAll('.quick-amt').forEach(function(b){ b.classList.remove('active'); });
            this.classList.add('active');
        });
    });
</script>

</body>
</html>
