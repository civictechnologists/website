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

<div class="donate-band">
  <img src="{{ "/assets/images/art/donate.svg" | relative_url }}" alt="">
  <p><strong>Donate to ACT</strong></p>
  <a href="{{ site.content.donate_url }}" class="btn btn-secondary btn-lg">Donate to ACT</a>
</div>

<!-- TODO
<h2>Member Organizations</h2>

{% include item-list.html items=site.data.organizations short=true %}


-->
