<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Free e-Book by Noel Davids — My Story of Resilience & Hope</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    /* ---------- Mini-reset ---------- */
    *{box-sizing:border-box;margin:0;padding:0}
    body{font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,Helvetica,Arial,sans-serif;line-height:1.6;color:#222;background:#fff}
    img{max-width:100%;display:block}
    /* ---------- Layout ---------- */
    header{background:#fafafa;padding:60px 20px 40px;text-align:center}
    h1{font-size:2.2rem;margin-bottom:.5em}
    .container{max-width:700px;margin:0 auto;padding:40px 20px}
    .btn{display:inline-block;margin-top:20px;background:#000;color:#fff;padding:14px 28px;border-radius:4px;text-decoration:none;font-weight:600;border:none;cursor:pointer}
    .btn:hover{background:#333}
    footer{text-align:center;padding:40px 20px;font-size:.85rem;color:#777}

    /* ---------- Form ---------- */
    form{margin-top:30px}
    .form-group{margin-bottom:15px}
    label{display:block;margin-bottom:4px;font-weight:600}
    input[type=text],input[type=email]{width:100%;padding:10px 12px;border:1px solid #ccc;border-radius:4px}
    .checkbox-group{display:flex;align-items:flex-start;margin:15px 0 5px}
    .checkbox-group input{margin-right:8px;margin-top:4px}
    .error{color:#d30;margin-top:4px;font-size:.85rem}
    .fine-print{margin-top:10px;font-size:.8rem;color:#555}
    .fine-print a{color:#000;text-decoration:underline;cursor:pointer}

    /* ---------- Modal ---------- */
    .modal{display:none;position:fixed;z-index:999;left:0;top:0;width:100%;height:100%;overflow:auto;background:rgba(0,0,0,.45)}
    .modal-content{background:#fff;margin:5% auto;padding:30px 25px;border-radius:6px;max-width:650px;position:relative}
    .close{position:absolute;right:15px;top:15px;font-size:24px;font-weight:700;color:#666;cursor:pointer}
    .close:hover{color:#000}
  </style>
</head>
<body>
  <header>
    <h1>Free e-Book by Noel Davids</h1>
    <p>My Story of Resilience &amp; Hope</p>
  </header>

  <section class="container">
    <h2>Building a Legacy of Impact</h2>
    <p>
      Noel Davids is a humanitarian and motivational speaker whose authentic storytelling transforms lives.
      Born from personal struggle, his mission extends far beyond individual success to create meaningful
      change in communities worldwide.
    </p>
    <p>
      Through speaking engagements, community work, and his powerful book, Noel builds bridges between
      hearts and minds. His approach combines vulnerability with strength, showing that our greatest
      challenges can become our most powerful tools for inspiring others.
    </p>
    <p>
      Every person who joins this community becomes part of a larger movement focused on hope, resilience,
      and positive transformation. This is just the beginning of creating ripples of change that extend
      far beyond what any of us could accomplish alone.
    </p>

    <!-- ========== FORM ========== -->
    <form id="downloadForm" novalidate>
      <div class="form-group">
        <label for="name">Name *</label>
        <input type="text" id="name" name="name" required>
        <div class="error" id="nameError"></div>
      </div>

      <div class="form-group">
        <label for="surname">Surname (optional)</label>
        <input type="text" id="surname" name="surname">
      </div>

      <div class="form-group">
        <label for="email">Email *</label>
        <input type="email" id="email" name="email" required>
        <div class="error" id="emailError"></div>
      </div>

      <div class="checkbox-group">
        <input type="checkbox" id="consent" name="consent" required>
        <label for="consent">I agree to receive the free e-book and occasional updates from Noel David's.</label>
      </div>
      <div class="error" id="consentError"></div>

      <button type="submit" class="btn">Download the Free e-Book</button>

      <p class="fine-print">
        By submitting, you agree to receive the e-book and occasional updates from Noel David's. We respect your privacy. 
        <a id="privacyLink">Privacy Policy</a>
      </p>
    </form>
  </section>

  <footer>
    © 2025 Noel Davids. All rights reserved.
  </footer>

  <!-- ========== PRIVACY MODAL ========== -->
  <div id="privacyModal" class="modal">
    <div class="modal-content">
      <span class="close" id="closeModal">&times;</span>
      <h2>Privacy Policy</h2>
      <p><strong>Effective date:</strong> 22 November 2025</p>

      <h3>1. Information we collect</h3>
      <p>When you request the free e-book we collect your name and email address. Providing your surname is optional.</p>

      <h3>2. How we use it</h3>
      <p>We use your information to:</p>
      <ul>
        <li>Deliver the e-book instantly by email;</li>
        <li>Send occasional inspirational updates, announcements or speaking dates from Noel David's.</li>
      </ul>

      <h3>3. Legal basis</h3>
      <p>We process your data on the basis of your explicit consent (the checkbox). You may withdraw consent at any time by clicking “unsubscribe” in any email or emailing us at <strong>noel@iamnoel.com</strong>.</p>

      <h3>4. Sharing &amp; retention</h3>
      <p>We do not sell, rent or trade your data. We store it only as long as you remain subscribed or until you ask us to delete it.</p>

      <h3>5. Security</h3>
      <p>We use industry-standard encryption (TLS) for data in transit and limit internal access to authorised team members.</p>

      <h3>6. Your rights</h3>
      <p>You may request access, correction or deletion of your personal data at any time by emailing <strong>noel@iamnoel.com</strong>.</p>

      <h3>7. Changes</h3>
      <p>Any future changes to this policy will be posted on this page.</p>

      <p>Questions? Email us at <strong>noel@iamnoel.com</strong></p>
    </div>
  </div>

  <script>
    /* ---------- Form validation ---------- */
    const form       = document.getElementById('downloadForm');
    const nameInp    = document.getElementById('name');
    const emailInp   = document.getElementById('email');
    const consentInp = document.getElementById('consent');
    const nameErr    = document.getElementById('nameError');
    const emailErr   = document.getElementById('emailError');
    const consentErr = document.getElementById('consentError');

    form.addEventListener('submit', function(e){
      let ok = true;
      // clear old errors
      [nameErr, emailErr, consentErr].forEach(el=>el.textContent='');

      if(!nameInp.value.trim()){ nameErr.textContent='Name is required'; ok=false; }
      if(!emailInp.value.trim()){ emailErr.textContent='Email is required'; ok=false; }
      else if(!/^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/.test(emailInp.value.trim())){
        emailErr.textContent='Enter a valid email'; ok=false;
      }
      if(!consentInp.checked){ consentErr.textContent='You must consent to receive the e-book'; ok=false; }

      if(!ok){ e.preventDefault(); } // stop submission
      // else: allow form to submit (hook your own MailerLite/ESP action here)
    });

    /* ---------- Modal ---------- */
    const modal = document.getElementById('privacyModal');
    document.getElementById('privacyLink').onclick = ()=> modal.style.display='block';
    document.getElementById('closeModal').onclick  = ()=> modal.style.display='none';
    window.onclick = e => { if(e.target===modal) modal.style.display='none'; }
  </script>
</body>
</html>
