<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdraw Funds</title>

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
            background:linear-gradient(135deg, var(--navy) 0%, var(--navy-2) 100%);
            color:#fff;
            border-radius:16px;
            padding:26px 30px;
            margin-top:30px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            flex-wrap:wrap;
            gap:16px;
        }

        .page-header .sub{
            color:var(--gold);
            font-weight:600;
            letter-spacing:0.5px;
            font-size:0.8rem;
        }

        .header-balance{
            background:rgba(255,255,255,0.08);
            border:1px solid rgba(255,255,255,0.15);
            border-radius:12px;
            padding:10px 18px;
            text-align:right;
        }

        .header-balance .label{
            font-size:0.7rem;
            color:rgba(255,255,255,0.65);
            text-transform:uppercase;
        }

        .header-balance .amount{
            font-size:1.25rem;
            font-weight:700;
            color:var(--gold);
        }

        .withdraw-card{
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

        #balanceWarning{
            display:none;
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

        .btn-withdraw{
            background:var(--navy);
            color:#fff;
            font-weight:700;
            border:none;
            border-radius:10px;
            padding:12px;
            font-size:1rem;
        }

        .btn-withdraw:hover{
            background:var(--navy-2);
            color:var(--gold);
        }

        .btn-withdraw:disabled{
            opacity:0.5;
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

<%
    Object balObj = session.getAttribute("balance_key");
    double currentBalance = 0;
    if (balObj != null) {
        currentBalance = Double.parseDouble(balObj.toString());
    }
%>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center" href="dashboard.jsp">
            <i class="bi bi-bank2 fs-4"></i>
            Elite Bank
        </a>
        <a href="dashboard.jsp" class="btn btn-back btn-sm px-3">
            <i class="bi bi-arrow-left"></i>
            Back to Dashboard
        </a>
    </div>
</nav>

<div class="container" style="max-width:640px;">

    <div class="page-header">
        <div>
            <div class="sub">TRANSACTIONS</div>
            <h3 class="mb-0 mt-1"><i class="bi bi-cash-stack me-2"></i>Withdraw Funds</h3>
        </div>
        <div class="header-balance">
            <div class="label">Available Balance</div>
            <div class="amount">₹<%= String.format("%.2f", currentBalance) %></div>
        </div>
    </div>

    <%
        String message = (String) request.getAttribute("message");
        String status = (String) request.getAttribute("status");
        if (message != null) {
            String alertClass = "SUCCESS".equals(status) ? "alert-success" : "alert-danger";
            String icon = "SUCCESS".equals(status) ? "bi-check-circle-fill" : "bi-exclamation-triangle-fill";
    %>
    <div class="alert <%= alertClass %> d-flex align-items-center gap-2 mt-3" role="alert">
        <i class="bi <%= icon %>"></i>
        <span><%= message %></span>
    </div>
    <%
        }
    %>

    <div class="withdraw-card">

        <form action="WithdrawServlet" method="post" id="withdrawForm">

            <label class="form-label fw-semibold" style="color:var(--navy)">Amount to withdraw</label>

            <div class="input-group amount-input-group mb-2">
                <span class="input-group-text">₹</span>
                <input
                    type="number"
                    step="0.01"
                    min="1"
                    max="<%= currentBalance %>"
                    name="amount"
                    id="amount"
                    class="form-control"
                    placeholder="0.00"
                    required
                    autofocus>
            </div>

            <div id="balanceWarning" class="alert alert-warning py-2 px-3 small d-flex align-items-center gap-2">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <span>This exceeds your available balance.</span>
            </div>

            <div class="quick-amounts d-flex gap-2 flex-wrap mb-4">
                <button type="button" class="btn btn-sm quick-amt" data-val="500">₹500</button>
                <button type="button" class="btn btn-sm quick-amt" data-val="1000">₹1,000</button>
                <button type="button" class="btn btn-sm quick-amt" data-val="5000">₹5,000</button>
                <button type="button" class="btn btn-sm quick-amt-max">Max</button>
            </div>

            <button type="submit" id="submitBtn" class="btn btn-withdraw w-100">
                <i class="bi bi-cash-stack me-2"></i>Withdraw Now
            </button>

            <p class="info-note mt-3 mb-0 text-center">
                <i class="bi bi-shield-lock-fill me-1"></i>
                Withdrawals are deducted instantly and recorded in your transaction history.
            </p>

        </form>

    </div>

</div>

<footer class="app-footer">
    © 2026 Elite Bank. Safe • Secure • Reliable
</footer>

<script>
    var availableBalance = <%= currentBalance %>;
    var amountInput = document.getElementById('amount');
    var balanceWarning = document.getElementById('balanceWarning');
    var submitBtn = document.getElementById('submitBtn');

    function checkAmount(){
        var val = parseFloat(amountInput.value);
        if (!isNaN(val) && val > availableBalance){
            balanceWarning.style.display = 'flex';
            submitBtn.disabled = true;
        } else {
            balanceWarning.style.display = 'none';
            submitBtn.disabled = false;
        }
    }

    amountInput.addEventListener('input', checkAmount);

    document.querySelectorAll('.quick-amt').forEach(function(btn){
        btn.addEventListener('click', function(){
            amountInput.value = this.dataset.val;
            checkAmount();
        });
    });

    document.querySelector('.quick-amt-max').addEventListener('click', function(){
        amountInput.value = availableBalance.toFixed(2);
        checkAmount();
    });
</script>

</body>
</html>
