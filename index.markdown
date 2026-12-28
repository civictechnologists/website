---
layout: home
title: Home
image: /assets/images/logo.png
---

<img src="{{ "/assets/images/logo.png" | relative_url }}" alt="" class="img-fluid" />
<h1 class="visually-hidden">Alliance of Civic Technologists</h1>

<div markdown="1">
  The Alliance of Civic Technologists (ACT) is a decentralized network of civic technology volunteer organizations, providing opportunities to connect, learn, and grow. Our purpose is to convene the network, enable them through shared learning and mutual support and to celebrate their wins - helping to amplify their local stories nationally.
</div>

<div class="mb-3">
  <h2>Our Member Organizations</h2>

  <div class="text-col-2 text-col-md-3">
    {% for member in site.data.members %}
      <div><a href="{{ member.url }}">{{ member.name }}</a></div>
    {% endfor %}
  </div>
</div>

{% include action-tiles.html %}

<div class="donate-band" id="donate">
  <img src="{{ "/assets/images/art/donate.svg" | relative_url }}" alt="">
  <p>
    <strong>Donate to ACT</strong><br>
    ACT is a 501(c)(3) nonprofit. To coordinate a donation, email <a href="mailto:{{ site.content.email_contact }}?subject=Donation%20to%20ACT">{{ site.content.email_contact }}</a>.<br>
    <em>Our online donation portal is coming soon.</em>
  </p>
  <button type="button" class="btn btn-secondary btn-lg" id="copy-donate-email" data-email="{{ site.content.email_contact }}" aria-live="polite">Copy email address</button>
</div>

<script>
  document.getElementById("copy-donate-email").addEventListener("click", async (event) => {
    const button = event.currentTarget;
    try {
      await navigator.clipboard.writeText(button.dataset.email);
      button.textContent = "Copied!";
    } catch {
      button.textContent = button.dataset.email;
    }
    setTimeout(() => { button.textContent = "Copy email address"; }, 3000);
  });
</script>

<!-- TODO
<h2>Member Organizations</h2>

{% include item-list.html items=site.data.organizations short=true %}


-->
